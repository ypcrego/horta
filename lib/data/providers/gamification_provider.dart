import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:horta_app/data/models/task.dart';
import 'package:horta_app/data/providers/tasks_provider.dart';
import 'package:horta_app/data/providers/events_provider.dart';
import 'package:horta_app/data/providers/occurrences_provider.dart';

part 'gamification_provider.g.dart';

enum BadgeColor { green, amber, blue, purple }

class GamificationBadge {
  final String label;
  final BadgeColor color;

  const GamificationBadge({required this.label, required this.color});
}

class GamificationState {
  final int xp;
  final String title;
  final int completionRate;
  final List<GamificationBadge> badges;

  const GamificationState({
    required this.xp,
    required this.title,
    required this.completionRate,
    required this.badges,
  });
}

@riverpod
GamificationState gamification(GamificationRef ref, String userName) {
  final tasks = ref.watch(tasksProvider);
  final occurrences = ref.watch(occurrencesProvider);
  final events = ref.watch(eventsProvider);

  final myTasks = tasks.where((t) => t.volunteer == userName).toList();
  final doneTasks = myTasks.where((t) => t.status == TaskStatus.done).toList();
  final myOccurrences = occurrences.where((o) => o.author == userName).toList();
  final myEvents = events
      .where((e) => e.confirmedVolunteers.contains(userName))
      .toList();

  final xp = doneTasks.length * 10;
  const anosDeVinculo = 3; // Harcoded as per original React implementation

  String getVolunteerTitle(int years) {
    if (years < 1) return 'Aprendiz';
    if (years < 2) return 'Colaborador';
    if (years < 3) return 'Multiplicador';
    if (years < 4) return 'Facilitador';
    return 'Mestre Comunitário';
  }

  final title = getVolunteerTitle(anosDeVinculo);

  final completionRate = myTasks.isNotEmpty
      ? ((doneTasks.length / myTasks.length) * 100).round()
      : 0;

  final badges = <GamificationBadge>[];
  if (doneTasks.length >= 5) {
    badges.add(
      const GamificationBadge(label: '5 tarefas', color: BadgeColor.green),
    );
  }
  if (doneTasks.length >= 10) {
    badges.add(
      const GamificationBadge(label: '10 tarefas', color: BadgeColor.amber),
    );
  }
  if (myEvents.length >= 3) {
    badges.add(
      const GamificationBadge(label: '3 mutirões', color: BadgeColor.blue),
    );
  }
  if (myOccurrences.isNotEmpty) {
    badges.add(
      const GamificationBadge(label: 'Vigilante', color: BadgeColor.purple),
    );
  }

  return GamificationState(
    xp: xp,
    title: title,
    completionRate: completionRate,
    badges: badges,
  );
}
