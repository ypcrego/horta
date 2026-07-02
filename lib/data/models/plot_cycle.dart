enum PlotStage { preparo, plantio, crescimento, colheita, pousio }

class PlotCycle {
  final String id;
  final String plot;
  final String plant;
  final PlotStage stage;
  final String plantedDate;
  final String estimatedHarvest;
  final int progress;
  final String volunteer;
  final String notes;

  const PlotCycle({
    required this.id,
    required this.plot,
    required this.plant,
    required this.stage,
    required this.plantedDate,
    required this.estimatedHarvest,
    required this.progress,
    required this.volunteer,
    required this.notes,
  });

  PlotCycle copyWith({
    String? id,
    String? plot,
    String? plant,
    PlotStage? stage,
    String? plantedDate,
    String? estimatedHarvest,
    int? progress,
    String? volunteer,
    String? notes,
  }) {
    return PlotCycle(
      id: id ?? this.id,
      plot: plot ?? this.plot,
      plant: plant ?? this.plant,
      stage: stage ?? this.stage,
      plantedDate: plantedDate ?? this.plantedDate,
      estimatedHarvest: estimatedHarvest ?? this.estimatedHarvest,
      progress: progress ?? this.progress,
      volunteer: volunteer ?? this.volunteer,
      notes: notes ?? this.notes,
    );
  }
}
