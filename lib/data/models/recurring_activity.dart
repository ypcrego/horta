import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/utils/json_converters.dart';

part 'recurring_activity.freezed.dart';
part 'recurring_activity.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum Frequency { diaria, semanal, quinzenal, mensal }

@JsonEnum(fieldRename: FieldRename.snake)
enum Weekday { dom, seg, ter, qua, qui, sex, sab }

@JsonEnum(fieldRename: FieldRename.snake)
enum ActivityCategory {
  irrigacao,
  limpeza,
  adubacao,
  monitoramento,
  manutencao,
  colheita,
}

@freezed
sealed class RecurringActivity with _$RecurringActivity {
  const factory RecurringActivity({
    required String id,
    required String gardenId,
    required String title,
    required ActivityCategory category,
    required Frequency frequency,
    required List<Weekday> weekdays,
    required String time,
    required String duration,
    @JsonKey(name: 'volunteer_id') String? volunteer,
    required String location,
    required bool active,
    @JsonKey(name: 'next_occurrence') String? nextOccurrence,
    @JsonKey(name: 'last_done') String? lastDone,
    String? notes,
  }) = _RecurringActivity;

  factory RecurringActivity.fromJson(Map<String, dynamic> json) =>
      _$RecurringActivityFromJson(json);
}
