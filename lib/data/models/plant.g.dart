// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Plant _$PlantFromJson(Map<String, dynamic> json) => _Plant(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  name: json['name'] as String,
  type: $enumDecode(_$PlantTypeEnumMap, json['type']),
  quantity: (json['quantity'] as num).toInt(),
  unit: json['unit'] as String,
  location: json['location'] as String,
  season: json['season'] as String,
);

Map<String, dynamic> _$PlantToJson(_Plant instance) => <String, dynamic>{
  'id': instance.id,
  'garden_id': instance.gardenId,
  'name': instance.name,
  'type': _$PlantTypeEnumMap[instance.type]!,
  'quantity': instance.quantity,
  'unit': instance.unit,
  'location': instance.location,
  'season': instance.season,
};

const _$PlantTypeEnumMap = {
  PlantType.seed: 'seed',
  PlantType.seedling: 'seedling',
  PlantType.insumo: 'insumo',
};
