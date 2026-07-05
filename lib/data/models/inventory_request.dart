import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/utils/json_converters.dart';

part 'inventory_request.freezed.dart';
part 'inventory_request.g.dart';

enum ReqStatus { pending, approved, denied, returned }

@freezed
sealed class SharedInventoryRequest with _$SharedInventoryRequest {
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
  }) = _SharedInventoryRequest;

  factory SharedInventoryRequest.fromJson(Map<String, dynamic> json) =>
      _$SharedInventoryRequestFromJson(json);
}
