import 'package:flutter/foundation.dart';

enum Frequency { diaria, semanal, quinzenal, mensal }

enum Weekday { dom, seg, ter, qua, qui, sex, sab }

enum ActivityCategory {
  irrigacao,
  limpeza,
  adubacao,
  monitoramento,
  manutencao,
  colheita,
}

@immutable
class RecurringActivity {
  final String id;
  final String title;
  final ActivityCategory category;
  final Frequency frequency;
  final List<Weekday> weekdays;
  final String time;
  final String duration;
  final String volunteer;
  final String location;
  final bool active;
  final String nextOccurrence;
  final String lastDone;
  final String notes;

  const RecurringActivity({
    required this.id,
    required this.title,
    required this.category,
    required this.frequency,
    required this.weekdays,
    required this.time,
    required this.duration,
    required this.volunteer,
    required this.location,
    required this.active,
    required this.nextOccurrence,
    required this.lastDone,
    required this.notes,
  });

  RecurringActivity copyWith({
    String? id,
    String? title,
    ActivityCategory? category,
    Frequency? frequency,
    List<Weekday>? weekdays,
    String? time,
    String? duration,
    String? volunteer,
    String? location,
    bool? active,
    String? nextOccurrence,
    String? lastDone,
    String? notes,
  }) {
    return RecurringActivity(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      frequency: frequency ?? this.frequency,
      weekdays: weekdays ?? this.weekdays,
      time: time ?? this.time,
      duration: duration ?? this.duration,
      volunteer: volunteer ?? this.volunteer,
      location: location ?? this.location,
      active: active ?? this.active,
      nextOccurrence: nextOccurrence ?? this.nextOccurrence,
      lastDone: lastDone ?? this.lastDone,
      notes: notes ?? this.notes,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is RecurringActivity &&
        other.id == id &&
        other.title == title &&
        other.category == category &&
        other.frequency == frequency &&
        listEquals(other.weekdays, weekdays) &&
        other.time == time &&
        other.duration == duration &&
        other.volunteer == volunteer &&
        other.location == location &&
        other.active == active &&
        other.nextOccurrence == nextOccurrence &&
        other.lastDone == lastDone &&
        other.notes == notes;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        category.hashCode ^
        frequency.hashCode ^
        weekdays.hashCode ^
        time.hashCode ^
        duration.hashCode ^
        volunteer.hashCode ^
        location.hashCode ^
        active.hashCode ^
        nextOccurrence.hashCode ^
        lastDone.hashCode ^
        notes.hashCode;
  }
}
