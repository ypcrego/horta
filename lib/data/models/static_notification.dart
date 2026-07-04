import 'package:freezed_annotation/freezed_annotation.dart';

part 'static_notification.freezed.dart';
part 'static_notification.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum NotificationLevel { urgent, warning, info }

@JsonEnum(fieldRename: FieldRename.snake)
enum NotificationCategory {
  inventory,
  task,
  event,
  volunteer,
  botanical,
  occurrence,
}

@freezed
sealed class StaticNotification with _$StaticNotification {
  const factory StaticNotification({
    required String id,
    required String gardenId,
    required NotificationLevel level,
    required String title,
    required String description,
    required String time,
    required NotificationCategory category,
    @Default(false) bool resolved,
  }) = _StaticNotification;

  factory StaticNotification.fromJson(Map<String, dynamic> json) =>
      _$StaticNotificationFromJson(json);
}
