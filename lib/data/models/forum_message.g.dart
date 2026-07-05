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
    };
