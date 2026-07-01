import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/tool.dart';
import '../models/plant.dart';
import '../seed/seed_data.dart';

part 'inventory_items_provider.g.dart';

@riverpod
class Tools extends _$Tools {
  @override
  List<Tool> build() {
    return SeedData.initialTools;
  }

  void add(Tool tool) {
    state = [...state, tool];
  }

  void updateTool(Tool tool) {
    state = [
      for (final t in state)
        if (t.id == tool.id) tool else t,
    ];
  }

  void deleteTool(String id) {
    state = state.where((t) => t.id != id).toList();
  }
}

@riverpod
class Plants extends _$Plants {
  @override
  List<Plant> build() {
    return SeedData.initialPlants;
  }

  void add(Plant plant) {
    state = [...state, plant];
  }

  void updatePlant(Plant plant) {
    state = [
      for (final p in state)
        if (p.id == plant.id) plant else p,
    ];
  }

  void deletePlant(String id) {
    state = state.where((p) => p.id != id).toList();
  }
}
