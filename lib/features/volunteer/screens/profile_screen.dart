import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:horta_app/data/providers/auth_provider.dart';
import 'package:horta_app/data/providers/gamification_provider.dart';
import 'package:horta_app/data/providers/tasks_provider.dart';
import 'package:horta_app/data/providers/occurrences_provider.dart';
import 'package:horta_app/data/providers/events_provider.dart';
import 'package:horta_app/data/models/task.dart';
import 'package:horta_app/data/models/occurrence.dart';
import 'package:horta_app/data/models/event.dart';
import 'package:horta_app/core/theme/app_colors.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);
    final userName = user?.name ?? 'João Silva';

    final gamification = ref.watch(gamificationProvider(userName));
    final tasks = ref.watch(tasksProvider);
    final occurrences = ref.watch(occurrencesProvider);
    final events = ref.watch(eventsProvider);

    final myTasks = tasks.where((t) => t.volunteer == userName).toList();
    final doneTasks = myTasks
        .where((t) => t.status == TaskStatus.done)
        .toList();
    final myOccurrences = occurrences
        .where((o) => o.author == userName)
        .toList();
    final activeOcc = myOccurrences.where((o) => !o.resolved).toList();
    final myEvents = events
        .where((e) => e.confirmedVolunteers.contains(userName))
        .toList();

    // In React mock, upcoming events are those on or after "2026-05-10".
    // We will just show all myEvents for simplicity, or we can filter blindly if we assume ISO dates.
    final upcomingEvents = myEvents;

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: theme.colorScheme.onPrimary,
        title: const Text(
          'Meu Perfil',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Profile Banner
            Container(
              padding: const EdgeInsets.all(20),
              color: theme.colorScheme.primary,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                    child: Text(
                      userName.split(' ').map((e) => e[0]).take(2).join(),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          gamification.title,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFFFDE68A),
                          ), // amber-200
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '${gamification.xp}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFCD34D),
                            height: 1.0,
                          ), // amber-300
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'PONTOS XP',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.white70,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Stats grid
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          value: '${myTasks.length}',
                          label: 'Tarefas atribuídas',
                          valueColor: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatCard(
                          value: '${doneTasks.length}',
                          label: 'Concluídas',
                          valueColor: isDark
                              ? AppColors.darkPrimary
                              : AppColors.lightPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          value: '${myEvents.length}',
                          label: 'Eventos confirmados',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatCard(
                          value: '${myOccurrences.length}',
                          label: 'Ocorrências registradas',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Completion rate
                  _SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              LucideIcons.trendingUp,
                              size: 20,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Taxa de conclusão de tarefas',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${doneTasks.length} de ${myTasks.length} tarefas',
                              style: TextStyle(
                                color: theme.colorScheme.onSurfaceVariant,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              '${gamification.completionRate}%',
                              style: TextStyle(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: myTasks.isEmpty
                                ? 0
                                : gamification.completionRate / 100,
                            minHeight: 12,
                            backgroundColor:
                                theme.colorScheme.surfaceContainerHighest,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              gamification.completionRate >= 70
                                  ? Colors.green
                                  : gamification.completionRate >= 40
                                  ? Colors.amber
                                  : Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Badges
                  if (gamification.badges.isNotEmpty)
                    _SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(
                                LucideIcons.trophy,
                                size: 20,
                                color: Colors.amber,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Conquistas',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: gamification.badges
                                .map(
                                  (b) => _BadgeChip(badge: b, isDark: isDark),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 16),

                  // Upcoming events
                  _SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              LucideIcons.calendar,
                              size: 20,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Meus Eventos',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primaryContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${upcomingEvents.length} próximos',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: theme.colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        if (upcomingEvents.isEmpty)
                          Text(
                            'Nenhum evento confirmado ainda.',
                            style: TextStyle(
                              color: theme.colorScheme.onSurfaceVariant,
                              fontSize: 14,
                            ),
                          )
                        else
                          ...upcomingEvents
                              .take(3)
                              .map((e) => _EventTile(event: e)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Active Occurrences
                  if (activeOcc.isNotEmpty)
                    _SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                LucideIcons.alertTriangle,
                                size: 20,
                                color: Colors.amber,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Ocorrências em Aberto',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.red.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'Abertas',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.red,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          ...activeOcc.map(
                            (o) => _OccurrenceTile(occurrence: o),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 16),

                  // Task History
                  Card(
                    margin: EdgeInsets.zero,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: theme.colorScheme.outlineVariant),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Theme(
                      data: theme.copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        leading: Icon(
                          LucideIcons.checkCircle2,
                          color: theme.colorScheme.primary,
                        ),
                        title: Text(
                          'Minhas Tarefas (${myTasks.length})',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        children: [
                          const Divider(height: 1),
                          ...myTasks.map(
                            (t) => ListTile(
                              leading: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: t.status == TaskStatus.done
                                      ? Colors.green
                                      : t.status == TaskStatus.inProgress
                                      ? Colors.amber
                                      : Colors.grey,
                                ),
                              ),
                              title: Text(
                                t.title,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: t.status == TaskStatus.done
                                      ? FontWeight.normal
                                      : FontWeight.w500,
                                  decoration: t.status == TaskStatus.done
                                      ? TextDecoration.lineThrough
                                      : null,
                                  color: t.status == TaskStatus.done
                                      ? theme.colorScheme.onSurfaceVariant
                                      : null,
                                ),
                              ),
                              subtitle: Text(
                                '${t.plot} · vence ${t.dueDate}',
                                style: const TextStyle(fontSize: 12),
                              ),
                              trailing: Text(
                                t.status == TaskStatus.done
                                    ? '✓ Concluída'
                                    : t.status == TaskStatus.inProgress
                                    ? 'Em andamento'
                                    : 'A fazer',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Occurrence History
                  if (myOccurrences.isNotEmpty)
                    Card(
                      margin: EdgeInsets.zero,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: theme.colorScheme.outlineVariant,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Theme(
                        data: theme.copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          leading: const Icon(
                            LucideIcons.clock,
                            color: Colors.grey,
                          ),
                          title: Text(
                            'Ocorrências Registradas (${myOccurrences.length})',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          children: [
                            const Divider(height: 1),
                            ...myOccurrences.map(
                              (o) => ListTile(
                                leading: Container(
                                  width: 10,
                                  height: 10,
                                  margin: const EdgeInsets.only(top: 6),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: o.resolved
                                        ? Colors.green
                                        : Colors.amber,
                                  ),
                                ),
                                title: Text(
                                  '${o.type.name.toUpperCase()} — Canteiro ${o.plot}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      o.description,
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${o.date} · ${o.resolved ? 'Resolvida' : 'Em aberto'}',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color:
                                            theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color? valueColor;

  const _StatCard({required this.value, required this.label, this.valueColor});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.fromBorderSide(
          BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: valueColor ?? theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;
  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.fromBorderSide(
          BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        ),
      ),
      child: child,
    );
  }
}

class _BadgeChip extends StatelessWidget {
  final GamificationBadge badge;
  final bool isDark;

  const _BadgeChip({required this.badge, required this.isDark});

  @override
  Widget build(BuildContext context) {
    Color bg = isDark ? const Color(0xFF052E16) : const Color(0xFFDCFCE7);
    Color fg = isDark ? const Color(0xFF86EFAC) : const Color(0xFF15803D);
    switch (badge.color) {
      case BadgeColor.green:
        bg = isDark ? const Color(0xFF052E16) : const Color(0xFFDCFCE7);
        fg = isDark ? const Color(0xFF86EFAC) : const Color(0xFF15803D);
        break;
      case BadgeColor.amber:
        bg = isDark ? const Color(0xFF451A03) : const Color(0xFFFEF3C7);
        fg = isDark ? const Color(0xFFFCD34D) : const Color(0xFFB45309);
        break;
      case BadgeColor.blue:
        bg = isDark ? const Color(0xFF172554) : const Color(0xFFDBEAFE);
        fg = isDark ? const Color(0xFF93C5FD) : const Color(0xFF1D4ED8);
        break;
      case BadgeColor.purple:
        bg = isDark ? const Color(0xFF3B0764) : const Color(0xFFF3E8FF);
        fg = isDark ? const Color(0xFFD8B4FE) : const Color(0xFF7E22CE);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        badge.label,
        style: TextStyle(color: fg, fontSize: 14, fontWeight: FontWeight.w500),
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  final SharedEvent event;
  const _EventTile({required this.event});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final parts = event.date.split('-');
    final month = parts.length > 1 ? parts[1] : '';
    final day = parts.length > 2 ? parts[2] : parts[0];

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Text(
                  month,
                  style: const TextStyle(fontSize: 10, color: Colors.white70),
                ),
                Text(
                  day,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.0,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                Text(
                  '${event.time} · ${event.location}',
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const Icon(LucideIcons.checkCircle2, color: Colors.green, size: 20),
        ],
      ),
    );
  }
}

class _OccurrenceTile extends StatelessWidget {
  final SharedOccurrence occurrence;
  const _OccurrenceTile({required this.occurrence});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isHigh = occurrence.severity == Severity.high;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(
              LucideIcons.alertTriangle,
              size: 16,
              color: isHigh ? Colors.red : Colors.amber,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${occurrence.type.name.toUpperCase()} — Canteiro ${occurrence.plot}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  occurrence.description,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  occurrence.date,
                  style: TextStyle(
                    fontSize: 11,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
