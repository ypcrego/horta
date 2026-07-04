import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/notifications_provider.dart';

void main() {
  test('Notifications provider should resolve, resolveAll, and remove', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final initialNotifications = container.read(notificationsProvider);
    final initialLength = initialNotifications.length;
    expect(initialLength, greaterThanOrEqualTo(0));

    if (initialLength > 0) {
      final firstId = initialNotifications.first.id;

      // Test resolve
      container.read(notificationsProvider.notifier).resolve(firstId);
      expect(
        container.read(notificationsProvider).firstWhere((n) => n.id == firstId).resolved,
        true,
      );

      // Test remove
      container.read(notificationsProvider.notifier).remove(firstId);
      expect(container.read(notificationsProvider).length, initialLength - 1);

      // Test resolveAll
      container.read(notificationsProvider.notifier).resolveAll();
      final allResolved = container.read(notificationsProvider).every((n) => n.resolved);
      expect(allResolved, true);
    }
  });
}
