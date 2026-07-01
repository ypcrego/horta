import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/task.dart';
import '../seed/seed_data.dart';

part 'tasks_provider.g.dart';

@riverpod
class Tasks extends _$Tasks {
  @override
  List<SharedTask> build() {
    return SeedData.initialTasks;
  }

  void add(SharedTask task) {
    state = [...state, task];
  }

  void updateTask(SharedTask task) {
    state = [
      for (final t in state)
        if (t.id == task.id) task else t,
    ];
  }

  void deleteTask(String id) {
    state = state.where((t) => t.id != id).toList();
  }
}
