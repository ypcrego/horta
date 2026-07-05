import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/utils/json_converters.dart';

part 'task.freezed.dart';
part 'task.g.dart';

enum TaskStatus { todo, inProgress, done, blockedProgress, missingMaterial }

enum TaskPriority { low, medium, high }

@freezed
sealed class SharedTask with _$SharedTask {
  const factory SharedTask({
    required String id,
    required String gardenId,
    required String title,
    String? volunteerId,
    String? plotId,
    String? dueDate,
    required TaskStatus status,
    required TaskPriority priority,
    String? description,
  }) = _SharedTask;

  factory SharedTask.fromJson(Map<String, dynamic> json) =>
      _$SharedTaskFromJson(json);
}
