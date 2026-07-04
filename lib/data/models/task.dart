import 'package:freezed_annotation/freezed_annotation.dart';

part 'task.freezed.dart';
part 'task.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum TaskStatus { todo, inProgress, done, blockedProgress, missingMaterial }

@JsonEnum(fieldRename: FieldRename.snake)
enum TaskPriority { low, medium, high }

@freezed
sealed class SharedTask with _$SharedTask {
  const factory SharedTask({
    required String id,
    required String gardenId,
    required String title,
    required String volunteer,
    required String plot,
    required String dueDate,
    required TaskStatus status,
    required TaskPriority priority,
    required String description,
  }) = _SharedTask;

  factory SharedTask.fromJson(Map<String, dynamic> json) =>
      _$SharedTaskFromJson(json);
}
