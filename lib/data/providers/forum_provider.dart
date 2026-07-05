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
          users!forum_messages_author_id_fkey ( name ),
          forum_likes ( user_id )
        ''')
        .eq('garden_id', gardenId)
        .order('created_at', ascending: false);

    return response.map((json) {
      final authorName = (json['users'] as Map<String, dynamic>?)?['name'] as String? ?? 'Desconhecido';
      final likesList = (json['forum_likes'] as List<dynamic>?) ?? [];
      final likesCount = likesList.length;
      final isLiked = currentUserId != null &&
          likesList.any((like) => (like as Map<String, dynamic>)['user_id'] == currentUserId);

      return ForumMessage(
        id: json['id'] as String,
        gardenId: json['garden_id'] as String,
        author: authorName,
        content: json['content'] as String,
        timestamp: json['created_at'] as String, // Format in UI or here? Using created_at directly.
        likes: likesCount,
        replies: json['replies_count'] as int? ?? 0,
        isLiked: isLiked,
      );
    }).toList();
  }

  Future<void> addMessage(String content, String author) async {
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
}
