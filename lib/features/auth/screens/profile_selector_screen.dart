import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/user.dart';
import '../../../data/providers/auth_provider.dart';

class ProfileSelectorScreen extends ConsumerWidget {
  const ProfileSelectorScreen({super.key});

  void _onSelect(BuildContext context, UserRole role) {
    if (role == UserRole.volunteer) {
      context.go('/volunteer');
    } else {
      context.go('/coordinator');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final user = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          TextButton.icon(
            onPressed: () => ref.read(authProvider.notifier).logout(),
            icon: const Icon(Icons.logout, size: 16),
            label: const Text('Sair'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo / Header
                  Column(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: theme.colorScheme.shadow.withValues(
                                alpha: 0.1,
                              ),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.grass,
                          color: theme.colorScheme.onPrimary,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Horta Comunitária',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Selecione seu perfil de acesso para continuar',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      if (user != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Logado como: ${user.name}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 40),

                  // Profile cards
                  LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth > 600) {
                        return IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(child: _buildVolunteerCard(context)),
                              const SizedBox(width: 20),
                              Expanded(child: _buildCoordinatorCard(context)),
                            ],
                          ),
                        );
                      }
                      return Column(
                        children: [
                          _buildVolunteerCard(context),
                          const SizedBox(height: 20),
                          _buildCoordinatorCard(context),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 32),
                  Text(
                    'Você pode alternar entre os perfis a qualquer momento pela barra de navegação.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVolunteerCard(BuildContext context) {
    final theme = Theme.of(context);

    return _ProfileCard(
      title: 'Voluntário',
      description:
          'Visão operacional: tarefas do dia, mapa dos canteiros e comunicação com a equipe.',
      icon: '🌱',
      iconBackgroundColor: Colors.green[100]!,
      buttonColor: theme.colorScheme.primary,
      features: const [
        _FeatureItem(
          icon: Icons.dashboard,
          label: 'Painel de atividades do dia',
        ),
        _FeatureItem(icon: Icons.check_box, label: 'Minhas tarefas (Kanban)'),
        _FeatureItem(icon: Icons.map, label: 'Mapa interativo dos canteiros'),
        _FeatureItem(icon: Icons.inventory_2, label: 'Consulta de inventário'),
        _FeatureItem(icon: Icons.menu_book, label: 'Diário agrícola'),
        _FeatureItem(
          icon: Icons.chat_bubble_outline,
          label: 'Fórum da comunidade',
        ),
      ],
      onTap: () => _onSelect(context, UserRole.volunteer),
    );
  }

  Widget _buildCoordinatorCard(BuildContext context) {
    return _ProfileCard(
      title: 'Coordenador',
      description:
          'Visão gerencial: dashboards, gestão de equipe, inventário, eventos e muito mais.',
      icon: '📋',
      iconBackgroundColor: Colors.orange[100]!,
      buttonColor: const Color(0xFF8B7355), // Coordinator secondary color
      features: const [
        _FeatureItem(icon: Icons.dashboard, label: 'Painel gerencial com KPIs'),
        _FeatureItem(
          icon: Icons.check_box,
          label: 'Gestão de tarefas da equipe',
        ),
        _FeatureItem(
          icon: Icons.calendar_month,
          label: 'Calendário de eventos e mutirões',
        ),
        _FeatureItem(icon: Icons.inventory_2, label: 'Controle de inventário'),
        _FeatureItem(icon: Icons.group, label: 'Histórico de voluntários'),
        _FeatureItem(icon: Icons.grass, label: 'Fluxo botânico da horta'),
        _FeatureItem(icon: Icons.repeat, label: 'Atividades recorrentes'),
        _FeatureItem(
          icon: Icons.notifications,
          label: 'Central de notificações',
        ),
      ],
      onTap: () => _onSelect(context, UserRole.coordinator),
    );
  }
}

class _FeatureItem {
  final IconData icon;
  final String label;

  const _FeatureItem({required this.icon, required this.label});
}

class _ProfileCard extends StatelessWidget {
  final String title;
  final String description;
  final String icon;
  final Color iconBackgroundColor;
  final Color buttonColor;
  final List<_FeatureItem> features;
  final VoidCallback onTap;

  const _ProfileCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.iconBackgroundColor,
    required this.buttonColor,
    required this.features,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.colorScheme.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: iconBackgroundColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      icon,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            ...features.map(
              (f) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  children: [
                    Icon(f.icon, size: 16, color: buttonColor),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        f.label,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: onTap,
                  style: FilledButton.styleFrom(
                    backgroundColor: buttonColor,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text('Entrar como $title'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
