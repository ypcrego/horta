enum NotificationLevel { urgent, warning, info }

enum NotificationCategory {
  inventory,
  task,
  event,
  volunteer,
  botanical,
  occurrence,
}

class StaticNotification {
  final String id;
  final NotificationLevel level;
  final String title;
  final String description;
  final String time;
  final NotificationCategory category;
  final bool resolved;

  const StaticNotification({
    required this.id,
    required this.level,
    required this.title,
    required this.description,
    required this.time,
    required this.category,
    this.resolved = false,
  });

  StaticNotification copyWith({
    String? id,
    NotificationLevel? level,
    String? title,
    String? description,
    String? time,
    NotificationCategory? category,
    bool? resolved,
  }) {
    return StaticNotification(
      id: id ?? this.id,
      level: level ?? this.level,
      title: title ?? this.title,
      description: description ?? this.description,
      time: time ?? this.time,
      category: category ?? this.category,
      resolved: resolved ?? this.resolved,
    );
  }
}
