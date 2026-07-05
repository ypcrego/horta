import 'package:freezed_annotation/freezed_annotation.dart';
import 'user.dart';

part 'inventory_request.freezed.dart';
part 'inventory_request.g.dart';

enum ReqStatus { pending, approved, denied, returned }

@freezed
sealed class SharedInventoryRequest with _$SharedInventoryRequest {
  const SharedInventoryRequest._();

  const factory SharedInventoryRequest({
    required String id,
    required String gardenId,
    String? toolId,
    @Default('') String toolName,
    required int qty,
    String? reason,
    String? returnDate,
    required String requestedAt,
    String? volunteerId,
    required ReqStatus status,
    @JsonKey(includeToJson: false) User? users,
  }) = _SharedInventoryRequest;

  factory SharedInventoryRequest.fromJson(Map<String, dynamic> json) =>
      _$SharedInventoryRequestFromJson(json);

  String get volunteerName => users?.name ?? volunteerId ?? 'Desconhecido';
}
