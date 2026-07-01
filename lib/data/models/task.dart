enum TaskStatus {
  todo,
  inProgress,
  done,
  blockedProgress,
  missingMaterial,
}

enum TaskPriority { low, medium, high }

class SharedTask {
  final String id;
  final String title;
  final String volunteer;
  final String plot;
  final String dueDate;
  final TaskStatus status;
  final TaskPriority priority;
  final String description;

  const SharedTask({
    required this.id,
    required this.title,
    required this.volunteer,
    required this.plot,
    required this.dueDate,
    required this.status,
    required this.priority,
    required this.description,
  });

  SharedTask copyWith({
    String? id,
    String? title,
    String? volunteer,
    String? plot,
    String? dueDate,
    TaskStatus? status,
    TaskPriority? priority,
    String? description,
  }) {
    return SharedTask(
      id: id ?? this.id,
      title: title ?? this.title,
      volunteer: volunteer ?? this.volunteer,
      plot: plot ?? this.plot,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      description: description ?? this.description,
    );
  }
}
