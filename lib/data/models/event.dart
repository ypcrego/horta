import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/utils/json_converters.dart';

part 'event.freezed.dart';
part 'event.g.dart';

enum EventType { plantio, colheita, manutencao, educacao, reuniao, visita }

@freezed
sealed class SharedEvent with _$SharedEvent {
  const factory SharedEvent({
    required String id,
    required String gardenId,
    required String title,
    required String startTime,
    required String location,
    required int capacity,
    @Default(0) int confirmed,
    @Default([]) List<String> confirmedVolunteers,
    required EventType type,
    String? description,
  }) = _SharedEvent;

  factory SharedEvent.fromJson(Map<String, dynamic> json) =>
      _$SharedEventFromJson(json);
}
