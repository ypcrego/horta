import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/plot_cycle.dart';
import '../../../data/providers/botanical_provider.dart';
import '../../../data/providers/active_garden_provider.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/confirm_dialog.dart';
import '../../../data/seed/volunteer_names.dart';
import '../../../shared/extensions/string_extensions.dart';
import 'package:jiffy/jiffy.dart';

class CoordinatorBotanicalScreen extends ConsumerStatefulWidget {
  const CoordinatorBotanicalScreen({super.key});

  @override
  ConsumerState<CoordinatorBotanicalScreen> createState() =>
      _CoordinatorBotanicalScreenState();
}

class _CoordinatorBotanicalScreenState
    extends ConsumerState<CoordinatorBotanicalScreen> {
  PlotStage? _filterStage;
  PlotCycle? _selectedCycle;

  static const _volunteers = [...SeedVolunteers.names, '—'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cycles = ref.watch(botanicalProvider).value ?? <PlotCycle>[];

    final filtered = _filterStage == null
        ? cycles
        : cycles.where((c) => c.stage == _filterStage).toList();

    // Ensure selected is synced
    final resolvedSelected = _selectedCycle != null
        ? cycles.where((c) => c.id == _selectedCycle!.id).firstOrNull
        : null;

    if (resolvedSelected == null && cycles.isNotEmpty) {
      _selectedCycle = cycles.first;
    }

    return Scaffold(
      appBar: const CustomAppBar(titleText: 'Ciclo Botânico'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Add Button and Filters
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton.icon(
                      onPressed: () => _openForm(),
                      icon: const Icon(Icons.add, size: 16),
                      label: const Text('Novo Canteiro'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final stage in PlotStage.values) ...[
                          _buildFilterPill(
                            stage,
                            cycles.where((c) => c.stage == stage).length,
                            theme,
                          ),
                          const SizedBox(width: 8),
                        ],
                        if (_filterStage != null)
                          TextButton(
                            onPressed: () =>
                                setState(() => _filterStage = null),
                            child: const Text('Limpar'),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 800;

                  if (isWide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildMiniMap(cycles, resolvedSelected, theme),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _buildDetailCard(resolvedSelected, theme),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: _buildList(filtered, resolvedSelected, theme),
                        ),
                      ],
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildMiniMap(cycles, resolvedSelected, theme),
                      const SizedBox(height: 24),
                      _buildDetailCard(resolvedSelected, theme),
                      const SizedBox(height: 24),
                      _buildList(filtered, resolvedSelected, theme),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterPill(PlotStage stage, int count, ThemeData theme) {
    final isSelected = _filterStage == stage;
    final config = _getStageConfig(stage, theme);

    return InkWell(
      onTap: () => setState(() {
        _filterStage = isSelected ? null : stage;
      }),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? config.bgColor
              : config.bgColor.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(20),
          border: isSelected
              ? Border.all(color: config.primaryColor, width: 2)
              : Border.all(color: Colors.transparent, width: 2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(config.icon, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(width: 6),
            Text(
              config.label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: config.textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              '$count',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: config.textColor.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniMap(
    List<PlotCycle> cycles,
    PlotCycle? selected,
    ThemeData theme,
  ) {
    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mapa dos Canteiros',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: cycles.length,
              itemBuilder: (context, index) {
                final c = cycles[index];
                final config = _getStageConfig(c.stage, theme);
                final isSelected = selected?.id == c.id;
                return InkWell(
                  onTap: () => setState(() => _selectedCycle = c),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    decoration: BoxDecoration(
                      color: config.bgColor,
                      borderRadius: BorderRadius.circular(12),
                      border: isSelected
                          ? Border.all(
                              color: theme.colorScheme.primary,
                              width: 2,
                            )
                          : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          config.icon,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          c.plot.replaceAll('Canteiro ', 'C'),
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: config.textColor,
                              ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: PlotStage.values.map((s) {
                final config = _getStageConfig(s, theme);
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: config.bgColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${config.icon} ${config.label}',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(PlotCycle? cycle, ThemeData theme) {
    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Detalhes do Canteiro',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (cycle == null)
              const Text(
                'Selecione um canteiro no mapa ou na lista.',
                style: TextStyle(color: Colors.grey),
              )
            else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: _getStageConfig(cycle.stage, theme).bgColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _getStageConfig(cycle.stage, theme).icon,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cycle.plot,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          cycle.plant,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20),
                        onPressed: () => _openForm(cycle),
                        tooltip: 'Editar',
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          size: 20,
                          color: Colors.red,
                        ),
                        onPressed: () => _confirmDelete(cycle.id),
                        tooltip: 'Remover',
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Pipeline
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: PlotStage.values.map((s) {
                    final config = _getStageConfig(s, theme);
                    final isActive = s == cycle.stage;
                    return Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isActive
                                ? config.bgColor
                                : theme.colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(4),
                            border: isActive
                                ? Border.all(color: config.primaryColor)
                                : null,
                          ),
                          child: Text(
                            '${config.icon} ${config.label}',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: isActive
                                      ? config.textColor
                                      : theme.colorScheme.onSurfaceVariant,
                                  fontWeight: isActive
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                          ),
                        ),
                        if (s != PlotStage.pousio)
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.0),
                            child: Icon(
                              Icons.chevron_right,
                              size: 14,
                              color: Colors.grey,
                            ),
                          ),
                      ],
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),

              // Progress
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Progresso do ciclo',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey),
                  ),
                  Text(
                    '${cycle.progress}%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              LinearProgressIndicator(
                value: cycle.progress / 100,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                color: theme.colorScheme.primary,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
              ),
              const SizedBox(height: 24),

              // Details
              _buildDetailRow('Plantado em', cycle.plantedDate?.toShortDate() ?? '—'),
              _buildDetailRow('Colheita prevista', cycle.estimatedHarvest?.toShortDate() ?? '—'),
              _buildDetailRow('Responsável', cycle.volunteerId ?? 'N/A'),

              if (cycle.notes?.isNotEmpty ?? false) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(
                      alpha: 0.5,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    cycle.notes!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Colors.grey),
          ),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildList(
    List<PlotCycle> cycles,
    PlotCycle? selected,
    ThemeData theme,
  ) {
    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ciclos (${cycles.length})',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            if (cycles.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: Text(
                    'Nenhum canteiro nesta fase.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: cycles.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final c = cycles[index];
                  final isSelected = selected?.id == c.id;
                  final config = _getStageConfig(c.stage, theme);

                  return InkWell(
                    onTap: () => setState(() => _selectedCycle = c),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? theme.colorScheme.surfaceContainerHighest
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: isSelected
                            ? Border.all(color: theme.colorScheme.primary)
                            : Border.all(color: Colors.transparent),
                      ),
                      child: Row(
                        children: [
                          Text(
                            config.icon,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  c.plant,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  c.plot,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(color: Colors.grey),
                                ),
                                const SizedBox(height: 6),
                                LinearProgressIndicator(
                                  value: c.progress / 100,
                                  backgroundColor:
                                      theme.colorScheme.surfaceContainerLowest,
                                  color: theme.colorScheme.primary,
                                  minHeight: 4,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: config.bgColor,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${c.progress}%',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color: config.textColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, size: 16),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 32,
                              minHeight: 32,
                            ),
                            onPressed: () => _openForm(c),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              size: 16,
                              color: Colors.red,
                            ),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 32,
                              minHeight: 32,
                            ),
                            onPressed: () => _confirmDelete(c.id),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  void _openForm([PlotCycle? cycle]) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) =>
          _PlotFormModal(initialCycle: cycle, volunteers: _volunteers),
    );
  }

  void _confirmDelete(String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const ConfirmDialog(
        title: 'Remover canteiro?',
        content:
            'O ciclo botânico deste canteiro será excluído permanentemente.',
        confirmText: 'Remover',
        isDestructive: true,
        icon: Icons.delete_outline,
      ),
    );

    if (confirmed == true) {
      ref.read(botanicalProvider.notifier).deleteCycle(id);
      if (_selectedCycle?.id == id) {
        setState(() => _selectedCycle = null);
      }
    }
  }
}

class _StageConfig {
  final String label;
  final String icon;
  final Color bgColor;
  final Color textColor;
  final Color primaryColor;

  _StageConfig(
    this.label,
    this.icon,
    this.bgColor,
    this.textColor,
    this.primaryColor,
  );
}

_StageConfig _getStageConfig(PlotStage stage, ThemeData theme) {
  final isDark = theme.brightness == Brightness.dark;
  switch (stage) {
    case PlotStage.preparo:
      return _StageConfig(
        'Preparo',
        '🪱',
        isDark ? Colors.brown.shade800 : Colors.brown.shade100,
        isDark ? Colors.brown.shade200 : Colors.brown.shade800,
        Colors.brown,
      );
    case PlotStage.plantio:
      return _StageConfig(
        'Plantio',
        '🌱',
        isDark ? Colors.amber.shade900 : Colors.amber.shade200,
        isDark ? Colors.amber.shade100 : Colors.amber.shade900,
        Colors.amber,
      );
    case PlotStage.crescimento:
      return _StageConfig(
        'Crescimento',
        '🌿',
        isDark ? Colors.green.shade800 : Colors.green.shade200,
        isDark ? Colors.green.shade100 : Colors.green.shade900,
        Colors.green,
      );
    case PlotStage.colheita:
      return _StageConfig(
        'Colheita',
        '🌾',
        isDark ? Colors.teal.shade800 : Colors.teal.shade200,
        isDark ? Colors.teal.shade100 : Colors.teal.shade900,
        Colors.teal,
      );
    case PlotStage.pousio:
      return _StageConfig(
        'Pousio',
        '💤',
        isDark ? Colors.grey.shade800 : Colors.grey.shade300,
        isDark ? Colors.grey.shade200 : Colors.grey.shade800,
        Colors.grey,
      );
  }
}

class _PlotFormModal extends ConsumerStatefulWidget {
  final PlotCycle? initialCycle;
  final List<String> volunteers;

  const _PlotFormModal({this.initialCycle, required this.volunteers});

  @override
  ConsumerState<_PlotFormModal> createState() => _PlotFormModalState();
}

class _PlotFormModalState extends ConsumerState<_PlotFormModal> {
  late TextEditingController _plotCtrl;
  late TextEditingController _plantCtrl;
  late TextEditingController _plantedDateCtrl;
  late TextEditingController _harvestCtrl;
  late TextEditingController _notesCtrl;
  late PlotStage _stage;
  late String _volunteer;
  late double _progress;

  @override
  void initState() {
    super.initState();
    final c = widget.initialCycle;
    _plotCtrl = TextEditingController(text: c?.plot ?? '');
    _plantCtrl = TextEditingController(text: c?.plant ?? '');
    _plantedDateCtrl = TextEditingController(text: c?.plantedDate?.toShortDate() ?? '');
    _harvestCtrl = TextEditingController(text: c?.estimatedHarvest?.toShortDate() ?? '');
    _notesCtrl = TextEditingController(text: c?.notes ?? '');
    _stage = c?.stage ?? PlotStage.preparo;
    _volunteer = c?.volunteer ?? widget.volunteers.first;
    _progress = (c?.progress ?? 0).toDouble();
  }

  @override
  void dispose() {
    _plotCtrl.dispose();
    _plantCtrl.dispose();
    _plantedDateCtrl.dispose();
    _harvestCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_plotCtrl.text.trim().isEmpty || _plantCtrl.text.trim().isEmpty) return;

    // Read the real garden UUID from state. Guard if somehow null.
    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    final cycle =
        widget.initialCycle?.copyWith(
          plotId: _plotCtrl.text.trim(),
          catalogId: _plantCtrl.text.trim(),
          stage: _stage,
          plantedDate: _plantedDateCtrl.text.trim().isNotEmpty ? Jiffy.parse(_plantedDateCtrl.text.trim(), pattern: 'dd/MM/yyyy').dateTime : null,
          estimatedHarvest: _harvestCtrl.text.trim().isNotEmpty ? Jiffy.parse(_harvestCtrl.text.trim(), pattern: 'dd/MM/yyyy').dateTime : null,
          progress: _progress.toInt(),
          volunteerId: _volunteer,
          notes: _notesCtrl.text.trim(),
        ) ??
        PlotCycle(
          // Generate UUID on the client side
          id: const Uuid().v4(),
          gardenId: gardenId,
          plotId: _plotCtrl.text.trim(),
          catalogId: _plantCtrl.text.trim(),
          stage: _stage,
          plantedDate: _plantedDateCtrl.text.trim().isNotEmpty ? Jiffy.parse(_plantedDateCtrl.text.trim(), pattern: 'dd/MM/yyyy').dateTime : null,
          estimatedHarvest: _harvestCtrl.text.trim().isNotEmpty ? Jiffy.parse(_harvestCtrl.text.trim(), pattern: 'dd/MM/yyyy').dateTime : null,
          progress: _progress.toInt(),
          volunteerId: _volunteer,
          notes: _notesCtrl.text.trim(),
        );

    if (widget.initialCycle == null) {
      ref.read(botanicalProvider.notifier).addCycle(cycle);
    } else {
      ref.read(botanicalProvider.notifier).updateCycle(cycle);
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.initialCycle != null
                        ? 'Editar Canteiro'
                        : 'Novo Canteiro / Ciclo',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _plotCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Canteiro *',
                        hintText: 'Ex: Canteiro 9',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: _plantCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Planta / Cultura *',
                        hintText: 'Ex: Alface',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<PlotStage>(
                      isExpanded: true,
                      initialValue: _stage,
                      decoration: const InputDecoration(
                        labelText: 'Estágio atual',
                        border: OutlineInputBorder(),
                      ),
                      items: PlotStage.values.map((s) {
                        final config = _getStageConfig(s, theme);
                        return DropdownMenuItem(
                          value: s,
                          child: Text('${config.icon} ${config.label}'),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _stage = val);
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      isExpanded: true,
                      initialValue: _volunteer,
                      decoration: const InputDecoration(
                        labelText: 'Responsável',
                        border: OutlineInputBorder(),
                      ),
                      items: widget.volunteers
                          .map(
                            (v) => DropdownMenuItem(value: v, child: Text(v)),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => _volunteer = val);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _plantedDateCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Data de plantio',
                        hintText: 'DD/MM/AAAA',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: _harvestCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Colheita prevista',
                        hintText: 'DD/MM/AAAA',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              Text(
                'Progresso do ciclo: ${_progress.toInt()}%',
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              Slider(
                value: _progress,
                min: 0,
                max: 100,
                divisions: 100,
                label: '${_progress.toInt()}%',
                onChanged: (val) => setState(() => _progress = val),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: _notesCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Observações',
                  hintText: 'Estado do solo, pragas, cuidados especiais...',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text('Cancelar'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FilledButton(
                      onPressed: _submit,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text(
                        widget.initialCycle != null
                            ? 'Salvar alterações'
                            : 'Criar canteiro',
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
