enum EventType {
  plantio,
  colheita,
  manutencao,
  educacao,
  reuniao,
  visita,
}

class SharedEvent {
  final String id;
  final String title;
  final String date;
  final String time;
  final String location;
  final int capacity;
  final int confirmed;
  final List<String> confirmedVolunteers;
  final EventType type;
  final String description;

  const SharedEvent({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.location,
    required this.capacity,
    required this.confirmed,
    required this.confirmedVolunteers,
    required this.type,
    required this.description,
  });

  SharedEvent copyWith({
    String? id,
    String? title,
    String? date,
    String? time,
    String? location,
    int? capacity,
    int? confirmed,
    List<String>? confirmedVolunteers,
    EventType? type,
    String? description,
  }) {
    return SharedEvent(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      time: time ?? this.time,
      location: location ?? this.location,
      capacity: capacity ?? this.capacity,
      confirmed: confirmed ?? this.confirmed,
      confirmedVolunteers: confirmedVolunteers ?? this.confirmedVolunteers,
      type: type ?? this.type,
      description: description ?? this.description,
    );
  }
}
