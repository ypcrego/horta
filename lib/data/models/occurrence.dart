import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/utils/json_converters.dart';

part 'occurrence.freezed.dart';
part 'occurrence.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum OccurrenceType { praga, doenca, dano, clima, manutencao, faltaAgua, outro }

@JsonEnum(fieldRename: FieldRename.snake)
enum Severity { low, medium, high }

@freezed
sealed class SharedOccurrence with _$SharedOccurrence {
  const factory SharedOccurrence({
    required String id,
    required String gardenId,
    required OccurrenceType type,
    @JsonKey(name: 'plot_id') String? plot,
    required Severity severity,
    required String description,
    required String action,
    @JsonKey(name: 'author_id') String? author,
    required String date,
    required bool resolved,
  }) = _SharedOccurrence;

  factory SharedOccurrence.fromJson(Map<String, dynamic> json) =>
      _$SharedOccurrenceFromJson(json);
}
