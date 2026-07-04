import 'package:freezed_annotation/freezed_annotation.dart';

part 'tool.freezed.dart';
part 'tool.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum ToolStatus {
  available,
  inUse,
  maintenance,
}

@freezed
sealed class Tool with _$Tool {
  const factory Tool({
    required String id,
    required String gardenId,
    required String name,
    required ToolStatus status,
    required String location,
    String? usedBy,
    String? lastUsed,
    required int quantity,
  }) = _Tool;

  factory Tool.fromJson(Map<String, dynamic> json) => _$ToolFromJson(json);
}
