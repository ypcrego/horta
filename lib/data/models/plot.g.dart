// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Plot _$PlotFromJson(Map<String, dynamic> json) => _Plot(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  number: (json['number'] as num).toInt(),
  catalogId: json['catalog_id'] as String?,
  status: json['status'] as String,
  plantedDate: json['planted_date'] == null
      ? null
      : DateTime.parse(json['planted_date'] as String),
  assigneeId: json['assignee_id'] as String?,
  imageUrl: json['image_url'] as String?,
);

Map<String, dynamic> _$PlotToJson(_Plot instance) => <String, dynamic>{
  'id': instance.id,
  'garden_id': instance.gardenId,
  'number': instance.number,
  'catalog_id': instance.catalogId,
  'status': instance.status,
  'planted_date': instance.plantedDate?.toIso8601String(),
  'assignee_id': instance.assigneeId,
  'image_url': instance.imageUrl,
};
