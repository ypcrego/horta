import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/status_chip.dart';
import '../../../data/models/task.dart';
import '../../../data/providers/auth_provider.dart';
import '../../../data/providers/tasks_provider.dart';

class TaskManagementScreen extends ConsumerStatefulWidget {
  const TaskManagementScreen({super.key});

  @override
  ConsumerState<TaskManagementScreen> createState() =>
      _TaskManagementScreenState();
}

class _TaskManagementScreenState extends ConsumerState<TaskManagementScreen> {
  String _activeFilter = 'all';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider);
    final currentVolunteer = user?.name ?? 'João Silva';

    final tasks = ref.watch(tasksProvider);
    final myTasks =
        tasks.where((t) => t.volunteer == currentVolunteer).toList();

    final filtered = myTasks.where((t) {
      final matchesFilter = _activeFilter == 'all' ||
          _taskStatusToString(t.status) == _activeFilter;
      final matchesSearch = _searchQuery.isEmpty ||
          t.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          t.plot.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesFilter && matchesSearch;
    }).toList();

    final counts = {
      'all': myTasks.length,
      'todo': myTasks.where((t) => t.status == TaskStatus.todo).length,
      'in_progress':
          myTasks.where((t) => t.status == TaskStatus.inProgress).length,
      'done': myTasks.where((t) => t.status == TaskStatus.done).length,
      'blocked_progress':
          myTasks.where((t) => t.status == TaskStatus.blockedProgress).length,
      'missing_material':
          myTasks.where((t) => t.status == TaskStatus.missingMaterial).length,
    };

    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Minhas Tarefas'),
            Text(
              '${counts['todo']! + counts['in_progress']!} pendentes · ${counts['done']} concluídas',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/volunteer');
            }
          },
        ),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              border: Border(
                bottom: BorderSide(
                  color:
                      theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
                ),
              ),
            ),
            child: Column(
              children: [
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Buscar tarefa ou canteiro...',
                    prefixIcon: const Icon(LucideIcons.search, size: 20),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          BorderSide(color: theme.colorScheme.outlineVariant),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          BorderSide(color: theme.colorScheme.outlineVariant),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('all', 'Todas', counts['all']!),
                      const SizedBox(width: 8),
                      _buildFilterChip('todo', 'A Fazer', counts['todo']!),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        'in_progress',
                        'Em Andamento',
                        counts['in_progress']!,
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        'blocked_progress',
                        'Bloqueadas',
                        counts['blocked_progress']!,
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip(
                        'missing_material',
                        'Material Faltando',
                        counts['missing_material']!,
                      ),
                      const SizedBox(width: 8),
                      _buildFilterChip('done', 'Concluídas', counts['done']!),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child:
                filtered.isEmpty
                    ? _buildEmptyState(theme)
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final task = filtered[index];
                          return _buildTaskCard(context, task);
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String id, String label, int count) {
    final theme = Theme.of(context);
    final isSelected = _activeFilter == id;

    return FilterChip(
      selected: isSelected,
      showCheckmark: false,
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color:
                  isSelected
                      ? theme.colorScheme.onPrimary.withValues(alpha: 0.2)
                      : theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              count.toString(),
              style: TextStyle(
                fontSize: 10,
                color:
                    isSelected
                        ? theme.colorScheme.onPrimary
                        : theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      onSelected: (selected) {
        setState(() {
          _activeFilter = id;
        });
      },
      backgroundColor: theme.colorScheme.surfaceContainerHighest.withValues(
        alpha: 0.5,
      ),
      selectedColor: theme.colorScheme.primary,
      labelStyle: TextStyle(
        color:
            isSelected
                ? theme.colorScheme.onPrimary
                : theme.colorScheme.onSurfaceVariant,
        fontSize: 13,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: isSelected ? theme.colorScheme.primary : Colors.transparent,
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            LucideIcons.checkCircle2,
            size: 48,
            color: AppColors.lightSuccess,
          ),
          const SizedBox(height: 16),
          Text(
            _activeFilter == 'done'
                ? 'Nenhuma tarefa concluída ainda'
                : 'Nenhuma tarefa pendente!',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _activeFilter == 'all'
                ? 'O coordenador ainda não atribuiu tarefas a você.'
                : 'Tente outro filtro.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, SharedTask task) {
    final theme = Theme.of(context);
    final isDone = task.status == TaskStatus.done;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        padding: const EdgeInsets.all(16),
        child: Opacity(
          opacity: isDone ? 0.7 : 1.0,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: _getStatusIcon(task.status),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            task.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              decoration:
                                  isDone ? TextDecoration.lineThrough : null,
                              color:
                                  isDone
                                      ? theme.colorScheme.onSurfaceVariant
                                      : null,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        StatusChip(
                          label: _getTaskPriorityLabel(task.priority),
                          color: _getTaskPriorityColor(task.priority),
                        ),
                      ],
                    ),
                    if (task.description.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        task.description,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        if (task.plot.isNotEmpty)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                LucideIcons.mapPin,
                                size: 14,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                task.plot,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        if (task.dueDate.isNotEmpty)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                LucideIcons.calendar,
                                size: 14,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Vence em ${task.dueDate}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        color:
                            isDone
                                ? theme.colorScheme.surfaceContainerHighest
                                    .withValues(alpha: 0.5)
                                : theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color:
                              isDone
                                  ? theme.colorScheme.outlineVariant
                                  : theme.colorScheme.primary.withValues(
                                      alpha: 0.2,
                                    ),
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<TaskStatus>(
                          value: task.status,
                          isExpanded: true,
                          icon: const Icon(LucideIcons.chevronDown, size: 16),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                            color:
                                isDone
                                    ? theme.colorScheme.onSurfaceVariant
                                    : theme.colorScheme.onSurface,
                          ),
                          onChanged: (TaskStatus? newValue) {
                            if (newValue != null && newValue != task.status) {
                              ref
                                  .read(tasksProvider.notifier)
                                  .updateTask(task.copyWith(status: newValue));
                            }
                          },
                          items:
                              TaskStatus.values.map((status) {
                                return DropdownMenuItem(
                                  value: status,
                                  child: Text(_getTaskStatusLabel(status)),
                                );
                              }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _taskStatusToString(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return 'todo';
      case TaskStatus.inProgress:
        return 'in_progress';
      case TaskStatus.done:
        return 'done';
      case TaskStatus.blockedProgress:
        return 'blocked_progress';
      case TaskStatus.missingMaterial:
        return 'missing_material';
    }
  }

  String _getTaskStatusLabel(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return 'A Fazer';
      case TaskStatus.inProgress:
        return 'Em Andamento';
      case TaskStatus.done:
        return 'Concluída';
      case TaskStatus.blockedProgress:
        return 'Bloqueada: Incapaz de progredir';
      case TaskStatus.missingMaterial:
        return 'Bloqueada: Falta material/ferramenta';
    }
  }

  Widget _getStatusIcon(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return const Icon(
          LucideIcons.alertCircle,
          size: 20,
          color: Colors.grey,
        );
      case TaskStatus.inProgress:
        return const Icon(LucideIcons.clock, size: 20, color: Colors.amber);
      case TaskStatus.done:
        return const Icon(
          LucideIcons.checkCircle2,
          size: 20,
          color: Colors.green,
        );
      case TaskStatus.blockedProgress:
        return const Icon(LucideIcons.alertCircle, size: 20, color: Colors.red);
      case TaskStatus.missingMaterial:
        return const Icon(
          LucideIcons.alertCircle,
          size: 20,
          color: Colors.orange,
        );
    }
  }

  String _getTaskPriorityLabel(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return 'Urgente';
      case TaskPriority.medium:
        return 'Normal';
      case TaskPriority.low:
        return 'Baixa';
    }
  }

  Color _getTaskPriorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return AppColors.lightDestructive;
      case TaskPriority.medium:
        return AppColors.lightWarning;
      case TaskPriority.low:
        return AppColors.lightSuccess;
    }
  }
}
