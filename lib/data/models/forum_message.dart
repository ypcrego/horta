import 'package:freezed_annotation/freezed_annotation.dart';

part 'forum_message.freezed.dart';
part 'forum_message.g.dart';

@freezed
sealed class ForumMessage with _$ForumMessage {
  const factory ForumMessage({
    required String id,
    required String gardenId,
    required String author,
    required String content,
    required DateTime createdAt,
    required int likes,
    required int replies,
    @Default(false) bool isLiked,
  }) = _ForumMessage;

  factory ForumMessage.fromJson(Map<String, dynamic> json) =>
      _$ForumMessageFromJson(json);

  factory ForumMessage.fromSupabaseJoin(Map<String, dynamic> json, {String? currentUserId}) {
    final authorName = (json['users'] as Map<String, dynamic>?)?['name'] as String? ?? 'Desconhecido';
    final likesList = (json['forum_likes'] as List<dynamic>?) ?? [];
    final likesCount = likesList.length;
    final isLiked = currentUserId != null &&
        likesList.any((like) => (like as Map<String, dynamic>)['user_id'] == currentUserId);

    return ForumMessage(
      id: json['id'] as String? ?? '',
      gardenId: json['garden_id'] as String? ?? '',
      author: authorName,
      content: json['content'] as String? ?? '',
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at'] as String) : DateTime.now(),
      likes: likesCount,
      replies: json['replies_count'] as int? ?? 0,
      isLiked: isLiked,
    );
  }
}
