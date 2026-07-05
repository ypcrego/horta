import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/forum_message.dart';
import 'active_garden_provider.dart';
import 'supabase_provider.dart';

part 'forum_provider.g.dart';

@riverpod
class Forum extends _$Forum {
  @override
  Future<List<ForumMessage>> build() async {
    final gardenId = ref.watch(activeGardenProvider);
    if (gardenId == null) {
      return [];
    }

    final supabase = ref.watch(supabaseClientProvider);
    final currentUserId = supabase.auth.currentUser?.id;

    final response = await supabase
        .from('forum_messages')
        .select('''
          id,
          garden_id,
          content,
          created_at,
          replies_count,
          is_pinned,
          reply_to_id,
          users!forum_messages_author_id_fkey ( 
            name,
            garden_members ( role, garden_id )
          ),
          forum_likes ( user_id )
        ''')
        .eq('garden_id', gardenId)
        .order('created_at', ascending: false);

    return response.map((json) {
      return ForumMessage.fromSupabaseJoin(
        json,
        currentUserId: currentUserId,
      );
    }).toList();
  }

  Future<void> addMessage(String content, String author, {String? replyToId}) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    final supabase = ref.read(supabaseClientProvider);
    final currentUserId = supabase.auth.currentUser?.id;

    if (currentUserId == null) return;

    try {
      await supabase.from('forum_messages').insert({
        'garden_id': gardenId,
        'author_id': currentUserId,
        'content': content,
        if (replyToId != null) 'reply_to_id': replyToId,
      });
      ref.invalidateSelf();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> toggleLike(String messageId) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    final supabase = ref.read(supabaseClientProvider);
    final currentUserId = supabase.auth.currentUser?.id;

    if (currentUserId == null) return;

    final previousState = state;
    final messages = state.value ?? [];
    
    final msgIndex = messages.indexWhere((msg) => msg.id == messageId);
    if (msgIndex == -1) return;
    
    final msg = messages[msgIndex];
    final isLiked = !msg.isLiked;
    final likes = isLiked ? msg.likes + 1 : msg.likes - 1;
    
    final updatedMsg = msg.copyWith(isLiked: isLiked, likes: likes);
    
    state = AsyncData([
      for (final m in messages) 
        if (m.id == messageId) updatedMsg else m
    ]);

    try {
      if (isLiked) {
        await supabase.from('forum_likes').insert({
          'message_id': messageId,
          'user_id': currentUserId,
        });
      } else {
        await supabase.from('forum_likes')
          .delete()
          .eq('message_id', messageId)
          .eq('user_id', currentUserId);
      }
    } catch (e) {
      state = previousState;
      rethrow;
    }
  }

  Future<void> togglePin(String messageId, bool isCurrentlyPinned) async {
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;
    
    final supabase = ref.read(supabaseClientProvider);
    
    // Optimistic update
    final previousState = state;
    final messages = state.value ?? [];
    
    state = AsyncData([
      for (final m in messages) 
        if (m.id == messageId) m.copyWith(isPinned: !isCurrentlyPinned) else m
    ]);
    
    try {
      await supabase
          .from('forum_messages')
          .update({'is_pinned': !isCurrentlyPinned})
          .eq('id', messageId);
    } catch (e) {
      state = previousState;
      rethrow;
    }
  }
}
