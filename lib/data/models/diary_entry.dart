import 'package:freezed_annotation/freezed_annotation.dart';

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
    required String plotNumber,
    required ActivityType activity,
    required String observations,
    String? productionVolume,
    required String author,
    required String date,
  }) = _DiaryEntry;

  factory DiaryEntry.fromJson(Map<String, dynamic> json) =>
      _$DiaryEntryFromJson(json);
}
