enum ReqStatus {
  pending,
  approved,
  denied,
  returned,
}

class SharedInventoryRequest {
  final String id;
  final String toolId;
  final String toolName;
  final int qty;
  final String reason;
  final String returnDate;
  final String requestedAt;
  final String volunteer;
  final ReqStatus status;

  const SharedInventoryRequest({
    required this.id,
    required this.toolId,
    required this.toolName,
    required this.qty,
    required this.reason,
    required this.returnDate,
    required this.requestedAt,
    required this.volunteer,
    required this.status,
  });

  SharedInventoryRequest copyWith({
    String? id,
    String? toolId,
    String? toolName,
    int? qty,
    String? reason,
    String? returnDate,
    String? requestedAt,
    String? volunteer,
    ReqStatus? status,
  }) {
    return SharedInventoryRequest(
      id: id ?? this.id,
      toolId: toolId ?? this.toolId,
      toolName: toolName ?? this.toolName,
      qty: qty ?? this.qty,
      reason: reason ?? this.reason,
      returnDate: returnDate ?? this.returnDate,
      requestedAt: requestedAt ?? this.requestedAt,
      volunteer: volunteer ?? this.volunteer,
      status: status ?? this.status,
    );
  }
}
