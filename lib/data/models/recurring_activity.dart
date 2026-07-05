import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/utils/json_converters.dart';

part 'recurring_activity.freezed.dart';
part 'recurring_activity.g.dart';

enum Frequency { diaria, semanal, quinzenal, mensal }

enum Weekday { dom, seg, ter, qua, qui, sex, sab }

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
    String? volunteerId,
    required String location,
    required bool active,
    String? nextOccurrence,
    String? lastDone,
    String? notes,
  }) = _RecurringActivity;

  factory RecurringActivity.fromJson(Map<String, dynamic> json) =>
      _$RecurringActivityFromJson(json);
}
