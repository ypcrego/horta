import 'package:freezed_annotation/freezed_annotation.dart';

part 'plot_cycle.freezed.dart';
part 'plot_cycle.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum PlotStage { preparo, plantio, crescimento, colheita, pousio }

@freezed
sealed class PlotCycle with _$PlotCycle {
  const factory PlotCycle({
    required String id,
    required String gardenId,
    required String plot,
    required String plant,
    required PlotStage stage,
    required String plantedDate,
    required String estimatedHarvest,
    required int progress,
    required String volunteer,
    required String notes,
  }) = _PlotCycle;

  factory PlotCycle.fromJson(Map<String, dynamic> json) =>
      _$PlotCycleFromJson(json);
}
