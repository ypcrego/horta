enum OccurrenceType {
  praga,
  doenca,
  dano,
  clima,
  manutencao,
  faltaAgua,
  outro,
}

enum Severity { low, medium, high }

class SharedOccurrence {
  final String id;
  final OccurrenceType type;
  final String plot;
  final Severity severity;
  final String description;
  final String action;
  final String author;
  final String date;
  final bool resolved;

  const SharedOccurrence({
    required this.id,
    required this.type,
    required this.plot,
    required this.severity,
    required this.description,
    required this.action,
    required this.author,
    required this.date,
    required this.resolved,
  });

  SharedOccurrence copyWith({
    String? id,
    OccurrenceType? type,
    String? plot,
    Severity? severity,
    String? description,
    String? action,
    String? author,
    String? date,
    bool? resolved,
  }) {
    return SharedOccurrence(
      id: id ?? this.id,
      type: type ?? this.type,
      plot: plot ?? this.plot,
      severity: severity ?? this.severity,
      description: description ?? this.description,
      action: action ?? this.action,
      author: author ?? this.author,
      date: date ?? this.date,
      resolved: resolved ?? this.resolved,
    );
  }
}
