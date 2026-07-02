import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/task.dart';
import '../../../data/providers/tasks_provider.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/status_badge.dart';
import '../../../shared/widgets/confirm_dialog.dart';

class CoordinatorTasksScreen extends ConsumerStatefulWidget {
  const CoordinatorTasksScreen({super.key});

  @override
  ConsumerState<CoordinatorTasksScreen> createState() =>
      _CoordinatorTasksScreenState();
}

class _CoordinatorTasksScreenState
    extends ConsumerState<CoordinatorTasksScreen> {
  String _searchQuery = '';
  String _selectedVolunteer = 'Todos';

  static const _volunteers = [
    'Todos',
    'Ana Lima',
    'Carlos Santos',
    'Maria Souza',
    'Pedro Costa',
    'João Ferreira',
    'João Silva',
  ];

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(tasksProvider);

    final filteredTasks = tasks.where((t) {
      final matchesSearch = t.title.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      final matchesVolunteer =
          _selectedVolunteer == 'Todos' || t.volunteer == _selectedVolunteer;
      return matchesSearch && matchesVolunteer;
    }).toList();

    final todoTasks = filteredTasks
        .where((t) => t.status == TaskStatus.todo)
        .toList();
    final inProgressTasks = filteredTasks
        .where((t) => t.status == TaskStatus.inProgress)
        .toList();
    final doneTasks = filteredTasks
        .where((t) => t.status == TaskStatus.done)
        .toList();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Gestão de Tarefas'),
          actions: [
            IconButton(
              icon: const Icon(Icons.add),
              onPressed: () => _showTaskForm(context, null),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(110),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Buscar tarefa...',
                            prefixIcon: const Icon(Icons.search),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 0,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onChanged: (val) =>
                              setState(() => _searchQuery = val),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 1,
                        child: DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 0,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          isExpanded: true,
                          initialValue: _selectedVolunteer,
                          items: _volunteers
                              .map(
                                (v) => DropdownMenuItem(
                                  value: v,
                                  child: Text(
                                    v,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedVolunteer = val);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const TabBar(
                  tabs: [
                    Tab(text: 'A Fazer'),
                    Tab(text: 'Andamento'),
                    Tab(text: 'Concluídas'),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _TaskListTab(
              tasks: todoTasks,
              onEdit: (task) => _showTaskForm(context, task),
              onDelete: (task) => _confirmDelete(context, task),
              onStatusChange: (task, newStatus) {
                ref
                    .read(tasksProvider.notifier)
                    .updateTask(task.copyWith(status: newStatus));
              },
            ),
            _TaskListTab(
              tasks: inProgressTasks,
              onEdit: (task) => _showTaskForm(context, task),
              onDelete: (task) => _confirmDelete(context, task),
              onStatusChange: (task, newStatus) {
                ref
                    .read(tasksProvider.notifier)
                    .updateTask(task.copyWith(status: newStatus));
              },
            ),
            _TaskListTab(
              tasks: doneTasks,
              onEdit: (task) => _showTaskForm(context, task),
              onDelete: (task) => _confirmDelete(context, task),
              onStatusChange: (task, newStatus) {
                ref
                    .read(tasksProvider.notifier)
                    .updateTask(task.copyWith(status: newStatus));
              },
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, SharedTask task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const ConfirmDialog(
        title: 'Excluir tarefa?',
        content: 'Esta ação não pode ser desfeita.',
        confirmText: 'Excluir',
        isDestructive: true,
      ),
    );
    if (confirmed == true && context.mounted) {
      ref.read(tasksProvider.notifier).deleteTask(task.id);
    }
  }

  void _showTaskForm(BuildContext context, SharedTask? existingTask) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: _TaskForm(task: existingTask),
      ),
    );
  }
}

class _TaskListTab extends StatefulWidget {
  final List<SharedTask> tasks;
  final ValueChanged<SharedTask> onEdit;
  final ValueChanged<SharedTask> onDelete;
  final void Function(SharedTask, TaskStatus) onStatusChange;

  const _TaskListTab({
    required this.tasks,
    required this.onEdit,
    required this.onDelete,
    required this.onStatusChange,
  });

  @override
  State<_TaskListTab> createState() => _TaskListTabState();
}

class _TaskListTabState extends State<_TaskListTab>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (widget.tasks.isEmpty) {
      return const EmptyState(
        icon: Icons.task_outlined,
        title: 'Nenhuma tarefa',
        description: 'Não há tarefas nesta coluna.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.tasks.length,
      itemBuilder: (context, index) {
        final task = widget.tasks[index];
        return _TaskCard(
          task: task,
          onEdit: () => widget.onEdit(task),
          onDelete: () => widget.onDelete(task),
          onStatusChange: (newStatus) => widget.onStatusChange(task, newStatus),
        );
      },
    );
  }
}

class _TaskCard extends StatelessWidget {
  final SharedTask task;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final ValueChanged<TaskStatus> onStatusChange;

  const _TaskCard({
    required this.task,
    required this.onEdit,
    required this.onDelete,
    required this.onStatusChange,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget? background;
    Widget? secondaryBackground;

    if (task.status == TaskStatus.todo) {
      background = _buildSwipeBackground(
        color: Colors.amber.shade600,
        icon: Icons.arrow_forward,
        label: 'Iniciar',
        alignment: Alignment.centerLeft,
      );
      secondaryBackground = _buildSwipeBackground(
        color: Colors.green.shade600,
        icon: Icons.check,
        label: 'Concluir',
        alignment: Alignment.centerRight,
      );
    } else if (task.status == TaskStatus.inProgress) {
      background = _buildSwipeBackground(
        color: Colors.grey.shade600,
        icon: Icons.arrow_back,
        label: 'A Fazer',
        alignment: Alignment.centerLeft,
      );
      secondaryBackground = _buildSwipeBackground(
        color: Colors.green.shade600,
        icon: Icons.check,
        label: 'Concluir',
        alignment: Alignment.centerRight,
      );
    } else if (task.status == TaskStatus.done) {
      background = _buildSwipeBackground(
        color: Colors.amber.shade600,
        icon: Icons.arrow_back,
        label: 'Andamento',
        alignment: Alignment.centerLeft,
      );
    }

    final initials = task.volunteer
        .split(' ')
        .map((e) => e.isNotEmpty ? e[0] : '')
        .take(2)
        .join();

    return Dismissible(
      key: ValueKey('task_${task.id}_${task.status}'),
      background: background,
      secondaryBackground: secondaryBackground,
      confirmDismiss: (direction) async {
        if (task.status == TaskStatus.todo) {
          if (direction == DismissDirection.startToEnd) {
            onStatusChange(TaskStatus.inProgress);
          } else {
            onStatusChange(TaskStatus.done);
          }
          return true;
        } else if (task.status == TaskStatus.inProgress) {
          if (direction == DismissDirection.startToEnd) {
            onStatusChange(TaskStatus.todo);
          } else {
            onStatusChange(TaskStatus.done);
          }
          return true;
        } else if (task.status == TaskStatus.done) {
          if (direction == DismissDirection.startToEnd) {
            onStatusChange(TaskStatus.inProgress);
            return true;
          }
        }
        return false;
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        elevation: 0,
        color: theme.colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onEdit,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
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
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildPriorityBadge(task.priority),
                  ],
                ),
                if (task.description.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    task.description,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      foregroundColor: theme.colorScheme.onPrimaryContainer,
                      child: Text(
                        initials,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        task.volunteer,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        if (task.plot.isNotEmpty) ...[
                          Icon(
                            Icons.map_outlined,
                            size: 14,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            task.plot,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 16),
                        ],
                        if (task.dueDate.isNotEmpty) ...[
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 14,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            task.dueDate,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.edit_outlined,
                            size: 18,
                            color: theme.colorScheme.primary,
                          ),
                          onPressed: onEdit,
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(4),
                          visualDensity: VisualDensity.compact,
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.delete_outline,
                            size: 18,
                            color: theme.colorScheme.error,
                          ),
                          onPressed: onDelete,
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(4),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwipeBackground({
    required Color color,
    required IconData icon,
    required String label,
    required Alignment alignment,
  }) {
    final isLeft = alignment == Alignment.centerLeft;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLeft) Icon(icon, color: Colors.white),
          if (isLeft) const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (!isLeft) const SizedBox(width: 8),
          if (!isLeft) Icon(icon, color: Colors.white),
        ],
      ),
    );
  }

  Widget _buildPriorityBadge(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return const StatusBadge(label: 'Alta', color: Colors.red);
      case TaskPriority.medium:
        return const StatusBadge(label: 'Média', color: Colors.orange);
      case TaskPriority.low:
        return const StatusBadge(label: 'Baixa', color: Colors.grey);
    }
  }
}

