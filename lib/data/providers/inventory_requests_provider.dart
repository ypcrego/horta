import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/inventory_request.dart';
import '../seed/seed_data.dart';

part 'inventory_requests_provider.g.dart';

@riverpod
class InventoryRequests extends _$InventoryRequests {
  @override
  List<SharedInventoryRequest> build() {
    return SeedData.initialInventoryRequests;
  }

  void add(SharedInventoryRequest request) {
    state = [...state, request];
  }

  void updateRequest(SharedInventoryRequest request) {
    state = [
      for (final r in state)
        if (r.id == request.id) request else r,
    ];
  }

  void deleteRequest(String id) {
    state = state.where((r) => r.id != id).toList();
  }
}
