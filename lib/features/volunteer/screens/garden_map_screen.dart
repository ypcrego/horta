import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/occurrence.dart';
import '../../../data/providers/occurrences_provider.dart';

enum PlotStatus { healthy, needsWater, pestIssue, readyHarvest }

class Plot {
  final String id;
  final int number;
  final String plant;
  final PlotStatus status;
  final String plantedDate;
  final String assignee;
  final String? imageUrl;

  const Plot({
    required this.id,
    required this.number,
    required this.plant,
    required this.status,
    required this.plantedDate,
    required this.assignee,
    this.imageUrl,
  });

  Plot copyWith({PlotStatus? status}) {
    return Plot(
      id: id,
      number: number,
      plant: plant,
      status: status ?? this.status,
      plantedDate: plantedDate,
      assignee: assignee,
      imageUrl: imageUrl,
    );
  }
}

class GardenMapScreen extends ConsumerStatefulWidget {
  const GardenMapScreen({super.key});

  @override
  ConsumerState<GardenMapScreen> createState() => _GardenMapScreenState();
}

class _GardenMapScreenState extends ConsumerState<GardenMapScreen> {
  Plot? _selectedPlot;
  bool _actionCompleted = false;

  final List<Plot> _basePlots = [
    const Plot(
      id: "1",
      number: 1,
      plant: "Alface",
      status: PlotStatus.needsWater,
      plantedDate: "15/04/2026",
      assignee: "João Silva",
      imageUrl:
          "https://www.fazfacil.com.br/wp-content/uploads/2016/06/20160613-horta-canteiro.jpg",
    ),
    const Plot(
      id: "2",
      number: 2,
      plant: "Rúcula",
      status: PlotStatus.healthy,
      plantedDate: "20/04/2026",
      assignee: "Maria Santos",
      imageUrl:
          "https://images.unsplash.com/photo-1611843467160-25afb8df1074?q=80&w=600&auto=format&fit=crop",
    ),
    const Plot(
      id: "3",
      number: 3,
      plant: "Alface",
      status: PlotStatus.needsWater,
      plantedDate: "15/04/2026",
      assignee: "João Silva",
      imageUrl: "https://www.embrapa.br/bme_images/o/138120040o.jpg",
    ),
    const Plot(
      id: "4",
      number: 4,
      plant: "Cenoura",
      status: PlotStatus.healthy,
      plantedDate: "10/04/2026",
      assignee: "Carlos Mendes",
      imageUrl:
          "https://images.unsplash.com/photo-1591857177580-dc82b9ac4e1e?q=80&w=600&auto=format&fit=crop",
    ),
    const Plot(
      id: "5",
      number: 5,
      plant: "Tomate",
      status: PlotStatus.readyHarvest,
      plantedDate: "01/03/2026",
      assignee: "Pedro Costa",
      imageUrl:
          "https://cdn.wikifarmer.com/images/detailed/2020/11/Tecnicas-de-cultivo-do-tomate-%E2%80%93-Guia-do-plantio-de-tomate.jpg",
    ),
    const Plot(
      id: "6",
      number: 6,
      plant: "Tomate",
      status: PlotStatus.readyHarvest,
      plantedDate: "05/03/2026",
      assignee: "Pedro Costa",
      imageUrl:
          "https://www.tomatedelospalacios.org/wp-content/themes/tomatedelospalacios/inc/assets/img/cultivo-tomate-aire-libre.JPG",
    ),
    const Plot(
      id: "7",
      number: 7,
      plant: "Tomate",
      status: PlotStatus.pestIssue,
      plantedDate: "01/03/2026",
      assignee: "Pedro Costa",
      imageUrl:
          "https://images.unsplash.com/photo-1607529107925-04e67ae44b09?q=80&w=600&auto=format&fit=crop",
    ),
    const Plot(
      id: "8",
      number: 8,
      plant: "Couve",
      status: PlotStatus.healthy,
      plantedDate: "25/04/2026",
      assignee: "Ana Lima",
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1675039871605-eb156cc0575d?q=80&w=600&auto=format&fit=crop",
    ),
    const Plot(
      id: "9",
      number: 9,
      plant: "Espinafre",
      status: PlotStatus.healthy,
      plantedDate: "28/04/2026",
      assignee: "Ana Lima",
      imageUrl:
          "https://www.upf.br//_uploads/Conteudo/horta-caseira-upf%20(4).jpeg",
    ),
    const Plot(
      id: "10",
      number: 10,
      plant: "Beterraba",
      status: PlotStatus.healthy,
      plantedDate: "18/04/2026",
      assignee: "Carlos Mendes",
      imageUrl:
          "https://www.hortasbiologicas.pt/wp-content/uploads/2026/05/cultivar-beterraba-horta-comunitaria-urbana-canteiro.jpg",
    ),
    const Plot(
      id: "11",
      number: 11,
      plant: "Rabanete",
      status: PlotStatus.readyHarvest,
      plantedDate: "05/04/2026",
      assignee: "Maria Santos",
      imageUrl:
          "https://campoenegocios.com/wp-content/uploads/2018/07/Foto-01-Credito-Luize-Hess4.jpg",
    ),
    const Plot(
      id: "12",
      number: 12,
      plant: "Composteira",
      status: PlotStatus.healthy,
      plantedDate: "-",
      assignee: "Todos",
      imageUrl:
          "https://pousadaluardosertao.com/wp-content/uploads/2023/03/composteira.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final occurrences = ref.watch(occurrencesProvider);

    final plots = _basePlots.map((plot) {
      final hasPestOccurrence = occurrences.any(
        (o) =>
            !o.resolved &&
            (o.type == OccurrenceType.praga ||
                o.type == OccurrenceType.doenca) &&
            o.plot == plot.number.toString(),
      );
      return hasPestOccurrence
          ? plot.copyWith(status: PlotStatus.pestIssue)
          : plot;
    }).toList();

    List<SharedOccurrence> plotOccurrences(int plotNumber) => occurrences
        .where((o) => !o.resolved && o.plot == plotNumber.toString())
        .toList();

    final activePestCount = occurrences
        .where(
          (o) =>
              !o.resolved &&
              (o.type == OccurrenceType.praga ||
                  o.type == OccurrenceType.doenca),
        )
        .length;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: const Text('Mapa dos Canteiros'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: PlotStatus.values.map((status) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: _getStatusColor(status).bg,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _getStatusLabel(status),
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (activePestCount > 0)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.lightDestructive.withValues(alpha: 0.1),
                  border: Border.all(
                    color: AppColors.lightDestructive.withValues(alpha: 0.3),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      LucideIcons.alertTriangle,
                      color: AppColors.lightDestructive,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '$activePestCount canteiro(s) com ocorrência ativa — indicado em vermelho no mapa',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.lightDestructive,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemCount: plots.length,
              itemBuilder: (context, index) {
                final plot = plots[index];
                final colors = _getStatusColor(plot.status);
                final isSelected = _selectedPlot?.id == plot.id;
                final activeOccs = plotOccurrences(plot.number);

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedPlot = plot;
                      _actionCompleted = false;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected
                            ? theme.colorScheme.primary
                            : colors.border,
                        width: isSelected ? 2 : 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(10),
                                ),
                                child: plot.imageUrl != null
                                    ? CachedNetworkImage(
                                        imageUrl: plot.imageUrl!,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                            Container(color: colors.bg),
                                        errorWidget: (context, url, error) =>
                                            Container(
                                              color: colors.bg,
                                              child: const Center(
                                                child: Icon(
                                                  LucideIcons.image,
                                                  size: 20,
                                                  color: Colors.white70,
                                                ),
                                              ),
                                            ),
                                      )
                                    : Container(
                                        color: colors.bg,
                                        child: const Center(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                LucideIcons.image,
                                                size: 20,
                                                color: Colors.white70,
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                'Sem foto',
                                                style: TextStyle(
                                                  fontSize: 9,
                                                  color: Colors.white70,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                              ),
                              Positioned(
                                top: 6,
                                right: 6,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.6),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Icon(
                                    colors.icon,
                                    size: 14,
                                    color: colors.iconColor,
                                  ),
                                ),
                              ),
                              if (activeOccs.isNotEmpty)
                                Positioned(
                                  top: 6,
                                  left: 6,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Text(
                                      activeOccs.length.toString(),
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(10),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Canteiro ${plot.number}',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  fontSize: 10,
                                ),
                              ),
                              Text(
                                plot.plant,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _selectedPlot != null
                  ? _buildDetailCard(
                      theme,
                      plotOccurrences(_selectedPlot!.number),
                    )
                  : _buildEmptyState(theme),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(ThemeData theme, List<SharedOccurrence> occs) {
    final colors = _getStatusColor(_selectedPlot!.status);

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 180,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(15),
                  ),
                  child: _selectedPlot!.imageUrl != null
                      ? CachedNetworkImage(
                          imageUrl: _selectedPlot!.imageUrl!,
                          fit: BoxFit.cover,
                          placeholder: (context, url) =>
                              Container(color: colors.bg),
                          errorWidget: (context, url, error) =>
                              Container(color: colors.bg),
                        )
                      : Container(
                          color: colors.bg,
                          child: const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  LucideIcons.image,
                                  size: 40,
                                  color: Colors.white60,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Nenhuma foto',
                                  style: TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Canteiro ${_selectedPlot!.number}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          _selectedPlot!.plant,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black.withValues(alpha: 0.3),
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () {
                      setState(() {
                        _selectedPlot = null;
                        _actionCompleted = false;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest.withValues(
                      alpha: 0.3,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: colors.bg,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(colors.icon, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Status',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            Text(
                              _getStatusLabel(_selectedPlot!.status),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colors.badgeBg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          _getStatusLabel(_selectedPlot!.status),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colors.badgeText,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Plantado em',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _selectedPlot!.plantedDate,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Responsável',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _selectedPlot!.assignee,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                if (occs.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.alertTriangle,
                        size: 16,
                        color: AppColors.lightDestructive,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Ocorrências ativas (${occs.length})',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: AppColors.lightDestructive,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...occs.map((o) => _buildOccurrenceCard(theme, o)),
                ],

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _actionCompleted
                        ? null
                        : () => setState(() => _actionCompleted = true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _actionCompleted
                          ? AppColors.lightSuccess
                          : theme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: AppColors.lightSuccess,
                      disabledForegroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _actionCompleted
                        ? const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(LucideIcons.check, size: 20),
                              SizedBox(width: 8),
                              Text('Manutenção Registrada'),
                            ],
                          )
                        : const Text('Registrar Manutenção'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOccurrenceCard(ThemeData theme, SharedOccurrence occ) {
    final severityBg = _getSeverityBg(occ.severity);
    final severityText = _getSeverityText(occ.severity);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightDestructive.withValues(alpha: 0.05),
        border: Border.all(
          color: AppColors.lightDestructive.withValues(alpha: 0.2),
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: severityBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _getOccurrenceTypeLabel(occ.type),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: severityText,
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: severityBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Gravidade ${_getSeverityLabel(occ.severity)}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: severityText,
                    fontWeight: FontWeight.w600,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(occ.description, style: theme.textTheme.bodySmall),
          if (occ.action.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              'Ação: ${occ.action}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 4),
          Text(
            'Registrado por ${occ.author} · ${occ.date}',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightInfo.withValues(alpha: 0.1),
        border: Border.all(color: AppColors.lightInfo.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(LucideIcons.info, color: AppColors.lightInfo, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Toque em um canteiro',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: AppColors.lightInfo,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Selecione um canteiro para ver detalhes, ocorrências ativas e registrar atividades.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.lightInfo,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusLabel(PlotStatus status) {
    switch (status) {
      case PlotStatus.healthy:
        return 'Saudável';
      case PlotStatus.needsWater:
        return 'Precisa irrigar';
      case PlotStatus.pestIssue:
        return 'Problema com pragas';
      case PlotStatus.readyHarvest:
        return 'Pronto para colheita';
    }
  }

  String _getOccurrenceTypeLabel(OccurrenceType type) {
    switch (type) {
      case OccurrenceType.praga:
        return 'Praga';
      case OccurrenceType.doenca:
        return 'Doença';
      case OccurrenceType.dano:
        return 'Dano';
      case OccurrenceType.clima:
        return 'Clima';
      case OccurrenceType.manutencao:
        return 'Manutenção';
      case OccurrenceType.faltaAgua:
        return 'Falta de água';
      case OccurrenceType.outro:
        return 'Ocorrência';
    }
  }

  String _getSeverityLabel(Severity severity) {
    switch (severity) {
      case Severity.high:
        return 'alta';
      case Severity.medium:
        return 'média';
      case Severity.low:
        return 'baixa';
    }
  }

  Color _getSeverityBg(Severity severity) {
    switch (severity) {
      case Severity.high:
        return AppColors.lightDestructive.withValues(alpha: 0.15);
      case Severity.medium:
        return AppColors.lightWarning.withValues(alpha: 0.15);
      case Severity.low:
        return AppColors.lightSuccess.withValues(alpha: 0.15);
    }
  }

  Color _getSeverityText(Severity severity) {
    switch (severity) {
      case Severity.high:
        return AppColors.lightDestructive;
      case Severity.medium:
        return AppColors.lightWarning;
      case Severity.low:
        return AppColors.lightSuccess;
    }
  }

  _StatusColors _getStatusColor(PlotStatus status) {
    switch (status) {
      case PlotStatus.healthy:
        return _StatusColors(
          bg: Colors.green.shade500,
          border: Colors.green.shade600,
          icon: LucideIcons.checkCircle2,
          iconColor: Colors.green.shade400,
          badgeBg: Colors.green.shade100,
          badgeText: Colors.green.shade800,
        );
      case PlotStatus.needsWater:
        return _StatusColors(
          bg: Colors.blue.shade400,
          border: Colors.blue.shade600,
          icon: LucideIcons.droplet,
          iconColor: Colors.blue.shade400,
          badgeBg: Colors.blue.shade100,
          badgeText: Colors.blue.shade800,
        );
      case PlotStatus.pestIssue:
        return _StatusColors(
          bg: Colors.red.shade400,
          border: Colors.red.shade600,
          icon: LucideIcons.bug,
          iconColor: Colors.red.shade400,
          badgeBg: Colors.red.shade100,
          badgeText: Colors.red.shade800,
        );
      case PlotStatus.readyHarvest:
        return _StatusColors(
          bg: Colors.amber.shade400,
          border: Colors.amber.shade600,
          icon: LucideIcons.leaf,
          iconColor: Colors.amber.shade400,
          badgeBg: Colors.amber.shade100,
          badgeText: Colors.amber.shade800,
        );
    }
  }
}

class _StatusColors {
  final Color bg;
  final Color border;
  final IconData icon;
  final Color iconColor;
  final Color badgeBg;
  final Color badgeText;

  _StatusColors({
    required this.bg,
    required this.border,
    required this.icon,
    required this.iconColor,
    required this.badgeBg,
    required this.badgeText,
  });
}
