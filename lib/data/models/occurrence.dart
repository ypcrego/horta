import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/utils/json_converters.dart';

part 'occurrence.freezed.dart';
part 'occurrence.g.dart';

enum OccurrenceType { praga, doenca, dano, clima, manutencao, faltaAgua, outro }

enum Severity { low, medium, high }

@freezed
sealed class SharedOccurrence with _$SharedOccurrence {
  const factory SharedOccurrence({
    required String id,
    required String gardenId,
    required OccurrenceType type,
    String? plotId,
    required Severity severity,
    required String description,
    required String action,
    String? authorId,
    required String date,
    required bool resolved,
  }) = _SharedOccurrence;

  factory SharedOccurrence.fromJson(Map<String, dynamic> json) =>
      _$SharedOccurrenceFromJson(json);
}
