import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/recurring_provider.dart';
import 'package:horta_app/data/models/recurring_activity.dart';

void main() {
  test('Recurring provider should add, update, delete, and toggle active', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final initialActivities = container.read(recurringProvider);
    final initialLength = initialActivities.length;
    expect(initialLength, greaterThanOrEqualTo(0));

    // Test add
    const newActivity = RecurringActivity(
      id: 'test_activity_1',
      gardenId: 'g1',
      title: 'Test Activity',
      category: ActivityCategory.manutencao,
      frequency: Frequency.diaria,
      weekdays: [Weekday.seg],
      time: '08:00',
      duration: '1h',
      volunteer: 'User1',
      location: 'Canteiro 1',
      active: true,
      nextOccurrence: 'Amanhã',
      lastDone: 'Hoje',
      notes: 'Test Notes',
    );

    container.read(recurringProvider.notifier).addActivity(newActivity);
    expect(container.read(recurringProvider).length, initialLength + 1);
    expect(container.read(recurringProvider).last.id, 'test_activity_1');

    // Test update
    final updatedActivity = newActivity.copyWith(title: 'Updated Test Activity');
    container.read(recurringProvider.notifier).updateActivity(updatedActivity);
    expect(container.read(recurringProvider).last.title, 'Updated Test Activity');

    // Test toggle active
    container.read(recurringProvider.notifier).toggleActive('test_activity_1');
    expect(container.read(recurringProvider).last.active, false);

    // Test delete
    container.read(recurringProvider.notifier).deleteActivity('test_activity_1');
    expect(container.read(recurringProvider).length, initialLength);
  });
}
