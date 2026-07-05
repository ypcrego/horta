import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/utils/json_converters.dart';

part 'diary_entry.freezed.dart';
part 'diary_entry.g.dart';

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
    String? plotId,
    required ActivityType activity,
    required String observations,
    String? productionVolume,
    String? authorId,
    required String date,
  }) = _DiaryEntry;

  factory DiaryEntry.fromJson(Map<String, dynamic> json) =>
      _$DiaryEntryFromJson(json);
}
