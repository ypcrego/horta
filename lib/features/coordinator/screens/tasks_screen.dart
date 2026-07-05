import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/task.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../data/providers/tasks_provider.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/status_badge.dart';
import '../../../shared/widgets/confirm_dialog.dart';
import '../../../data/providers/users_provider.dart';
import '../../../data/providers/active_garden_provider.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

class CoordinatorTasksScreen extends ConsumerStatefulWidget {
  const CoordinatorTasksScreen({super.key});

  @override
  ConsumerState<CoordinatorTasksScreen> createState() =>
      _CoordinatorTasksScreenState();
}

class _CoordinatorTasksScreenState
    extends ConsumerState<CoordinatorTasksScreen> {
  String _searchQuery = '';
  String? _selectedVolunteerId;

  @override
  Widget build(BuildContext context) {
    final tasksAsync = ref.watch(tasksProvider);
    final usersAsync = ref.watch(usersProvider);
    final theme = Theme.of(context);
    final users = usersAsync.value ?? [];

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: CustomAppBar(
          title: const Text('Gestão de Tarefas'),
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
                          onChanged: (val) {
                            setState(() => _searchQuery = val);
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 1,
                        child: DropdownButtonFormField<String?>(
                          isExpanded: true,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 0,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          hint: const Text('Voluntário'),
                          value: _selectedVolunteerId,
                          items: [
                            const DropdownMenuItem<String?>(
                              value: null,
                              child: Text('Todos'),
                            ),
                            ...users.map(
                              (u) => DropdownMenuItem<String?>(
                                value: u.id,
                                child: Text(
                                  u.name,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                          onChanged: (val) {
                            setState(() => _selectedVolunteerId = val);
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
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showTaskForm(context, null),
          icon: const Icon(Icons.add),
          label: const Text('Nova Tarefa'),
        ),
        body: tasksAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(
            child: EmptyState(
              icon: Icons.error_outline,
              title: 'Erro ao carregar tarefas',
              description: err.toString(),
            ),
          ),
          data: (tasks) {
            final filteredTasks = tasks.where((t) {
              final matchesSearch = t.title.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              );
              final matchesVolunteer =
                  _selectedVolunteerId == null || t.volunteerId == _selectedVolunteerId;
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

            return TabBarView(
              children: [
                _TaskListTab(tasks: todoTasks),
                _TaskListTab(tasks: inProgressTasks),
                _TaskListTab(tasks: doneTasks),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TaskListTab extends StatefulWidget {
  final List<SharedTask> tasks;

  const _TaskListTab({required this.tasks});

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
        return _TaskCard(task: task);
      },
    );
  }
}

class _TaskCard extends ConsumerWidget {
  final SharedTask task;

  const _TaskCard({required this.task});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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

    final volunteerName = task.volunteerName;
    final initials = volunteerName != 'Não atribuído'
        ? volunteerName
            .split(' ')
            .map((e) => e.isNotEmpty ? e[0] : '')
            .take(2)
            .join()
        : '?';

    return Dismissible(
      key: ValueKey('task_${task.id}_${task.status}'),
      background: background,
      secondaryBackground: secondaryBackground,
      confirmDismiss: (direction) async {
        void updateStatus(TaskStatus newStatus) {
          ref
              .read(tasksProvider.notifier)
              .updateTask(task.copyWith(status: newStatus));
        }

        if (task.status == TaskStatus.todo) {
          if (direction == DismissDirection.startToEnd) {
            updateStatus(TaskStatus.inProgress);
          } else {
            updateStatus(TaskStatus.done);
          }
          return true;
        } else if (task.status == TaskStatus.inProgress) {
          if (direction == DismissDirection.startToEnd) {
            updateStatus(TaskStatus.todo);
          } else {
            updateStatus(TaskStatus.done);
          }
          return true;
        } else if (task.status == TaskStatus.done) {
          if (direction == DismissDirection.startToEnd) {
            updateStatus(TaskStatus.inProgress);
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
          onTap: () => _showTaskForm(context, task),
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
                if (task.description?.isNotEmpty ?? false) ...[
                  const SizedBox(height: 8),
                  Text(
                    task.description ?? '',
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
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        volunteerName,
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
                    Expanded(
                      child: Row(
                        children: [
                          if (task.plotId?.isNotEmpty ?? false) ...[
                            Icon(
                              Icons.map_outlined,
                              size: 14,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                task.plots?.number != null
                                    ? 'Canteiro ${task.plots!.number}'
                                    : (task.plotId != null &&
                                            task.plotId!.length == 36
                                        ? 'Local não definido'
                                        : task.plotId ?? ''),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 16),
                          ],
                          if (task.dueDate?.isNotEmpty ?? false) ...[
                            Icon(
                              Icons.calendar_today_outlined,
                              size: 14,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              task.dueDate ?? '',
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.edit_outlined,
                            size: 18,
                            color: theme.colorScheme.primary,
                          ),
                          onPressed: () => _showTaskForm(context, task),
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
                          onPressed: () => _confirmDelete(context, ref, task),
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

void _confirmDelete(
  BuildContext context,
  WidgetRef ref,
  SharedTask task,
) async {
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

class _TaskForm extends ConsumerStatefulWidget {
  final SharedTask? task;

  const _TaskForm({this.task});

  @override
  ConsumerState<_TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends ConsumerState<_TaskForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  late String _title;
  String? _volunteerId;
  late String _plot;
  late String _dueDate;
  late TaskPriority _priority;
  late TaskStatus _status;
  late String _description;

  @override
  void initState() {
    super.initState();
    _title = widget.task?.title ?? '';
    _volunteerId = widget.task?.volunteerId;
    _plot = widget.task?.plotId ?? '';
    _dueDate = widget.task?.dueDate ?? '';
    _priority = widget.task?.priority ?? TaskPriority.medium;
    _status = widget.task?.status ?? TaskStatus.todo;
    _description = widget.task?.description ?? '';
  }

  Future<void> _save() async {
    print('1. _save() called');
    if (_formKey.currentState!.validate()) {
      print('2. Form is valid');
      _formKey.currentState!.save();
      print('3. Form saved. Title: $_title, Volunteer: $_volunteerId, Plot: $_plot, Due: $_dueDate');
      
      final gardenId = ref.read(activeGardenProvider);
      print('4. Active Garden ID: $gardenId');
      if (gardenId == null) {
        print('ERROR: gardenId is null. Aborting save.');
        return;
      }
      
      setState(() => _isLoading = true);
      print('5. Set isLoading to true');

      try {
        final newTask = SharedTask(
          id: widget.task?.id ?? const Uuid().v4(),
          gardenId: widget.task?.gardenId ?? gardenId,
          title: _title,
          volunteerId: _volunteerId,
          plotId: _plot.isEmpty ? null : _plot,
          dueDate: _dueDate.isEmpty ? null : _dueDate,
          status: _status,
          priority: _priority,
          description: _description.isEmpty ? null : _description,
        );
        print('6. Created SharedTask object: ${newTask.toJson()}');

        if (widget.task == null) {
          print('7. Calling tasksProvider.add()...');
          await ref.read(tasksProvider.notifier).add(newTask);
          print('8. tasksProvider.add() finished successfully.');
        } else {
          print('7. Calling tasksProvider.updateTask()...');
          await ref.read(tasksProvider.notifier).updateTask(newTask);
          print('8. tasksProvider.updateTask() finished successfully.');
        }

        if (mounted) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                widget.task == null ? 'Tarefa criada com sucesso!' : 'Tarefa atualizada!'
              )
            )
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erro ao salvar tarefa: $e'))
          );
        }
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final users = ref.watch(usersProvider).value ?? [];

    // Ensure _volunteerId exists in the list to prevent dropdown error
    if (_volunteerId != null && !users.any((u) => u.id == _volunteerId)) {
      _volunteerId = null;
    }
    // Set default to first user if none is selected and list is not empty
    if (_volunteerId == null && users.isNotEmpty) {
      _volunteerId = users.first.id;
    }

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
                    child: DropdownButtonFormField<String?>(
                      isExpanded: true,
                      initialValue: _volunteerId,
                      decoration: const InputDecoration(
                        labelText: 'Voluntário',
                        border: OutlineInputBorder(),
                      ),
                      items: users
                          .map(
                            (u) => DropdownMenuItem<String?>(
                              value: u.id,
                              child: Text(
                                u.name,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _volunteerId = val);
                        }
                      },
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
                      readOnly: true,
                      key: ValueKey(_dueDate),
                      initialValue: _dueDate.isNotEmpty 
                          ? DateFormat('dd/MM/yyyy').format(DateTime.parse(_dueDate))
                          : '',
                      decoration: const InputDecoration(
                        labelText: 'Data Limite',
                        border: OutlineInputBorder(),
                        hintText: 'Selecione uma data',
                        suffixIcon: Icon(Icons.calendar_today, size: 20),
                      ),
                      onTap: () async {
                        final initial = _dueDate.isNotEmpty 
                            ? (DateTime.tryParse(_dueDate) ?? DateTime.now()) 
                            : DateTime.now();
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: initial,
                          firstDate: DateTime.now().subtract(const Duration(days: 365)),
                          lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
                        );
                        if (picked != null) {
                          setState(() {
                            // Supabase requires YYYY-MM-DD for TIMESTAMPTZ/DATE
                            _dueDate = DateFormat('yyyy-MM-dd').format(picked);
                          });
                        }
                      },
                      onSaved: (val) {
                         // State is already updated in onTap, no need to save from value
                      },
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
                      onPressed: _isLoading ? null : _save,
                      child: _isLoading 
                        ? const SizedBox(
                            width: 20, 
                            height: 20, 
                            child: CircularProgressIndicator(strokeWidth: 2)
                          )
                        : Text(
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
