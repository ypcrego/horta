// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plot_cycle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlotCycle _$PlotCycleFromJson(Map<String, dynamic> json) => _PlotCycle(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  plot: json['plot'] as String,
  plant: json['plant'] as String,
  stage: $enumDecode(_$PlotStageEnumMap, json['stage']),
  plantedDate: json['planted_date'] as String,
  estimatedHarvest: json['estimated_harvest'] as String,
  progress: (json['progress'] as num).toInt(),
  volunteer: json['volunteer'] as String,
  notes: json['notes'] as String,
);

Map<String, dynamic> _$PlotCycleToJson(_PlotCycle instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'plot': instance.plot,
      'plant': instance.plant,
      'stage': _$PlotStageEnumMap[instance.stage]!,
      'planted_date': instance.plantedDate,
      'estimated_harvest': instance.estimatedHarvest,
      'progress': instance.progress,
      'volunteer': instance.volunteer,
      'notes': instance.notes,
    };

const _$PlotStageEnumMap = {
  PlotStage.preparo: 'preparo',
  PlotStage.plantio: 'plantio',
  PlotStage.crescimento: 'crescimento',
  PlotStage.colheita: 'colheita',
  PlotStage.pousio: 'pousio',
};
