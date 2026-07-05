// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedInventoryRequest _$SharedInventoryRequestFromJson(
  Map<String, dynamic> json,
) => _SharedInventoryRequest(
  id: json['id'] as String,
  gardenId: json['garden_id'] as String,
  toolId: json['tool_id'] as String?,
  toolName: json['tool_name'] as String? ?? '',
  qty: (json['qty'] as num).toInt(),
  reason: json['reason'] as String?,
  returnDate: json['return_date'] as String?,
  requestedAt: json['requested_at'] as String,
  volunteerId: json['volunteer_id'] as String?,
  status: $enumDecode(_$ReqStatusEnumMap, json['status']),
  users: json['users'] == null
      ? null
      : User.fromJson(json['users'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SharedInventoryRequestToJson(
  _SharedInventoryRequest instance,
) => <String, dynamic>{
  'id': instance.id,
  'garden_id': instance.gardenId,
  'tool_id': instance.toolId,
  'tool_name': instance.toolName,
  'qty': instance.qty,
  'reason': instance.reason,
  'return_date': instance.returnDate,
  'requested_at': instance.requestedAt,
  'volunteer_id': instance.volunteerId,
  'status': _$ReqStatusEnumMap[instance.status]!,
};

const _$ReqStatusEnumMap = {
  ReqStatus.pending: 'pending',
  ReqStatus.approved: 'approved',
  ReqStatus.denied: 'denied',
  ReqStatus.returned: 'returned',
};
