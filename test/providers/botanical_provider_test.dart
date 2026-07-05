import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/botanical_provider.dart';
import 'package:horta_app/data/models/plot_cycle.dart';

void main() {
  test('Botanical provider should add, update, and delete', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final initialCycles = container.read(botanicalProvider);
    final initialLength = initialCycles.value?.length ?? 0;
    expect(initialLength, greaterThanOrEqualTo(0));

    // Test add
    const newCycle = PlotCycle(
      id: 'test_cycle_1',
      gardenId: 'default',
      plot: 'Canteiro Teste',
      plant: 'Planta Teste',
      stage: PlotStage.preparo,
      plantedDate: '2026-01-01',
      estimatedHarvest: '2026-02-01',
      progress: 10,
      volunteer: 'User1',
      notes: 'Test notes',
    );

    container.read(botanicalProvider.notifier).addCycle(newCycle);
    expect(container.read(botanicalProvider).value?.length, initialLength + 1);
    expect(container.read(botanicalProvider).value?.last.id, 'test_cycle_1');

    // Test update
    final updatedCycle = newCycle.copyWith(plant: 'Planta Teste 2');
    container.read(botanicalProvider.notifier).updateCycle(updatedCycle);
    expect(container.read(botanicalProvider).value?.last.plant, 'Planta Teste 2');

    // Test delete
    container.read(botanicalProvider.notifier).deleteCycle('test_cycle_1');
    expect(container.read(botanicalProvider).value?.length, initialLength);
  });
}
