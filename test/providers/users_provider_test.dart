import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/users_provider.dart';
import 'package:horta_app/data/models/user_record.dart';

void main() {
  test('Users provider should add, update role, toggle status, and delete', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final initialUsers = container.read(usersProvider);
    final initialLength = initialUsers.length;
    expect(initialLength, greaterThanOrEqualTo(0));

    // Test add
    const newUser = UserRecord(
      id: 'test_user_1',
      gardenId: 'horta-da-vila',
      name: 'Test User',
      email: 'test@example.com',
      phone: '123456789',
      role: UserRecordRole.volunteer,
      status: UserRecordStatus.active,
      joinDate: '2026-01-01',
      lastAccess: 'Hoje',
      avatar: 'TU',
    );

    container.read(usersProvider.notifier).addUser(newUser);
    expect(container.read(usersProvider).length, initialLength + 1);
    expect(container.read(usersProvider).first.id, 'test_user_1');

    // Test update role
    container.read(usersProvider.notifier).updateUserRole('test_user_1', UserRecordRole.coordinator);
    expect(
      container.read(usersProvider).firstWhere((u) => u.id == 'test_user_1').role,
      UserRecordRole.coordinator,
    );

    // Test toggle status
    container.read(usersProvider.notifier).toggleUserStatus('test_user_1');
    expect(
      container.read(usersProvider).firstWhere((u) => u.id == 'test_user_1').status,
      UserRecordStatus.inactive,
    );

    // Test delete
    container.read(usersProvider.notifier).deleteUser('test_user_1');
    expect(container.read(usersProvider).length, initialLength);
  });
}
