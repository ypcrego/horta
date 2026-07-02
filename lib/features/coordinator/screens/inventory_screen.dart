import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../data/models/tool.dart';
import '../../../data/models/plant.dart';
import '../../../data/models/inventory_request.dart';
import '../../../data/providers/inventory_items_provider.dart';
import '../../../data/providers/inventory_requests_provider.dart';
import '../../../shared/widgets/status_badge.dart';

class CoordinatorInventoryScreen extends ConsumerStatefulWidget {
  const CoordinatorInventoryScreen({super.key});

  @override
  ConsumerState<CoordinatorInventoryScreen> createState() =>
      _CoordinatorInventoryScreenState();
}

class _CoordinatorInventoryScreenState
    extends ConsumerState<CoordinatorInventoryScreen> {
  // Local filter states
  String _search = '';
  String _filterCategory = 'Todos'; // Ferramentas, Sementes, Mudas, Insumos
  String _filterStatus = 'Todos'; // OK, Baixo, Manutenção

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Estoque e Materiais'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Estoque'),
              Tab(text: 'Solicitações'),
              Tab(text: 'Histórico'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildStockTab(context),
            _buildRequestsTab(context),
            _buildHistoryTab(context),
          ],
        ),
      ),
    );
  }

  Widget _buildStockTab(BuildContext context) {
    final tools = ref.watch(toolsProvider);
    final plants = ref.watch(plantsProvider);
    final theme = Theme.of(context);

    // Combine Tools and Plants into a generic structure for the list
    final List<Map<String, dynamic>> allItems = [
      ...tools.map(
        (t) => {
          'id': t.id,
          'name': t.name,
          'category': 'Ferramentas',
          'quantity': t.quantity,
          'location': t.location,
          'status': t.status == ToolStatus.maintenance
              ? 'Manutenção'
              : (t.quantity < 5 ? 'Baixo' : 'OK'),
          'type': 'tool',
          'raw': t,
        },
      ),
      ...plants.map(
        (p) => {
          'id': p.id,
          'name': p.name,
          'category': p.type == PlantType.seed
              ? 'Sementes'
              : (p.type == PlantType.seedling ? 'Mudas' : 'Insumos'),
          'quantity': p.quantity,
          'location': p.location,
          'status': p.quantity < 10 ? 'Baixo' : 'OK',
          'type': 'plant',
          'raw': p,
        },
      ),
    ];

    final filtered = allItems.where((i) {
      if (_filterCategory != 'Todos' && i['category'] != _filterCategory) {
        return false;
      }
      if (_filterStatus != 'Todos' && i['status'] != _filterStatus) {
        return false;
      }
      if (_search.isNotEmpty &&
          !i['name'].toString().toLowerCase().contains(_search.toLowerCase())) {
        return false;
      }
      return true;
    }).toList();

    return Column(
      children: [
        // Summary Cards
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          clipBehavior: Clip.none,
          child: Row(
            children: [
              _buildSummaryCard(
                'Ferramentas',
                LucideIcons.wrench,
                tools.length,
                tools.where((t) => t.status == ToolStatus.maintenance).length,
              ),
              const SizedBox(width: 12),
              _buildSummaryCard(
                'Sementes',
                LucideIcons.leaf,
                plants.where((p) => p.type == PlantType.seed).length,
                0,
              ),
              const SizedBox(width: 12),
              _buildSummaryCard(
                'Mudas',
                LucideIcons.sprout,
                plants.where((p) => p.type == PlantType.seedling).length,
                0,
              ),
              const SizedBox(width: 12),
              _buildSummaryCard(
                'Insumos',
                LucideIcons.flaskConical,
                plants.where((p) => p.type == PlantType.insumo).length,
                0,
              ),
            ],
          ),
        ),
        // Toolbar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(LucideIcons.search, size: 18),
                    hintText: 'Buscar...',
                    contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                  ),
                  onChanged: (val) => setState(() => _search = val),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 3,
                child: DropdownMenu<String>(
                  initialSelection: _filterCategory,
                  onSelected: (val) {
                    if (val != null) setState(() => _filterCategory = val);
                  },
                  dropdownMenuEntries: const [
                    DropdownMenuEntry(value: 'Todos', label: 'Todas'),
                    DropdownMenuEntry(
                      value: 'Ferramentas',
                      label: 'Ferramentas',
                    ),
                    DropdownMenuEntry(value: 'Sementes', label: 'Sementes'),
                    DropdownMenuEntry(value: 'Mudas', label: 'Mudas'),
                    DropdownMenuEntry(value: 'Insumos', label: 'Insumos'),
                  ],
                  expandedInsets: EdgeInsets.zero,
                  inputDecorationTheme: const InputDecorationTheme(
                    contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 3,
                child: DropdownMenu<String>(
                  initialSelection: _filterStatus,
                  onSelected: (val) {
                    if (val != null) setState(() => _filterStatus = val);
                  },
                  dropdownMenuEntries: const [
                    DropdownMenuEntry(value: 'Todos', label: 'Todos'),
                    DropdownMenuEntry(value: 'OK', label: 'OK'),
                    DropdownMenuEntry(value: 'Baixo', label: 'Baixo'),
                    DropdownMenuEntry(value: 'Manutenção', label: 'Manutenção'),
                  ],
                  expandedInsets: EdgeInsets.zero,
                  inputDecorationTheme: const InputDecorationTheme(
                    contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.icon(
                icon: const Icon(LucideIcons.plus, size: 16),
                label: const Text('Novo Item', style: TextStyle(fontSize: 12)),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                ),
                onPressed: () => _openItemForm(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final item = filtered[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => _openItemForm(initialItem: item),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['name'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${item['category']} • ${item['location']}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 8),
                              StatusBadge(
                                label: item['status'],
                                color: item['status'] == 'OK'
                                    ? Colors.green
                                    : (item['status'] == 'Baixo'
                                          ? Colors.red
                                          : Colors.orange),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceContainerHighest
                                .withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: theme.colorScheme.outlineVariant,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(LucideIcons.minus, size: 16),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 32,
                                  minHeight: 32,
                                ),
                                onPressed: () {
                                  if (item['quantity'] > 0) {
                                    if (item['type'] == 'tool') {
                                      final tool = item['raw'] as Tool;
                                      ref
                                          .read(toolsProvider.notifier)
                                          .updateTool(
                                            tool.copyWith(
                                              quantity: tool.quantity - 1,
                                            ),
                                          );
                                    } else {
                                      final plant = item['raw'] as Plant;
                                      ref
                                          .read(plantsProvider.notifier)
                                          .updatePlant(
                                            plant.copyWith(
                                              quantity: plant.quantity - 1,
                                            ),
                                          );
                                    }
                                  }
                                },
                              ),
                              SizedBox(
                                width: 28,
                                child: Text(
                                  '${item['quantity']}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(LucideIcons.plus, size: 16),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 32,
                                  minHeight: 32,
                                ),
                                onPressed: () {
                                  if (item['type'] == 'tool') {
                                    final tool = item['raw'] as Tool;
                                    ref
                                        .read(toolsProvider.notifier)
                                        .updateTool(
                                          tool.copyWith(
                                            quantity: tool.quantity + 1,
                                          ),
                                        );
                                  } else {
                                    final plant = item['raw'] as Plant;
                                    ref
                                        .read(plantsProvider.notifier)
                                        .updatePlant(
                                          plant.copyWith(
                                            quantity: plant.quantity + 1,
                                          ),
                                        );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          LucideIcons.chevronRight,
                          size: 20,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(String title, IconData icon, int count, int alerts) {
    final theme = Theme.of(context);
    return SizedBox(
      width: 140,
      child: Card(
        elevation: 0,
        color: theme.colorScheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: theme.colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 16, color: theme.colorScheme.primary),
                  if (alerts > 0) ...[
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '$alerts',
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 8),
              Text(
                '$count',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                title,
                style: TextStyle(
                  fontSize: 10,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRequestsTab(BuildContext context) {
    final requests = ref.watch(inventoryRequestsProvider);
    final theme = Theme.of(context);

    if (requests.isEmpty) {
      return Center(
        child: Text(
          'Nenhuma solicitação encontrada.',
          style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: requests.length,
      itemBuilder: (context, index) {
        final req = requests[index];
        final isPending = req.status == ReqStatus.pending;

        Color statusColor;
        String statusLabel;
        switch (req.status) {
          case ReqStatus.pending:
            statusColor = Colors.orange;
            statusLabel = 'Pendente';
            break;
          case ReqStatus.approved:
            statusColor = Colors.green;
            statusLabel = 'Aprovado';
            break;
          case ReqStatus.denied:
            statusColor = Colors.red;
            statusLabel = 'Negado';
            break;
          case ReqStatus.returned:
            statusColor = Colors.grey;
            statusLabel = 'Devolvido';
            break;
        }

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      req.volunteer,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    StatusBadge(label: statusLabel, color: statusColor),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '${req.qty}x ${req.toolName}',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'Motivo: ${req.reason}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      LucideIcons.calendar,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Solicitado: ${req.requestedAt}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                if (isPending) ...[
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () {
                          ref
                              .read(inventoryRequestsProvider.notifier)
                              .updateRequest(
                                req.copyWith(status: ReqStatus.denied),
                              );
                        },
                        child: const Text(
                          'Negar',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: () {
                          ref
                              .read(inventoryRequestsProvider.notifier)
                              .updateRequest(
                                req.copyWith(status: ReqStatus.approved),
                              );
                        },
                        child: const Text('Aprovar'),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHistoryTab(BuildContext context) {
    // Hardcoded mock history to match React exactly
    final history = [
      {
        'action': 'retirada',
        'item': 'Muda de rúcula',
        'volunteer': 'Maria Souza',
        'qty': 10,
        'date': 'Ontem, 14:22',
      },
      {
        'action': 'retirada',
        'item': 'Calda bordalesa',
        'volunteer': 'Pedro Costa',
        'qty': 1,
        'date': 'Ontem, 16:05',
      },
      {
        'action': 'devolução',
        'item': 'Regador 10L',
        'volunteer': 'João Ferreira',
        'qty': 2,
        'date': '10/06, 17:00',
      },
      {
        'action': 'baixa',
        'item': 'Semente de cenoura',
        'volunteer': 'Sistema',
        'qty': 3,
        'date': '08/06, 10:00',
      },
      {
        'action': 'manutenção',
        'item': 'Tesoura de poda',
        'volunteer': 'Ana Lima',
        'qty': 1,
        'date': '07/06, 08:30',
      },
      {
        'action': 'cadastro',
        'item': 'Muda de brócolis',
        'volunteer': 'Sistema',
        'qty': 20,
        'date': '05/06, 09:00',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: history.length,
      itemBuilder: (context, index) {
        final h = history[index];
        final isRetirada = h['action'] == 'retirada';
        final isDevolucao = h['action'] == 'devolução';
        final isBaixa = h['action'] == 'baixa';
        final isManutencao = h['action'] == 'manutenção';

        IconData icon = LucideIcons.plus;
        Color color = Colors.purple;
        if (isRetirada) {
          icon = LucideIcons.chevronRight;
          color = Colors.blue;
        }
        if (isDevolucao) {
          icon = LucideIcons.check;
          color = Colors.green;
        }
        if (isBaixa) {
          icon = LucideIcons.minus;
          color = Colors.red;
        }
        if (isManutencao) {
          icon = LucideIcons.wrench;
          color = Colors.orange;
        }

        return ListTile(
          leading: CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.1),
            child: Icon(icon, color: color, size: 16),
          ),
          title: Text('${h['qty']}x ${h['item']}'),
          subtitle: Text('${h['volunteer']} • ${h['date']}'),
          trailing: StatusBadge(
            label: _capitalize(h['action'].toString()),
            color: color,
          ),
        );
      },
    );
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return '${text[0].toUpperCase()}${text.substring(1)}';
  }

  void _openItemForm({Map<String, dynamic>? initialItem}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _ItemFormModal(
        initialItem: initialItem,
        onSave: (formData, isTool) {
          if (isTool) {
            final tool = Tool(
              id: formData['id'],
              name: formData['name'],
              status: formData['status'],
              location: formData['location'],
              quantity: formData['quantity'],
            );
            if (initialItem == null) {
              ref.read(toolsProvider.notifier).add(tool);
            } else {
              ref.read(toolsProvider.notifier).updateTool(tool);
            }
          } else {
            final plant = Plant(
              id: formData['id'],
              name: formData['name'],
              type: formData['type'],
              quantity: formData['quantity'],
              unit: formData['unit'],
              location: formData['location'],
              season: formData['season'],
            );
            if (initialItem == null) {
              ref.read(plantsProvider.notifier).add(plant);
            } else {
              ref.read(plantsProvider.notifier).updatePlant(plant);
            }
          }
        },
        onDelete: (id, isTool) {
          if (isTool) {
            ref.read(toolsProvider.notifier).deleteTool(id);
          } else {
            ref.read(plantsProvider.notifier).deletePlant(id);
          }
        },
      ),
    );
  }
}

class _ItemFormModal extends StatefulWidget {
  final Map<String, dynamic>? initialItem;
  final void Function(Map<String, dynamic>, bool) onSave;
  final void Function(String, bool)? onDelete;

  const _ItemFormModal({this.initialItem, required this.onSave, this.onDelete});

  @override
  State<_ItemFormModal> createState() => _ItemFormModalState();
}

class _ItemFormModalState extends State<_ItemFormModal> {
  late TextEditingController _nameController;
  late TextEditingController _locationController;
  late TextEditingController _quantityController;
  String _category = 'Ferramentas';
  ToolStatus _toolStatus = ToolStatus.available;

  @override
  void initState() {
    super.initState();
    final item = widget.initialItem;
    _nameController = TextEditingController(text: item?['name'] ?? '');
    _locationController = TextEditingController(text: item?['location'] ?? '');
    _quantityController = TextEditingController(
      text: (item?['quantity'] ?? 1).toString(),
    );

    if (item != null) {
      _category = item['category'];
      if (item['type'] == 'tool') {
        _toolStatus = (item['raw'] as Tool).status;
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_nameController.text.trim().isEmpty) return;
    final qty = int.tryParse(_quantityController.text) ?? 1;
    final isTool = _category == 'Ferramentas';

    final formData = {
      'id':
          widget.initialItem?['id'] ??
          'item_${DateTime.now().millisecondsSinceEpoch}',
      'name': _nameController.text.trim(),
      'location': _locationController.text.trim(),
      'quantity': qty,
      'category': _category,
    };

    if (isTool) {
      formData['status'] = _toolStatus;
    } else {
      formData['type'] = _category == 'Sementes'
          ? PlantType.seed
          : (_category == 'Mudas' ? PlantType.seedling : PlantType.insumo);
      formData['unit'] = 'unidades';
      formData['season'] = 'Ano todo';
    }

    widget.onSave(formData, isTool);
    Navigator.pop(context);
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir item?'),
        content: const Text('Tem certeza de que deseja excluir este item?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context); // Close dialog
              if (widget.onDelete != null && widget.initialItem != null) {
                widget.onDelete!(
                  widget.initialItem!['id'],
                  widget.initialItem!['type'] == 'tool',
                );
              }
              Navigator.pop(this.context); // Close bottom sheet
            },
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.initialItem != null ? 'Editar Item' : 'Novo Item',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.x),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nome *',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: DropdownMenu<String>(
                    initialSelection: _category,
                    label: const Text('Categoria'),
                    onSelected: (val) {
                      if (val != null) setState(() => _category = val);
                    },
                    dropdownMenuEntries: const [
                      DropdownMenuEntry(
                        value: 'Ferramentas',
                        label: 'Ferramentas',
                      ),
                      DropdownMenuEntry(value: 'Sementes', label: 'Sementes'),
                      DropdownMenuEntry(value: 'Mudas', label: 'Mudas'),
                      DropdownMenuEntry(value: 'Insumos', label: 'Insumos'),
                    ],
                    expandedInsets: EdgeInsets.zero,
                    inputDecorationTheme: const InputDecorationTheme(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Qtd.',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (_category == 'Ferramentas') ...[
              const SizedBox(height: 16),
              DropdownMenu<ToolStatus>(
                initialSelection: _toolStatus,
                label: const Text('Status'),
                onSelected: (val) {
                  if (val != null) setState(() => _toolStatus = val);
                },
                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: ToolStatus.available, label: 'OK'),
                  DropdownMenuEntry(
                    value: ToolStatus.maintenance,
                    label: 'Manutenção',
                  ),
                  DropdownMenuEntry(value: ToolStatus.inUse, label: 'Em Uso'),
                ],
                expandedInsets: EdgeInsets.zero,
                inputDecorationTheme: const InputDecorationTheme(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12)),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
            TextField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Local',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                if (widget.initialItem != null) ...[
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                      padding: const EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _confirmDelete,
                    child: const Icon(LucideIcons.trash2, size: 20),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: FilledButton(
                    onPressed: _submit,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Salvar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