class _TaskForm extends ConsumerStatefulWidget {
  final SharedTask? task;

  const _TaskForm({this.task});

  @override
  ConsumerState<_TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends ConsumerState<_TaskForm> {
  final _formKey = GlobalKey<FormState>();

  late String _title;
  late String _volunteer;
  late String _plot;
  late String _dueDate;
  late TaskPriority _priority;
  late TaskStatus _status;
  late String _description;

  static const _volunteers = [
    'Ana Lima',
    'Carlos Santos',
    'Maria Souza',
    'Pedro Costa',
    'João Ferreira',
    'João Silva',
  ];

  @override
  void initState() {
    super.initState();
    _title = widget.task?.title ?? '';
    _volunteer = widget.task?.volunteer ?? _volunteers.first;
    _plot = widget.task?.plot ?? '';
    _dueDate = widget.task?.dueDate ?? '';
    _priority = widget.task?.priority ?? TaskPriority.medium;
    _status = widget.task?.status ?? TaskStatus.todo;
    _description = widget.task?.description ?? '';
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final newTask = SharedTask(
        id: widget.task?.id ?? DateTime.now().toIso8601String(),
        title: _title,
        volunteer: _volunteer,
        plot: _plot,
        dueDate: _dueDate,
        status: _status,
        priority: _priority,
        description: _description,
      );

      if (widget.task == null) {
        ref.read(tasksProvider.notifier).add(newTask);
      } else {
        ref.read(tasksProvider.notifier).updateTask(newTask);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.task == null ? 'Nova Tarefa' : 'Editar Tarefa',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _title,
                decoration: const InputDecoration(
                  labelText: 'Título *',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => val == null || val.trim().isEmpty
                    ? 'Campo obrigatório'
                    : null,
                onSaved: (val) => _title = val!.trim(),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _volunteer,
                      decoration: const InputDecoration(
                        labelText: 'Voluntário',
                        border: OutlineInputBorder(),
                      ),
                      items: _volunteers
                          .map(
                            (v) => DropdownMenuItem(
                              value: v,
                              child: Text(v, overflow: TextOverflow.ellipsis),
                            ),
                          )
                          .toList(),
                      onChanged: (val) => setState(() => _volunteer = val!),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: DropdownButtonFormField<TaskPriority>(
                      initialValue: _priority,
                      decoration: const InputDecoration(
                        labelText: 'Prioridade',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: TaskPriority.high,
                          child: Text('Alta'),
                        ),
                        DropdownMenuItem(
                          value: TaskPriority.medium,
                          child: Text('Média'),
                        ),
                        DropdownMenuItem(
                          value: TaskPriority.low,
                          child: Text('Baixa'),
                        ),
                      ],
                      onChanged: (val) => setState(() => _priority = val!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      initialValue: _plot,
                      decoration: const InputDecoration(
                        labelText: 'Local / Canteiro',
                        border: OutlineInputBorder(),
                      ),
                      onSaved: (val) => _plot = val?.trim() ?? '',
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      initialValue: _dueDate,
                      decoration: const InputDecoration(
                        labelText: 'Data Limite',
                        border: OutlineInputBorder(),
                        hintText: 'Ex: 10/10/2023',
                      ),
                      onSaved: (val) => _dueDate = val?.trim() ?? '',
                    ),
                  ),
                ],
              ),
              if (widget.task != null) ...[
                const SizedBox(height: 16),
                DropdownButtonFormField<TaskStatus>(
                  initialValue: _status,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: TaskStatus.todo,
                      child: Text('A Fazer'),
                    ),
                    DropdownMenuItem(
                      value: TaskStatus.inProgress,
                      child: Text('Em Andamento'),
                    ),
                    DropdownMenuItem(
                      value: TaskStatus.done,
                      child: Text('Concluída'),
                    ),
                  ],
                  onChanged: (val) => setState(() => _status = val!),
                ),
              ],
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _description,
                decoration: const InputDecoration(
                  labelText: 'Observações',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                onSaved: (val) => _description = val?.trim() ?? '',
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancelar'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FilledButton(
                      onPressed: _save,
                      child: Text(
                        widget.task == null ? 'Criar Tarefa' : 'Salvar',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
