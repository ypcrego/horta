import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:file_picker/file_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../data/models/plot_cycle.dart';
import '../../../data/models/plot.dart';
import '../../../data/providers/botanical_provider.dart';
import '../../../data/providers/active_garden_provider.dart';
import '../../../shared/widgets/custom_app_bar.dart';
import '../../../shared/widgets/confirm_dialog.dart';
import '../../../data/providers/plots_provider.dart';
import '../../../data/providers/botanical_catalog_provider.dart';
import '../../../data/providers/volunteers_provider.dart';
import '../../../data/providers/plot_history_provider.dart';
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
  final Map<String, Offset> _localPlotPositions = {};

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
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => _openNewPlotForm(),
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('Novo Canteiro'),
                        ),
                        const SizedBox(width: 12),
                        FilledButton.icon(
                          onPressed: () => _openForm(),
                          icon: const Icon(Icons.add, size: 16),
                          label: const Text('Novo Ciclo'),
                        ),
                      ],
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
            SizedBox(
              height: 400,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  color: theme.colorScheme.surface,
                  child: InteractiveViewer(
                    boundaryMargin: const EdgeInsets.all(800),
                    minScale: 0.1,
                    maxScale: 4.0,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: cycles.asMap().entries.map((entry) {
                        final index = entry.key;
                        final c = entry.value;
                        final config = _getStageConfig(c.stage, theme);
                        final isSelected = selected?.id == c.id;
                        final plotId = c.plotId;

                        // Calculate position
                        double x = 0;
                        double y = 0;
                        
                        if (plotId != null) {
                          x = _localPlotPositions[plotId]?.dx ?? 
                              c.plots?.positionX ?? 
                              ((index % 4) * 100.0);
                          y = _localPlotPositions[plotId]?.dy ?? 
                              c.plots?.positionY ?? 
                              ((index ~/ 4) * 100.0);
                        }

                        return Positioned(
                          left: x,
                          top: y,
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedCycle = c),
                            onPanUpdate: (details) {
                              if (plotId != null) {
                                setState(() {
                                  _localPlotPositions[plotId] = Offset(
                                    x + details.delta.dx, 
                                    y + details.delta.dy,
                                  );
                                });
                              }
                            },
                            onPanEnd: (details) {
                              if (plotId != null) {
                                // Save to Supabase (debounce/throttle could be used in real scenarios)
                                ref.read(plotsProvider.notifier).updatePlotPosition(plotId, x, y);
                              }
                            },
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: config.bgColor,
                                borderRadius: BorderRadius.circular(12),
                                border: isSelected
                                    ? Border.all(
                                        color: theme.colorScheme.primary,
                                        width: 2,
                                      )
                                    : Border.all(
                                        color: Colors.transparent,
                                        width: 2,
                                      ),
                                boxShadow: [
                                  if (isSelected)
                                    BoxShadow(
                                      color: theme.colorScheme.primary.withValues(alpha: 0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    )
                                ],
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
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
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
              const SizedBox(height: 16),
              if (cycle!.plotId != null)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _showPlotHistoryModal(cycle.plotId!),
                    icon: const Icon(Icons.history, size: 18),
                    label: const Text('Ver Histórico do Canteiro'),
                  ),
                ),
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
          _PlotFormModal(initialCycle: cycle),
    );
  }

  void _openNewPlotForm() {
    showDialog(
      context: context,
      builder: (context) => const _CreatePlotDialog(),
    );
  }

  void _showPlotHistoryModal(String plotId) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _PlotHistoryModal(plotId: plotId),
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

  const _PlotFormModal({this.initialCycle});

  @override
  ConsumerState<_PlotFormModal> createState() => _PlotFormModalState();
}

class _PlotFormModalState extends ConsumerState<_PlotFormModal> {
  String? _plotId;
  String? _catalogId;
  String? _volunteerId;
  late TextEditingController _plantedDateCtrl;
  late TextEditingController _harvestCtrl;
  late TextEditingController _notesCtrl;
  late PlotStage _stage;
  late double _progress;

