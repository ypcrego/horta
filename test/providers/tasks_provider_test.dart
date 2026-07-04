import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:horta_app/data/providers/tasks_provider.dart';
import 'package:horta_app/data/models/task.dart';

void main() {
  test('Tasks provider should add, update, and delete tasks', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    // Initial state check
    final initialTasks = container.read(tasksProvider);
    final initialLength = initialTasks.length;
    expect(initialLength, greaterThanOrEqualTo(0));

    // Test add
    const newTask = SharedTask(
      id: 'test_task_1',
      gardenId: 'g1',
      title: 'Test Task',
      volunteer: 'user1',
      plot: 'Plot 1',
      dueDate: '2026-10-10',
      status: TaskStatus.todo,
      priority: TaskPriority.high,
      description: 'Test Description',
    );

    container.read(tasksProvider.notifier).add(newTask);
    expect(container.read(tasksProvider).length, initialLength + 1);
    expect(container.read(tasksProvider).last.id, 'test_task_1');

    // Test update
    final updatedTask = newTask.copyWith(status: TaskStatus.done);
    container.read(tasksProvider.notifier).updateTask(updatedTask);
    expect(container.read(tasksProvider).last.status, TaskStatus.done);

    // Test delete
    container.read(tasksProvider.notifier).deleteTask('test_task_1');
    expect(container.read(tasksProvider).length, initialLength);
  });
}
