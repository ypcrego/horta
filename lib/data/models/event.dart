import 'package:freezed_annotation/freezed_annotation.dart';

part 'event.freezed.dart';
part 'event.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum EventType { plantio, colheita, manutencao, educacao, reuniao, visita }

@freezed
sealed class SharedEvent with _$SharedEvent {
  const factory SharedEvent({
    required String id,
    required String gardenId,
    required String title,
    required String date,
    required String time,
    required String location,
    required int capacity,
    required int confirmed,
    required List<String> confirmedVolunteers,
    required EventType type,
    required String description,
  }) = _SharedEvent;

  factory SharedEvent.fromJson(Map<String, dynamic> json) =>
      _$SharedEventFromJson(json);
}
