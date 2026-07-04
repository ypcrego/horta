// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedEvent _$SharedEventFromJson(Map<String, dynamic> json) => _SharedEvent(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  title: json['title'] as String,
  date: json['date'] as String,
  time: json['time'] as String,
  location: json['location'] as String,
  capacity: (json['capacity'] as num).toInt(),
  confirmed: (json['confirmed'] as num).toInt(),
  confirmedVolunteers: (json['confirmed_volunteers'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  type: $enumDecode(_$EventTypeEnumMap, json['type']),
  description: json['description'] as String,
);

Map<String, dynamic> _$SharedEventToJson(_SharedEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'garden_id': instance.gardenId,
      'title': instance.title,
      'date': instance.date,
      'time': instance.time,
      'location': instance.location,
      'capacity': instance.capacity,
      'confirmed': instance.confirmed,
      'confirmed_volunteers': instance.confirmedVolunteers,
      'type': _$EventTypeEnumMap[instance.type]!,
      'description': instance.description,
    };

const _$EventTypeEnumMap = {
  EventType.plantio: 'plantio',
  EventType.colheita: 'colheita',
  EventType.manutencao: 'manutencao',
  EventType.educacao: 'educacao',
  EventType.reuniao: 'reuniao',
  EventType.visita: 'visita',
};
