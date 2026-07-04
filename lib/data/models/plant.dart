import 'package:freezed_annotation/freezed_annotation.dart';

part 'plant.freezed.dart';
part 'plant.g.dart';

@JsonEnum(fieldRename: FieldRename.snake)
enum PlantType { seed, seedling, insumo }

@freezed
sealed class Plant with _$Plant {
  const factory Plant({
    required String id,
    required String gardenId,
    required String name,
    required PlantType type,
    required int quantity,
    required String unit,
    required String location,
    required String season,
  }) = _Plant;

  factory Plant.fromJson(Map<String, dynamic> json) => _$PlantFromJson(json);
}