  @override
  void initState() {
    super.initState();
    final c = widget.initialCycle;
    _plotId = c?.plotId;
    _catalogId = c?.catalogId;
    _volunteerId = c?.volunteerId;
    _plantedDateCtrl = TextEditingController(text: c?.plantedDate?.toShortDate() ?? '');
    _harvestCtrl = TextEditingController(text: c?.estimatedHarvest?.toShortDate() ?? '');
    _notesCtrl = TextEditingController(text: c?.notes ?? '');
    _stage = c?.stage ?? PlotStage.preparo;
    _progress = (c?.progress ?? 0).toDouble();
  }

  @override
  void dispose() {
    _plantedDateCtrl.dispose();
    _harvestCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_plotId == null || _catalogId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecione o Canteiro e a Planta')),
      );
      return;
    }

    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    final cycle =
        widget.initialCycle?.copyWith(
          plotId: _plotId,
          catalogId: _catalogId,
          stage: _stage,
          plantedDate: _plantedDateCtrl.text.trim().isNotEmpty ? Jiffy.parse(_plantedDateCtrl.text.trim(), pattern: 'dd/MM/yyyy').dateTime : null,
          estimatedHarvest: _harvestCtrl.text.trim().isNotEmpty ? Jiffy.parse(_harvestCtrl.text.trim(), pattern: 'dd/MM/yyyy').dateTime : null,
          progress: _progress.toInt(),
          volunteerId: _volunteerId,
          notes: _notesCtrl.text.trim(),
        ) ??
        PlotCycle(
          id: const Uuid().v4(),
          gardenId: gardenId,
          plotId: _plotId,
          catalogId: _catalogId,
          stage: _stage,
          plantedDate: _plantedDateCtrl.text.trim().isNotEmpty ? Jiffy.parse(_plantedDateCtrl.text.trim(), pattern: 'dd/MM/yyyy').dateTime : null,
          estimatedHarvest: _harvestCtrl.text.trim().isNotEmpty ? Jiffy.parse(_harvestCtrl.text.trim(), pattern: 'dd/MM/yyyy').dateTime : null,
          progress: _progress.toInt(),
          volunteerId: _volunteerId,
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
    
    final plotsAsync = ref.watch(plotsProvider);
    final catalogAsync = ref.watch(botanicalCatalogDataProvider);
    final volunteersAsync = ref.watch(volunteersProvider);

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
                    child: plotsAsync.when(
                      data: (plots) {
                        // Avoid crashing if current plot isn't in the list
                        final validPlotId = plots.any((p) => p.id == _plotId) ? _plotId : null;
                        return DropdownButtonFormField<String>(
                          isExpanded: true,
                          value: validPlotId,
                          decoration: const InputDecoration(
                            labelText: 'Canteiro *',
                            border: OutlineInputBorder(),
                          ),
                          items: plots.map((p) => DropdownMenuItem(
                            value: p.id,
                            child: Text('Canteiro ${p.number}'),
                          )).toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _plotId = val);
                          },
                        );
                      },
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (_, __) => const Text('Erro ao carregar canteiros'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: catalogAsync.when(
                      data: (catalog) {
                        final validCatalogId = catalog.any((c) => c.id == _catalogId) ? _catalogId : null;
                        return DropdownButtonFormField<String>(
                          isExpanded: true,
                          value: validCatalogId,
                          decoration: const InputDecoration(
                            labelText: 'Planta / Cultura *',
                            border: OutlineInputBorder(),
                          ),
                          items: catalog.map((c) => DropdownMenuItem(
                            value: c.id,
                            child: Text(c.name),
                          )).toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _catalogId = val);
                          },
                        );
                      },
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (_, __) => const Text('Erro ao carregar plantas'),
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
                      value: _stage,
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
                    child: volunteersAsync.when(
                      data: (volunteers) {
                        // Allow null selection for volunteer
                        final validVolunteerId = volunteers.any((v) => v.id == _volunteerId) ? _volunteerId : null;
                        final List<DropdownMenuItem<String?>> items = [
                          const DropdownMenuItem(value: null, child: Text('Sem responsável'))
                        ];
                        items.addAll(volunteers.map((v) => DropdownMenuItem(
                          value: v.id,
                          child: Text(v.name),
                        )));

                        return DropdownButtonFormField<String?>(
                          isExpanded: true,
                          value: validVolunteerId,
                          decoration: const InputDecoration(
                            labelText: 'Responsável',
                            border: OutlineInputBorder(),
                          ),
                          items: items,
                          onChanged: (val) {
                            setState(() => _volunteerId = val);
                          },
                        );
                      },
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (_, __) => const Text('Erro ao carregar voluntários'),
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
                            : 'Iniciar ciclo',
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

class _CreatePlotDialog extends ConsumerStatefulWidget {
  const _CreatePlotDialog();

  @override
  ConsumerState<_CreatePlotDialog> createState() => _CreatePlotDialogState();
}

class _CreatePlotDialogState extends ConsumerState<_CreatePlotDialog> {
  final _numberCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  PlatformFile? _selectedImage;
  bool _isLoading = false;

  @override
  void dispose() {
    _numberCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.image,
        withData: true,
      );
      if (result != null && result.files.isNotEmpty) {
        setState(() => _selectedImage = result.files.first);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Erro ao selecionar imagem: $e')),
        );
      }
    }
  }

  Future<void> _submit() async {
    final number = int.tryParse(_numberCtrl.text.trim());
    if (number == null) return;

    final gardenId = ref.read(activeGardenProvider);
    if (gardenId == null) return;

    setState(() => _isLoading = true);

    String? imageUrl;
    if (_selectedImage != null && _selectedImage!.bytes != null) {
      try {
        final ext = _selectedImage!.extension ?? 'png';
        final fileName = '${const Uuid().v4()}.$ext';
        final supabase = Supabase.instance.client;
        await supabase.storage.from('plot_images').uploadBinary(
              fileName,
              _selectedImage!.bytes!,
            );
        imageUrl = supabase.storage.from('plot_images').getPublicUrl(fileName);
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erro ao fazer upload da imagem: $e')),
          );
        }
      }
    }

    final plot = Plot(
      id: const Uuid().v4(),
      gardenId: gardenId,
      number: number,
      name: _nameCtrl.text.trim().isNotEmpty ? _nameCtrl.text.trim() : null,
      imageUrl: imageUrl,
      status: 'healthy',
    );

    await ref.read(plotsProvider.notifier).addPlot(plot);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Novo Canteiro'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _numberCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número do Canteiro *',
                hintText: 'Ex: 10',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nome (Opcional)',
                hintText: 'Ex: Canteiro Principal',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.image),
              label: Text(_selectedImage == null ? 'Adicionar Imagem' : 'Alterar Imagem'),
            ),
            if (_selectedImage != null) ...[
              const SizedBox(height: 8),
              Text(
                'Arquivo selecionado: ${_selectedImage!.name}',
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _isLoading ? null : _submit,
          child: _isLoading 
              ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) 
              : const Text('Criar'),
        ),
      ],
    );
  }
}


class _PlotHistoryModal extends ConsumerWidget {
  final String plotId;

  const _PlotHistoryModal({required this.plotId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyAsync = ref.watch(plotHistoryProvider(plotId));

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      maxChildSize: 0.9,
      minChildSize: 0.5,
      expand: false,
      builder: (context, scrollController) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: const Text('Histórico do Canteiro'),
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: historyAsync.when(
            data: (cycles) {
              if (cycles.isEmpty) {
                return const Center(
                  child: Text('Nenhum ciclo encontrado.'),
                );
              }
              return ListView.builder(
                controller: scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: cycles.length,
                itemBuilder: (context, index) {
                  final cycle = cycles[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(cycle.plant),
                      subtitle: Text(
                        'Fase: ${cycle.stage.name.toUpperCase()}\n'
                        'Plantado em: ${cycle.plantedDate?.toShortDate() ?? '—'}\n'
                        'Responsável: ${cycle.volunteer}',
                      ),
                      isThreeLine: true,
                    ),
                  );
                },
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(
              child: Text('Erro ao carregar histórico: $err'),
            ),
          ),
        );
      },
    );
  }
}
