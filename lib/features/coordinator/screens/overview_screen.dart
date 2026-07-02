import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';

import '../../../data/models/task.dart';
import '../../../data/models/occurrence.dart';
import '../../../data/providers/tasks_provider.dart';
import '../../../data/providers/occurrences_provider.dart';
import '../../../data/providers/events_provider.dart';
import '../../../shared/widgets/kpi_card.dart';

class CoordinatorOverviewScreen extends ConsumerWidget {
  const CoordinatorOverviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final tasks = ref.watch(tasksProvider);
    final occurrences = ref.watch(occurrencesProvider);
    final events = ref.watch(eventsProvider);

    final todoCount = tasks.where((t) => t.status == TaskStatus.todo).length;
    final inProgressCount = tasks
        .where((t) => t.status == TaskStatus.inProgress)
        .length;
    final doneCount = tasks.where((t) => t.status == TaskStatus.done).length;
    final totalTasks = tasks.length;
    final completionPct = totalTasks > 0
        ? ((doneCount / totalTasks) * 100).round()
        : 0;

    final activeOccurrences = occurrences.where((o) => !o.resolved).toList();
    final highSeverityOcc = activeOccurrences
        .where((o) => o.severity == Severity.high)
        .toList();
    final pestOcc = activeOccurrences
        .where(
          (o) =>
              o.type == OccurrenceType.praga || o.type == OccurrenceType.doenca,
        )
        .toList();

    final now = DateTime(2026, 6, 10);
    final upcomingEvents =
        events.where((e) => DateTime.parse(e.date).isAfter(now)).toList()..sort(
          (a, b) => DateTime.parse(a.date).compareTo(DateTime.parse(b.date)),
        );
    final nextEvent = upcomingEvents.isNotEmpty ? upcomingEvents.first : null;

