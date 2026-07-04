// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedTask _$SharedTaskFromJson(Map<String, dynamic> json) => _SharedTask(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  title: json['title'] as String,
  volunteer: json['volunteer'] as String,
  plot: json['plot'] as String,
  dueDate: json['due_date'] as String,
  status: $enumDecode(_$TaskStatusEnumMap, json['status']),
  priority: $enumDecode(_$TaskPriorityEnumMap, json['priority']),
  description: json['description'] as String,
);

Map<String, dynamic> _$SharedTaskToJson(_SharedTask instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'title': instance.title,
      'volunteer': instance.volunteer,
      'plot': instance.plot,
      'due_date': instance.dueDate,
      'status': _$TaskStatusEnumMap[instance.status]!,
      'priority': _$TaskPriorityEnumMap[instance.priority]!,
      'description': instance.description,
    };

const _$TaskStatusEnumMap = {
  TaskStatus.todo: 'todo',
  TaskStatus.inProgress: 'in_progress',
  TaskStatus.done: 'done',
  TaskStatus.blockedProgress: 'blocked_progress',
  TaskStatus.missingMaterial: 'missing_material',
};

const _$TaskPriorityEnumMap = {
  TaskPriority.low: 'low',
  TaskPriority.medium: 'medium',
  TaskPriority.high: 'high',
};
