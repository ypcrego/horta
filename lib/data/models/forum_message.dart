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
}
