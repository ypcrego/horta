import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/utils/json_converters.dart';

part 'diary_entry.freezed.dart';
part 'diary_entry.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum ActivityType {
  irrigacao,
  colheita,
  plantio,
  adubacao,
  poda,
  monitoramento,
  limpeza,
  outro,
}

@freezed
sealed class DiaryEntry with _$DiaryEntry {
  const factory DiaryEntry({
    required String id,
    required String gardenId,
    @JsonKey(name: 'plot_id') String? plotNumber,
    required ActivityType activity,
    required String observations,
    @JsonKey(name: 'production_volume') String? productionVolume,
    @JsonKey(name: 'author_id') String? author,
    required String date,
  }) = _DiaryEntry;

  factory DiaryEntry.fromJson(Map<String, dynamic> json) =>
      _$DiaryEntryFromJson(json);
}
