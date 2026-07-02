import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CoordinatorShell extends StatelessWidget {
  const CoordinatorShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTap(BuildContext context, int index) {
    if (index == 4) {
      // 5th tab is "Mais" (More)
      _showMoreBottomSheet(context);
      return;
    }

    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  void _showMoreBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.inventory_2),
              title: const Text('Inventário'),
              onTap: () {
                Navigator.pop(context);
                context.go('/coordinator/inventory');
              },
            ),
            ListTile(
              leading: const Icon(Icons.repeat),
              title: const Text('Recorrentes'),
              onTap: () {
                Navigator.pop(context);
                context.go('/coordinator/recurring');
              },
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Voluntários'),
              onTap: () {
                Navigator.pop(context);
                context.go('/coordinator/volunteers');
              },
            ),
            ListTile(
              leading: const Icon(Icons.grass),
              title: const Text('Botânico'),
              onTap: () {
                Navigator.pop(context);
                context.go('/coordinator/botanical');
              },
            ),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text('Alertas'),
              onTap: () {
                Navigator.pop(context);
                context.go('/coordinator/notifications');
              },
            ),
            ListTile(
              leading: const Icon(Icons.manage_accounts),
              title: const Text('Usuários'),
              onTap: () {
                Navigator.pop(context);
                context.go('/coordinator/users');
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => _onTap(context, index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Resumo',
          ),
          NavigationDestination(
            icon: Icon(Icons.check_box_outlined),
            selectedIcon: Icon(Icons.check_box),
            label: 'Tarefas',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today),
            label: 'Eventos',
          ),
          NavigationDestination(
            icon: Icon(Icons.forum_outlined),
            selectedIcon: Icon(Icons.forum),
            label: 'Chat',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu),
            label: 'Mais',
          ),
        ],
      ),
    );
  }
}
