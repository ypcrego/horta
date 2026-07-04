import 'package:freezed_annotation/freezed_annotation.dart';

part 'inventory_request.freezed.dart';
part 'inventory_request.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum ReqStatus { pending, approved, denied, returned }

@freezed
sealed class SharedInventoryRequest with _$SharedInventoryRequest {
  const factory SharedInventoryRequest({
    required String id,
    required String gardenId,
    required String toolId,
    required String toolName,
    required int qty,
    required String reason,
    required String returnDate,
    required String requestedAt,
    required String volunteer,
    required ReqStatus status,
  }) = _SharedInventoryRequest;

  factory SharedInventoryRequest.fromJson(Map<String, dynamic> json) =>
      _$SharedInventoryRequestFromJson(json);
}
