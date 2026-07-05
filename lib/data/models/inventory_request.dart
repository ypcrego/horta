import 'package:freezed_annotation/freezed_annotation.dart';
import 'tool.dart';
import 'user.dart';

part 'inventory_request.freezed.dart';
part 'inventory_request.g.dart';

enum ReqStatus { pending, approved, denied, returned }

@freezed
sealed class InventoryTarget with _$InventoryTarget {
  const factory InventoryTarget.tool(String toolId) = _ToolTarget;
  const factory InventoryTarget.plant(String seedInventoryId) = _PlantTarget;

  factory InventoryTarget.fromJson(Map<String, dynamic> json) =>
      _$InventoryTargetFromJson(json);
}

@freezed
sealed class SharedInventoryRequest with _$SharedInventoryRequest {
  const SharedInventoryRequest._();

  const factory SharedInventoryRequest({
    required String id,
    required String gardenId,
    required InventoryTarget target,
    required int qty,
    String? reason,
    DateTime? returnDate,
    required DateTime requestedAt,
    String? volunteerId,
    required ReqStatus status,
    @JsonKey(includeToJson: false) User? users,
    @JsonKey(includeToJson: false) Tool? tools,
  }) = _SharedInventoryRequest;

  factory SharedInventoryRequest.fromJson(Map<String, dynamic> json) =>
      _$SharedInventoryRequestFromJson(json);

  String get volunteerName => users?.name ?? volunteerId ?? 'Desconhecido';
  String get toolName => tools?.name ?? 'Desconhecido';
}
