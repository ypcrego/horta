import 'package:freezed_annotation/freezed_annotation.dart';

part 'plot.freezed.dart';
part 'plot.g.dart';

@freezed
sealed class Plot with _$Plot {
  const factory Plot({
    required String id,
    required String gardenId,
    required int number,
    String? catalogId,
    required String status,
    DateTime? plantedDate,
    String? assigneeId,
    String? imageUrl,
  }) = _Plot;

  factory Plot.fromJson(Map<String, dynamic> json) => _$PlotFromJson(json);
}
