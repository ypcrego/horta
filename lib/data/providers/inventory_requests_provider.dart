import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/inventory_request.dart';
import 'supabase_provider.dart';
import 'active_garden_provider.dart';

part 'inventory_requests_provider.g.dart';

@riverpod
class InventoryRequests extends _$InventoryRequests {
  @override
  Future<List<SharedInventoryRequest>> build() async {
    final supabase = ref.watch(supabaseClientProvider);
    final gardenId = ref.watch(activeGardenProvider);

    if (gardenId == null) return [];

    final response = await supabase
        .from('inventory_requests')
        .select('*, users(*)')
        .eq('garden_id', gardenId);

    return (response as List)
        .map((json) => SharedInventoryRequest.fromJson(json))
        .toList();
  }

  Future<void> add(SharedInventoryRequest request) async {
    final supabase = ref.read(supabaseClientProvider);
    // Omit 'id' so the DB generates a UUID via gen_random_uuid().
    final payload = request.toJson()..remove('id');
    await supabase.from('inventory_requests').insert(payload);
    ref.invalidateSelf();
  }

  Future<void> updateRequest(SharedInventoryRequest request) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase
        .from('inventory_requests')
        .update(request.toJson())
        .eq('id', request.id);
    ref.invalidateSelf();
  }

  Future<void> deleteRequest(String id) async {
    final supabase = ref.read(supabaseClientProvider);
    await supabase.from('inventory_requests').delete().eq('id', id);
    ref.invalidateSelf();
  }
}
