import 'package:flutter/material.dart';

import 'keller_store_scope.dart';
import 'screens/keller_manage_screen.dart';
import 'screens/refill_now_screen.dart';
import 'theme/app_theme.dart';

/// Shell de la app: AppBar, navegación (Rail / Bottom) y body.
class KellerApp extends StatelessWidget {
  const KellerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Keller Refill',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const _AppShell(),
    );
  }
}

class _AppShell extends StatefulWidget {
  const _AppShell();

  @override
  State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  int _selectedIndex = 0;

  static final _destinations = [
    (icon: Icons.inventory_2_outlined, selectedIcon: Icons.inventory_2, label: 'Rellenar ahora'),
    (icon: Icons.view_list_outlined, selectedIcon: Icons.view_list, label: 'Keller (Gestionar)'),
  ];

  @override
  Widget build(BuildContext context) {
    final store = KellerStoreScope.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keller Refill'),
        actions: [
          Chip(
            avatar: Icon(
              Icons.info_outline,
              size: 18,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            label: const Text('Modo Demo (sin Supabase)'),
            side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: () {
              store.refreshMocks();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Datos mock actualizados'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            icon: const Icon(Icons.refresh),
            tooltip: 'Refrescar mocks',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Row(
        children: [
          if (isWide) _buildRail(context),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: _selectedIndex == 0
                  ? RefillNowScreen(key: const ValueKey('refill'), store: store)
                  : KellerManageScreen(key: const ValueKey('keller'), store: store),
            ),
          ),
        ],
      ),
      bottomNavigationBar: isWide ? null : _buildBottomNav(context),
    );
  }

  Widget _buildRail(BuildContext context) {
    return NavigationRail(
      extended: MediaQuery.sizeOf(context).width >= 1100,
      selectedIndex: _selectedIndex,
      onDestinationSelected: (index) => setState(() => _selectedIndex = index),
      destinations: _destinations
          .map(
            (d) => NavigationRailDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.selectedIcon),
              label: Text(d.label),
            ),
          )
          .toList(),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return NavigationBar(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (index) => setState(() => _selectedIndex = index),
      destinations: _destinations
          .map(
            (d) => NavigationDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.selectedIcon),
              label: d.label,
            ),
          )
          .toList(),
    );
  }
}
