// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'occurrence.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedOccurrence _$SharedOccurrenceFromJson(Map<String, dynamic> json) =>
    _SharedOccurrence(
      id: json['id'] as String,
      gardenId: json['garden_id'] as String,
      type: $enumDecode(_$OccurrenceTypeEnumMap, json['type']),
      plot: json['plot'] as String,
      severity: $enumDecode(_$SeverityEnumMap, json['severity']),
      description: json['description'] as String,
      action: json['action'] as String,
      author: json['author'] as String,
      date: json['date'] as String,
      resolved: json['resolved'] as bool,
    );

Map<String, dynamic> _$SharedOccurrenceToJson(_SharedOccurrence instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'type': _$OccurrenceTypeEnumMap[instance.type]!,
      'plot': instance.plot,
      'severity': _$SeverityEnumMap[instance.severity]!,
      'description': instance.description,
      'action': instance.action,
      'author': instance.author,
      'date': instance.date,
      'resolved': instance.resolved,
    };

const _$OccurrenceTypeEnumMap = {
  OccurrenceType.praga: 'praga',
  OccurrenceType.doenca: 'doenca',
  OccurrenceType.dano: 'dano',
  OccurrenceType.clima: 'clima',
  OccurrenceType.manutencao: 'manutencao',
  OccurrenceType.faltaAgua: 'falta_agua',
  OccurrenceType.outro: 'outro',
};

const _$SeverityEnumMap = {
  Severity.low: 'low',
  Severity.medium: 'medium',
  Severity.high: 'high',
};
