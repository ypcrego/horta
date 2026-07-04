import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/inventory_items_provider.dart';
import 'package:horta_app/data/models/tool.dart';
import 'package:horta_app/data/models/plant.dart';

void main() {
  group('Inventory Items Providers', () {
    test('Tools provider should add, update, and delete', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final initialTools = container.read(toolsProvider);
      final initialLength = initialTools.length;

      // Test add
      const newTool = Tool(
        id: 'test_tool_1',
        gardenId: 'global-garden-1',
        name: 'Test Tool',
        quantity: 5,
        status: ToolStatus.available,
        location: 'Depósito',
      );

      container.read(toolsProvider.notifier).add(newTool);
      expect(container.read(toolsProvider).length, initialLength + 1);
      expect(container.read(toolsProvider).last.id, 'test_tool_1');

      // Test update
      final updatedTool = newTool.copyWith(name: 'Updated Test Tool');
      container.read(toolsProvider.notifier).updateTool(updatedTool);
      expect(container.read(toolsProvider).last.name, 'Updated Test Tool');

      // Test delete
      container.read(toolsProvider.notifier).deleteTool('test_tool_1');
      expect(container.read(toolsProvider).length, initialLength);
    });

    test('Plants provider should add, update, and delete', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final initialPlants = container.read(plantsProvider);
      final initialLength = initialPlants.length;

      // Test add
      const newPlant = Plant(
        id: 'test_plant_1',
        gardenId: 'global-garden-1',
        name: 'Test Plant',
        type: PlantType.seed,
        quantity: 10,
        unit: 'pct',
        location: 'Armário',
        season: 'Verão',
      );

      container.read(plantsProvider.notifier).add(newPlant);
      expect(container.read(plantsProvider).length, initialLength + 1);
      expect(container.read(plantsProvider).last.id, 'test_plant_1');

      // Test update
      final updatedPlant = newPlant.copyWith(name: 'Updated Test Plant');
      container.read(plantsProvider.notifier).updatePlant(updatedPlant);
      expect(container.read(plantsProvider).last.name, 'Updated Test Plant');

      // Test delete
      container.read(plantsProvider.notifier).deletePlant('test_plant_1');
      expect(container.read(plantsProvider).length, initialLength);
    });
  });
}
