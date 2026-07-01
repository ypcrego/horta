enum ToolStatus {
  available,
  inUse,
  maintenance,
}

class Tool {
  final String id;
  final String name;
  final ToolStatus status;
  final String location;
  final String? usedBy;
  final String? lastUsed;
  final int quantity;

  const Tool({
    required this.id,
    required this.name,
    required this.status,
    required this.location,
    this.usedBy,
    this.lastUsed,
    required this.quantity,
  });

  Tool copyWith({
    String? id,
    String? name,
    ToolStatus? status,
    String? location,
    String? usedBy,
    String? lastUsed,
    int? quantity,
  }) {
    return Tool(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      location: location ?? this.location,
      usedBy: usedBy ?? this.usedBy,
      lastUsed: lastUsed ?? this.lastUsed,
      quantity: quantity ?? this.quantity,
    );
  }
}