    final recentActivity = [
      {
        'who': 'Ana Lima',
        'action': 'concluiu a tarefa',
        'target': 'Irrigação do Canteiro 3',
        'time': '10 min atrás',
        'type': 'done',
      },
      {
        'who': 'Carlos Santos',
        'action': 'iniciou',
        'target': 'Plantio de alface',
        'time': '32 min atrás',
        'type': 'start',
      },
      {
        'who': 'João Silva',
        'action': 'registrou ocorrência em',
        'target':
            'Canteiro ${activeOccurrences.isNotEmpty ? activeOccurrences[0].plot : '6'}',
        'time': '1h atrás',
        'type': 'alert',
      },
      {
        'who': 'Maria Souza',
        'action': 'adicionou registro no',
        'target': 'Diário Agrícola',
        'time': '2h atrás',
        'type': 'log',
      },
      {
        'who': 'Pedro Costa',
        'action': 'confirmou presença no',
        'target': 'Mutirão de 14/06',
        'time': '3h atrás',
        'type': 'event',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Painel Gerencial'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.download),
            onPressed: () {},
            tooltip: 'Exportar',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Alerts
            if (highSeverityOcc.isNotEmpty)
              ...highSeverityOcc
                  .take(2)
                  .map(
                    (o) => _buildAlert(
                      icon: LucideIcons.bug,
                      message:
                          '${_getOccurrenceTypeLabel(o.type)} no Canteiro ${o.plot} — reportado por ${o.author}: ${o.description}',
                      color: Colors.red,
                    ),
                  ),
            if (highSeverityOcc.isEmpty && activeOccurrences.isNotEmpty)
              _buildAlert(
                icon: LucideIcons.alertTriangle,
                message:
                    '${activeOccurrences.length} ocorrência(s) ativa(s) registrada(s) pelos voluntários',
                color: Colors.orange,
              ),

            const SizedBox(height: 16),

            // KPI Grid 1
            LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 800
                    ? 4
                    : (constraints.maxWidth > 600 ? 3 : 2);
                final aspectRatio = constraints.maxWidth < 400 ? 1.2 : 1.4;
                return GridView.count(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: aspectRatio,
                  children: [
                    const KpiCard(
                      icon: LucideIcons.users,
                      iconColor: Colors.green,
                      value: '35',
                      title: 'Voluntários Ativos',
                      trendValue: '+5%',
                      isTrendPositive: true,
                    ),
                    const KpiCard(
                      icon: LucideIcons.trendingUp,
                      iconColor: Colors.blue,
                      value: '70 kg',
                      title: 'Colheita em Maio',
                      trendValue: '+12%',
                      isTrendPositive: true,
                    ),
                    const KpiCard(
                      icon: LucideIcons.package,
                      iconColor: Colors.orange,
                      value: '85',
                      title: 'Itens em Estoque',
                      trendValue: '2 alertas',
                      isTrendPositive: false,
                    ),
                    KpiCard(
                      icon: LucideIcons.calendar,
                      iconColor: Colors.purple,
                      value: upcomingEvents.length.toString(),
                      title: 'Eventos Agendados',
                      trendValue: 'próximos',
                      isTrendPositive: true,
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 12),

            // KPI Grid 2
            LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 800
                    ? 4
                    : (constraints.maxWidth > 600 ? 3 : 2);
                final aspectRatio = constraints.maxWidth < 400 ? 1.2 : 1.4;
                return GridView.count(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: aspectRatio,
                  children: [
                    KpiCard(
                      icon: LucideIcons.checkCircle2,
                      iconColor: Colors.teal,
                      value: '$completionPct%',
                      title: 'Taxa de Conclusão',
                      trendValue: 'tarefas',
                      isTrendPositive: true,
                    ),
                    KpiCard(
                      icon: LucideIcons.clock,
                      iconColor: Colors.orange,
                      value: nextEvent != null
                          ? DateFormat(
                              'dd/MM',
                            ).format(DateTime.parse(nextEvent.date))
                          : '—',
                      title: 'Próximo Evento',
                      trendValue:
                          nextEvent?.title.substring(
                            0,
                            nextEvent.title.length > 12
                                ? 12
                                : nextEvent.title.length,
                          ) ??
                          'Nenhum',
                      isTrendPositive: true,
                    ),
                    KpiCard(
                      icon: LucideIcons.bug,
                      iconColor: Colors.red,
                      value: pestOcc.length.toString(),
                      title: 'Ocorrências Ativas',
                      trendValue: pestOcc.isNotEmpty
                          ? 'requerem ação'
                          : 'tudo ok',
                      isTrendPositive: pestOcc.isEmpty,
                    ),
                    const KpiCard(
                      icon: LucideIcons.leaf,
                      iconColor: Colors.teal,
                      value: '8',
                      title: 'Canteiros Ativos',
                      trendValue: '2 em colheita',
                      isTrendPositive: true,
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),

            // Task Status Bar
            _buildSectionCard(
              title: 'Status das Tarefas da Equipe ($totalTasks total)',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (totalTasks > 0) ...[
                    Container(
                      height: 16,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Row(
                        children: [
                          if (todoCount > 0)
                            Expanded(
                              flex: todoCount,
                              child: Container(color: Colors.grey),
                            ),
                          if (inProgressCount > 0)
                            Expanded(
                              flex: inProgressCount,
                              child: Container(color: Colors.orange),
                            ),
                          if (doneCount > 0)
                            Expanded(
                              flex: doneCount,
                              child: Container(color: Colors.green),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children: [
                      _buildLegend(Colors.grey, 'A Fazer', todoCount),
                      _buildLegend(
                        Colors.orange,
                        'Em Andamento',
                        inProgressCount,
                      ),
                      _buildLegend(Colors.green, 'Concluídas', doneCount),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Active Occurrences Widget
            if (activeOccurrences.isNotEmpty)
              _buildSectionCard(
                title: 'Ocorrências Ativas (${activeOccurrences.length})',
                titleIcon: LucideIcons.bug,
                titleIconColor: Colors.red,
                child: Column(
                  children: [
                    ...activeOccurrences
                        .take(4)
                        .map(
                          (o) => Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: colorScheme.surfaceContainerHighest
                                    .withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _getSeverityColor(
                                        o.severity,
                                      ).withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      _getOccurrenceTypeLabel(o.type),
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                            color: _getSeverityColor(
                                              o.severity,
                                            ),
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Canteiro ${o.plot}',
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                        Text(
                                          o.description,
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                                color: colorScheme
                                                    .onSurfaceVariant,
                                              ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    o.author,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    if (activeOccurrences.length > 4)
                      Center(
                        child: Text(
                          '+${activeOccurrences.length - 4} mais — ver em Notificações',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

            const SizedBox(height: 24),

            // Charts Layout
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 800) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _buildProductivityChart(theme)),
                      const SizedBox(width: 24),
                      Expanded(flex: 1, child: _buildVolunteerChart(theme)),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildProductivityChart(theme),
                    const SizedBox(height: 24),
                    _buildVolunteerChart(theme),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),

            // Recent Activity
            _buildSectionCard(
              title: 'Atividades Recentes',
              child: Column(
                children: recentActivity.map((a) {
                  final color = a['type'] == 'done'
                      ? Colors.green
                      : a['type'] == 'alert'
                      ? Colors.red
                      : a['type'] == 'start'
                      ? Colors.orange
                      : Colors.blue;
                  final initials = (a['who'] as String)
                      .split(' ')
                      .map((e) => e[0])
                      .take(2)
                      .join();
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: color.withValues(alpha: 0.1),
                          foregroundColor: color,
                          child: Text(
                            initials,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurface,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: '${a['who']} ',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextSpan(
                                      text: '${a['action']} ',
                                      style: TextStyle(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                    TextSpan(
                                      text: a['target'],
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                a['time'] as String,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildAlert({
    required IconData icon,
    required String message,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(message, style: TextStyle(color: color, fontSize: 14)),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required Widget child,
    IconData? titleIcon,
    Color? titleIconColor,
  }) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (titleIcon != null) ...[
                  Icon(titleIcon, color: titleIconColor, size: 20),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildLegend(Color color, String label, int count) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        const SizedBox(width: 4),
        Text(
          count.toString(),
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildProductivityChart(ThemeData theme) {
    return _buildSectionCard(
      title: 'Produtividade Mensal (kg)',
      child: SizedBox(
        height: 220,
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceAround,
            maxY: 80,
            barTouchData: BarTouchData(enabled: false),
            titlesData: FlTitlesData(
              show: true,
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    const titles = ['Jan', 'Fev', 'Mar', 'Abr', 'Mai', 'Jun'];
                    if (value.toInt() >= 0 && value.toInt() < titles.length) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          titles[value.toInt()],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      value.toInt().toString(),
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    );
                  },
                ),
              ),
              topTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              rightTitles: const AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
            ),
            gridData: FlGridData(
              show: true,
              drawVerticalLine: false,
              horizontalInterval: 20,
              getDrawingHorizontalLine: (value) => FlLine(
                color: Colors.grey.withValues(alpha: 0.2),
                strokeWidth: 1,
                dashArray: [4, 4],
              ),
            ),
            borderData: FlBorderData(show: false),
            barGroups: [
              _makeBarGroup(0, 45, theme.colorScheme.primary),
              _makeBarGroup(1, 52, theme.colorScheme.primary),
              _makeBarGroup(2, 61, theme.colorScheme.primary),
              _makeBarGroup(3, 58, theme.colorScheme.primary),
              _makeBarGroup(4, 70, theme.colorScheme.primary),
              _makeBarGroup(5, 38, theme.colorScheme.primary),
            ],
          ),
        ),
      ),
    );
  }

  BarChartGroupData _makeBarGroup(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 24,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
        ),
      ],
    );
  }

  Widget _buildVolunteerChart(ThemeData theme) {
    final data = [
      {'name': 'Ativos', 'value': 18.0, 'color': const Color(0xFF4a7c59)},
      {'name': 'Ocasionais', 'value': 12.0, 'color': const Color(0xFF8b7355)},
      {'name': 'Inativos', 'value': 5.0, 'color': const Color(0xFFd4cfc7)},
    ];

    return _buildSectionCard(
      title: 'Participação de Voluntários',
      child: Column(
        children: [
          SizedBox(
            height: 180,
            child: PieChart(
              PieChartData(
                sectionsSpace: 4,
                centerSpaceRadius: 45,
                sections: data
                    .map(
                      (e) => PieChartSectionData(
                        color: e['color'] as Color,
                        value: e['value'] as double,
                        title: '${(e['value'] as double).toInt()}',
                        radius: 35,
                        titleStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: data
                .map(
                  (e) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: e['color'] as Color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          e['name'] as String,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  String _getOccurrenceTypeLabel(OccurrenceType type) {
    switch (type) {
      case OccurrenceType.praga:
        return 'Praga';
      case OccurrenceType.doenca:
        return 'Doença';
      case OccurrenceType.dano:
        return 'Dano físico';
      case OccurrenceType.clima:
        return 'Clima adverso';
      case OccurrenceType.manutencao:
        return 'Manutenção';
      case OccurrenceType.faltaAgua:
        return 'Falta de água';
      case OccurrenceType.outro:
        return 'Outro';
    }
  }

  Color _getSeverityColor(Severity severity) {
    switch (severity) {
      case Severity.high:
        return Colors.red;
      case Severity.medium:
        return Colors.orange;
      case Severity.low:
        return Colors.green;
    }
  }
}
