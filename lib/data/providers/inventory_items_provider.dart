import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/tool.dart';
import '../models/plant.dart';
import 'supabase_provider.dart';
import 'active_garden_provider.dart';

part 'inventory_items_provider.g.dart';

@riverpod
class Tools extends _$Tools {
  @override
  Future<List<Tool>> build() async {
    final supabase = ref.watch(supabaseClientProvider);
    final gardenId = ref.watch(activeGardenProvider);
    
    if (gardenId == null) return [];

    final response = await supabase
        .from('tools')
        .select('*, users(*)')
        .eq('garden_id', gardenId);

    return (response as List).map((json) => Tool.fromJson(json)).toList();
  }

  Future<void> add(Tool tool) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('tools').insert(tool.toJson());
    ref.invalidateSelf();
  }

  Future<void> updateTool(Tool tool) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('tools').update(tool.toJson()).eq('id', tool.id);
    ref.invalidateSelf();
  }

  Future<void> deleteTool(String id) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('tools').delete().eq('id', id);
    ref.invalidateSelf();
  }
}

@riverpod
class Plants extends _$Plants {
  @override
  Future<List<Plant>> build() async {
    final supabase = ref.watch(supabaseClientProvider);
    final gardenId = ref.watch(activeGardenProvider);

    if (gardenId == null) return [];

    final response = await supabase
        .from('seed_inventory')
        .select('*, botanical_catalog(*)')
        .eq('garden_id', gardenId);

    return (response as List).map((json) => Plant.fromJson(json)).toList();
  }

  Future<void> add(Plant plant) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('seed_inventory').insert(plant.toJson());
    ref.invalidateSelf();
  }

  Future<void> updatePlant(Plant plant) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('seed_inventory').update(plant.toJson()).eq('id', plant.id);
    ref.invalidateSelf();
  }

  Future<void> deletePlant(String id) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('seed_inventory').delete().eq('id', id);
    ref.invalidateSelf();
  }
}
