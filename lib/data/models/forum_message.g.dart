// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forum_message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ForumMessage _$ForumMessageFromJson(Map<String, dynamic> json) =>
    _ForumMessage(
      id: json['id'] as String,
      gardenId: json['garden_id'] as String,
      author: json['author'] as String,
      content: json['content'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      likes: (json['likes'] as num).toInt(),
      replies: (json['replies'] as num).toInt(),
      isLiked: json['is_liked'] as bool? ?? false,
      isPinned: json['is_pinned'] as bool? ?? false,
      replyToId: json['reply_to_id'] as String?,
      authorRole: json['author_role'] as String? ?? 'volunteer',
    );

Map<String, dynamic> _$ForumMessageToJson(_ForumMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'author': instance.author,
      'content': instance.content,
      'created_at': instance.createdAt.toIso8601String(),
      'likes': instance.likes,
      'replies': instance.replies,
      'is_liked': instance.isLiked,
      'is_pinned': instance.isPinned,
      'reply_to_id': instance.replyToId,
      'author_role': instance.authorRole,
    };
