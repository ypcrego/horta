enum ActivityType {
  irrigacao,
  colheita,
  plantio,
  adubacao,
  poda,
  monitoramento,
  limpeza,
  outro,
}

class DiaryEntry {
  final String id;
  final String plotNumber;
  final ActivityType activity;
  final String observations;
  final String? productionVolume;
  final String author;
  final String date;

  const DiaryEntry({
    required this.id,
    required this.plotNumber,
    required this.activity,
    required this.observations,
    this.productionVolume,
    required this.author,
    required this.date,
  });

  DiaryEntry copyWith({
    String? id,
    String? plotNumber,
    ActivityType? activity,
    String? observations,
    String? productionVolume,
    String? author,
    String? date,
  }) {
    return DiaryEntry(
      id: id ?? this.id,
      plotNumber: plotNumber ?? this.plotNumber,
      activity: activity ?? this.activity,
      observations: observations ?? this.observations,
      productionVolume: productionVolume ?? this.productionVolume,
      author: author ?? this.author,
      date: date ?? this.date,
    );
  }
}
