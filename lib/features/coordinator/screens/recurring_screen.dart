import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../data/models/recurring_activity.dart';
import '../../../data/providers/recurring_provider.dart';

class CoordinatorRecurringScreen extends ConsumerStatefulWidget {
  const CoordinatorRecurringScreen({super.key});

  @override
  ConsumerState<CoordinatorRecurringScreen> createState() =>
      _CoordinatorRecurringScreenState();
}

class _CoordinatorRecurringScreenState
    extends ConsumerState<CoordinatorRecurringScreen> {
  ActivityCategory? _filterCategory;
  bool _isEditing = false;

  final _formKey = GlobalKey<FormState>();
  String _title = '';
  ActivityCategory _category = ActivityCategory.irrigacao;
  Frequency _frequency = Frequency.semanal;
  List<Weekday> _weekdays = [];
  TimeOfDay _time = const TimeOfDay(hour: 8, minute: 0);
  String _duration = '1h';
  String _volunteer = '';
  String _location = '';
  String _notes = '';
  bool _active = true;

  void _resetForm() {
    _title = '';
    _category = ActivityCategory.irrigacao;
    _frequency = Frequency.semanal;
    _weekdays = [];
    _time = const TimeOfDay(hour: 8, minute: 0);
    _duration = '1h';
    _volunteer = '';
    _location = '';
    _notes = '';
    _active = true;
  }

  void _loadForm(RecurringActivity activity) {
    _title = activity.title;
    _category = activity.category;
    _frequency = activity.frequency;
    _weekdays = List.from(activity.weekdays);
    final timeParts = activity.time.split(':');
    if (timeParts.length == 2) {
      _time = TimeOfDay(
        hour: int.tryParse(timeParts[0]) ?? 8,
        minute: int.tryParse(timeParts[1]) ?? 0,
      );
    }
    _duration = activity.duration;
    _volunteer = activity.volunteer;
    _location = activity.location;
    _notes = activity.notes;
    _active = activity.active;
  }

  String _formatTime(TimeOfDay time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }

  String _getCategoryLabel(ActivityCategory category) {
    switch (category) {
      case ActivityCategory.irrigacao:
        return 'Irrigação';
      case ActivityCategory.limpeza:
        return 'Limpeza';
      case ActivityCategory.adubacao:
        return 'Adubação';
      case ActivityCategory.monitoramento:
        return 'Monitoramento';
      case ActivityCategory.manutencao:
        return 'Manutenção';
      case ActivityCategory.colheita:
        return 'Colheita';
    }
  }

  IconData _getCategoryIcon(ActivityCategory category) {
    switch (category) {
      case ActivityCategory.irrigacao:
        return LucideIcons.droplets;
      case ActivityCategory.limpeza:
        return LucideIcons.brush;
      case ActivityCategory.adubacao:
        return LucideIcons.leaf;
      case ActivityCategory.monitoramento:
        return LucideIcons.search;
      case ActivityCategory.manutencao:
        return LucideIcons.wrench;
      case ActivityCategory.colheita:
        return LucideIcons.wheat;
    }
  }

  Color _getCategoryColor(ActivityCategory category) {
    switch (category) {
      case ActivityCategory.irrigacao:
        return Colors.blue;
      case ActivityCategory.limpeza:
        return Colors.blueGrey;
      case ActivityCategory.adubacao:
        return Colors.green;
      case ActivityCategory.monitoramento:
        return Colors.purple;
      case ActivityCategory.manutencao:
        return Colors.orange;
      case ActivityCategory.colheita:
        return Colors.teal;
    }
  }

  String _getFrequencyLabel(Frequency frequency) {
    switch (frequency) {
      case Frequency.diaria:
        return 'Diária';
      case Frequency.semanal:
        return 'Semanal';
      case Frequency.quinzenal:
        return 'Quinzenal';
      case Frequency.mensal:
        return 'Mensal';
    }
  }

  String _getWeekdayLabel(Weekday weekday) {
    switch (weekday) {
      case Weekday.dom:
        return 'Dom';
      case Weekday.seg:
        return 'Seg';
      case Weekday.ter:
        return 'Ter';
      case Weekday.qua:
        return 'Qua';
      case Weekday.qui:
        return 'Qui';
      case Weekday.sex:
        return 'Sex';
      case Weekday.sab:
        return 'Sáb';
    }
  }

  void _showActivityForm({RecurringActivity? activity}) {
    if (activity != null) {
      _loadForm(activity);
      _isEditing = true;
    } else {
      _resetForm();
      _isEditing = false;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateModal) {
            return DraggableScrollableSheet(
              initialChildSize: 0.9,
              minChildSize: 0.5,
              maxChildSize: 1.0,
              expand: false,
              builder: (context, scrollController) {
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.all(24),
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _isEditing
                                  ? 'Editar Atividade'
                                  : 'Nova Atividade',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            IconButton(
                              icon: const Icon(LucideIcons.x),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          initialValue: _title,
                          decoration: const InputDecoration(
                            labelText: 'Nome da atividade *',
                            border: OutlineInputBorder(),
                          ),
                          validator: (value) => value == null || value.isEmpty
                              ? 'Campo obrigatório'
                              : null,
                          onSaved: (value) => _title = value ?? '',
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<ActivityCategory>(
                          initialValue: _category,
                          decoration: const InputDecoration(
                            labelText: 'Categoria',
                            border: OutlineInputBorder(),
                          ),
                          items: ActivityCategory.values.map((c) {
                            return DropdownMenuItem(
                              value: c,
                              child: Row(
                                children: [
                                  Icon(
                                    _getCategoryIcon(c),
                                    size: 18,
                                    color: _getCategoryColor(c),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(_getCategoryLabel(c)),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setStateModal(() => _category = value);
                            }
                          },
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<Frequency>(
                          initialValue: _frequency,
                          decoration: const InputDecoration(
                            labelText: 'Frequência',
                            border: OutlineInputBorder(),
                          ),
                          items: Frequency.values.map((f) {
                            return DropdownMenuItem(
                              value: f,
                              child: Text(_getFrequencyLabel(f)),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setStateModal(() => _frequency = value);
                            }
                          },
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: InkWell(
                                onTap: () async {
                                  final selectedTime = await showTimePicker(
                                    context: context,
                                    initialTime: _time,
                                  );
                                  if (selectedTime != null) {
                                    setStateModal(() => _time = selectedTime);
                                  }
                                },
                                child: InputDecorator(
                                  decoration: const InputDecoration(
                                    labelText: 'Horário',
                                    border: OutlineInputBorder(),
                                  ),
                                  child: Text(_formatTime(_time)),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: TextFormField(
                                initialValue: _duration,
                                decoration: const InputDecoration(
                                  labelText: 'Duração',
                                  border: OutlineInputBorder(),
                                ),
                                onSaved: (value) => _duration = value ?? '',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          initialValue: _volunteer,
                          decoration: const InputDecoration(
                            labelText: 'Responsável',
                            border: OutlineInputBorder(),
                          ),
                          onSaved: (value) => _volunteer = value ?? '',
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          initialValue: _location,
                          decoration: const InputDecoration(
                            labelText: 'Local',
                            border: OutlineInputBorder(),
                          ),
                          onSaved: (value) => _location = value ?? '',
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Dias da semana',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: Weekday.values.map((d) {
                            final isSelected = _weekdays.contains(d);
                            return FilterChip(
                              label: Text(_getWeekdayLabel(d)),
                              selected: isSelected,
                              onSelected: (selected) {
                                setStateModal(() {
                                  if (selected) {
                                    _weekdays.add(d);
                                  } else {
                                    _weekdays.remove(d);
                                  }
                                });
                              },
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          initialValue: _notes,
                          decoration: const InputDecoration(
                            labelText: 'Observações',
                            border: OutlineInputBorder(),
                          ),
                          maxLines: 3,
                          onSaved: (value) => _notes = value ?? '',
                        ),
                        const SizedBox(height: 16),
                        SwitchListTile(
                          title: const Text('Atividade Ativa'),
                          value: _active,
                          onChanged: (value) {
                            setStateModal(() {
                              _active = value;
                            });
                          },
                        ),
                        const SizedBox(height: 24),
                        FilledButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              _formKey.currentState!.save();

                              final newActivity = RecurringActivity(
                                id: _isEditing
                                    ? activity!.id
                                    : DateTime.now().millisecondsSinceEpoch
                                          .toString(),
                                title: _title,
                                category: _category,
                                frequency: _frequency,
                                weekdays: _weekdays,
                                time: _formatTime(_time),
                                duration: _duration,
                                volunteer: _volunteer,
                                location: _location,
                                active: _active,
                                nextOccurrence: _isEditing
                                    ? activity!.nextOccurrence
                                    : 'Calculando...',
                                lastDone: _isEditing ? activity!.lastDone : '—',
                                notes: _notes,
                              );

                              if (_isEditing) {
                                ref
                                    .read(recurringProvider.notifier)
                                    .updateActivity(newActivity);
                              } else {
                                ref
                                    .read(recurringProvider.notifier)
                                    .addActivity(newActivity);
                              }

                              Navigator.pop(context);
                            }
                          },
                          child: Text(
                            _isEditing
                                ? 'Salvar Alterações'
                                : 'Criar Atividade',
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  void _showDetails(RecurringActivity activity) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          minChildSize: 0.4,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) {
            return ListView(
              controller: scrollController,
              padding: const EdgeInsets.all(24),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Detalhes',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(LucideIcons.pencil),
                          onPressed: () {
                            Navigator.pop(context);
                            _showActivityForm(activity: activity);
                          },
                        ),
                        PopupMenuButton<String>(
                          icon: const Icon(LucideIcons.moreVertical),
                          onSelected: (value) {
                            if (value == 'delete') {
                              Navigator.pop(context);
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text('Excluir atividade?'),
                                  content: const Text(
                                    'Ela não aparecerá mais no calendário. Esta ação não pode ser desfeita.',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Cancelar'),
                                    ),
                                    FilledButton(
                                      style: FilledButton.styleFrom(
                                        backgroundColor: Theme.of(
                                          context,
                                        ).colorScheme.error,
                                      ),
                                      onPressed: () {
                                        ref
                                            .read(recurringProvider.notifier)
                                            .deleteActivity(activity.id);
                                        Navigator.pop(context);
                                      },
                                      child: const Text('Excluir'),
                                    ),
                                  ],
                                ),
                              );
                            }
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: 'delete',
                              child: Row(
                                children: [
                                  Icon(
                                    LucideIcons.trash2,
                                    color: Theme.of(context).colorScheme.error,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Excluir',
                                    style: TextStyle(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.error,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(LucideIcons.x),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: _getCategoryColor(
                        activity.category,
                      ).withValues(alpha: 0.2),
                      radius: 24,
                      child: Icon(
                        _getCategoryIcon(activity.category),
                        color: _getCategoryColor(activity.category),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activity.title,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _getFrequencyLabel(activity.frequency),
                              style: TextStyle(
                                fontSize: 12,
                                color: Theme.of(
                                  context,
                                ).colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _DetailRow(
                  label: 'Horário',
                  value: '${activity.time} (${activity.duration})',
                ),
                const SizedBox(height: 8),
                _DetailRow(
                  label: 'Responsável',
                  value: activity.volunteer.isEmpty ? '—' : activity.volunteer,
                ),
                const SizedBox(height: 8),
                _DetailRow(
                  label: 'Local',
                  value: activity.location.isEmpty ? '—' : activity.location,
                ),
                const SizedBox(height: 8),
                _DetailRow(
                  label: 'Status',
                  value: activity.active ? 'Ativa' : 'Pausada',
                ),
                const SizedBox(height: 8),
                _DetailRow(
                  label: 'Próxima vez',
                  value: activity.nextOccurrence,
                ),
                const SizedBox(height: 8),
                _DetailRow(label: 'Última vez', value: activity.lastDone),
                const SizedBox(height: 16),
                Text(
                  'Dias da semana',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: Weekday.values.map((d) {
                    final isSelected = activity.weekdays.contains(d);
                    return Container(
                      width: 36,
                      height: 36,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _getWeekdayLabel(d),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: isSelected
                              ? Theme.of(context).colorScheme.onPrimary
                              : Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                if (activity.notes.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      activity.notes,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                FilledButton.tonal(
                  onPressed: () {
                    ref
                        .read(recurringProvider.notifier)
                        .toggleActive(activity.id);
                    Navigator.pop(context);
                  },
                  child: Text(
                    activity.active ? 'Pausar Atividade' : 'Reativar Atividade',
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final activities = ref.watch(recurringProvider);

    final filteredActivities = _filterCategory == null
        ? activities
        : activities.where((a) => a.category == _filterCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recorrentes'),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.plus),
            onPressed: () => _showActivityForm(),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Summary Grid
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;

                final activeCount = activities.where((a) => a.active).length;
                final pausedCount = activities.where((a) => !a.active).length;
                final diariaCount = activities
                    .where((a) => a.active && a.frequency == Frequency.diaria)
                    .length;
                final amanhaCount = activities
                    .where(
                      (a) => a.active && a.nextOccurrence.contains('Amanhã'),
                    )
                    .length;

                return GridView.count(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 1.8,
                  children: [
                    _SummaryCard(
                      value: activeCount.toString(),
                      label: 'Atividades ativas',
                      valueColor: Colors.green,
                    ),
                    _SummaryCard(
                      value: pausedCount.toString(),
                      label: 'Pausadas',
                      valueColor: Colors.grey,
                    ),
                    _SummaryCard(
                      value: diariaCount.toString(),
                      label: 'Ocorrem todo dia',
                    ),
                    _SummaryCard(
                      value: amanhaCount.toString(),
                      label: 'Amanhã',
                    ),
                  ],
                );
              },
            ),
          ),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Todas'),
                  selected: _filterCategory == null,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() => _filterCategory = null);
                    }
                  },
                ),
                const SizedBox(width: 8),
                ...ActivityCategory.values.map((category) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: FilterChip(
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _getCategoryIcon(category),
                            size: 16,
                            color: _filterCategory == category
                                ? null
                                : _getCategoryColor(category),
                          ),
                          const SizedBox(width: 4),
                          Text(_getCategoryLabel(category)),
                        ],
                      ),
                      selected: _filterCategory == category,
                      onSelected: (selected) {
                        setState(() {
                          _filterCategory = selected ? category : null;
                        });
                      },
                    ),
                  );
                }),
              ],
            ),
          ),

          // List
          Expanded(
            child: filteredActivities.isEmpty
                ? const Center(child: Text('Nenhuma atividade encontrada.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredActivities.length,
                    itemBuilder: (context, index) {
                      final activity = filteredActivities[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        clipBehavior: Clip.antiAlias,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          side: BorderSide(
                            color: Theme.of(context).colorScheme.outlineVariant,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Opacity(
                          opacity: activity.active ? 1.0 : 0.6,
                          child: InkWell(
                            onTap: () => _showDetails(activity),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    backgroundColor: _getCategoryColor(
                                      activity.category,
                                    ).withValues(alpha: 0.2),
                                    child: Icon(
                                      _getCategoryIcon(activity.category),
                                      color: _getCategoryColor(
                                        activity.category,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                activity.title,
                                                style: Theme.of(
                                                  context,
                                                ).textTheme.titleMedium,
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Icon(
                                              activity.active
                                                  ? LucideIcons.toggleRight
                                                  : LucideIcons.toggleLeft,
                                              color: activity.active
                                                  ? Theme.of(
                                                      context,
                                                    ).colorScheme.primary
                                                  : Theme.of(context)
                                                        .colorScheme
                                                        .onSurfaceVariant,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 4,
                                          children: [
                                            Text(
                                              _getFrequencyLabel(
                                                activity.frequency,
                                              ),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color: Theme.of(
                                                      context,
                                                    ).colorScheme.primary,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            ),
                                            Text(
                                              _getCategoryLabel(
                                                activity.category,
                                              ),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    color: _getCategoryColor(
                                                      activity.category,
                                                    ),
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Wrap(
                                          spacing: 16,
                                          runSpacing: 4,
                                          children: [
                                            _IconText(
                                              icon: LucideIcons.clock,
                                              text:
                                                  '${activity.time} · ${activity.duration}',
                                            ),
                                            if (activity.volunteer.isNotEmpty)
                                              _IconText(
                                                icon: LucideIcons.user,
                                                text: activity.volunteer,
                                              ),
                                            if (activity.location.isNotEmpty)
                                              _IconText(
                                                icon: LucideIcons.mapPin,
                                                text: activity.location,
                                              ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showActivityForm(),
        icon: const Icon(LucideIcons.plus),
        label: const Text('Nova Atividade'),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class _IconText extends StatelessWidget {
  final IconData icon;
  final String text;

  const _IconText({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 14,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 4),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String value;
  final String label;
  final Color? valueColor;

  const _SummaryCard({
    required this.value,
    required this.label,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: valueColor ?? Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
