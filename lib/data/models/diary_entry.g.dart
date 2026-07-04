// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diary_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DiaryEntry _$DiaryEntryFromJson(Map<String, dynamic> json) => _DiaryEntry(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  plotNumber: json['plot_number'] as String,
  activity: $enumDecode(_$ActivityTypeEnumMap, json['activity']),
  observations: json['observations'] as String,
  productionVolume: json['production_volume'] as String?,
  author: json['author'] as String,
  date: json['date'] as String,
);

Map<String, dynamic> _$DiaryEntryToJson(_DiaryEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'plot_number': instance.plotNumber,
      'activity': _$ActivityTypeEnumMap[instance.activity]!,
      'observations': instance.observations,
      'production_volume': instance.productionVolume,
      'author': instance.author,
      'date': instance.date,
    };

const _$ActivityTypeEnumMap = {
  ActivityType.irrigacao: 'irrigacao',
  ActivityType.colheita: 'colheita',
  ActivityType.plantio: 'plantio',
  ActivityType.adubacao: 'adubacao',
  ActivityType.poda: 'poda',
  ActivityType.monitoramento: 'monitoramento',
  ActivityType.limpeza: 'limpeza',
  ActivityType.outro: 'outro',
};
