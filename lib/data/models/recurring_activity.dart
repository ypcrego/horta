import 'package:freezed_annotation/freezed_annotation.dart';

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
    required String volunteer,
    required String location,
    required bool active,
    required String nextOccurrence,
    required String lastDone,
    required String notes,
  }) = _RecurringActivity;

  factory RecurringActivity.fromJson(Map<String, dynamic> json) =>
      _$RecurringActivityFromJson(json);
}
