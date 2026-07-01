enum PlantType {
  seed,
  seedling,
  insumo,
}

class Plant {
  final String id;
  final String name;
  final PlantType type;
  final int quantity;
  final String unit;
  final String location;
  final String season;

  const Plant({
    required this.id,
    required this.name,
    required this.type,
    required this.quantity,
    required this.unit,
    required this.location,
    required this.season,
  });

  Plant copyWith({
    String? id,
    String? name,
    PlantType? type,
    int? quantity,
    String? unit,
    String? location,
    String? season,
  }) {
    return Plant(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      location: location ?? this.location,
      season: season ?? this.season,
    );
  }
}
