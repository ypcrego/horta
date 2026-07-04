import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/inventory_requests_provider.dart';
import 'package:horta_app/data/models/inventory_request.dart';

void main() {
  test('InventoryRequests provider should add, update, and delete', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final initialRequests = container.read(inventoryRequestsProvider);
    final initialLength = initialRequests.length;
    expect(initialLength, greaterThanOrEqualTo(0));

    // Test add
    const newRequest = SharedInventoryRequest(
      id: 'test_req_1',
      gardenId: 'g1',
      toolId: 't1',
      toolName: 'Test Tool',
      qty: 5,
      reason: 'For testing',
      returnDate: '2026-10-10',
      requestedAt: '2026-10-09',
      volunteer: 'User1',
      status: ReqStatus.pending,
    );

    container.read(inventoryRequestsProvider.notifier).add(newRequest);
    expect(container.read(inventoryRequestsProvider).length, initialLength + 1);
    expect(container.read(inventoryRequestsProvider).last.id, 'test_req_1');

    // Test update
    final updatedRequest = newRequest.copyWith(toolName: 'Updated Test Tool');
    container.read(inventoryRequestsProvider.notifier).updateRequest(updatedRequest);
    expect(container.read(inventoryRequestsProvider).last.toolName, 'Updated Test Tool');

    // Test delete
    container.read(inventoryRequestsProvider.notifier).deleteRequest('test_req_1');
    expect(container.read(inventoryRequestsProvider).length, initialLength);
  });
}
