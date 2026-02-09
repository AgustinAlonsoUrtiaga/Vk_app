import 'package:flutter/material.dart';

import 'keller_store_scope.dart';
import 'l10n/app_localizations.dart';
import 'screens/keller_manage_screen.dart';
import 'screens/refill_now_screen.dart';
import 'theme/app_theme.dart';

/// Shell de la app: AppBar premium, navegación (Rail / Bottom) y body.
class KellerApp extends StatefulWidget {
  const KellerApp({super.key, this.hasSupabaseCredentials = true});

  final bool hasSupabaseCredentials;

  @override
  State<KellerApp> createState() => _KellerAppState();
}

class _KellerAppState extends State<KellerApp> {
  Locale _locale = const Locale('de');

  void _toggleLocale() {
    setState(() => _locale = _locale.languageCode == 'de'
        ? const Locale('en')
        : const Locale('de'));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Viktualienmarkt Keller',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: _locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: const [Locale('de'), Locale('en')],
      home: _AppShell(
        locale: _locale,
        onToggleLocale: _toggleLocale,
        hasSupabaseCredentials: widget.hasSupabaseCredentials,
      ),
    );
  }
}

class _AppShell extends StatefulWidget {
  const _AppShell({
    required this.locale,
    required this.onToggleLocale,
    this.hasSupabaseCredentials = true,
  });

  final Locale locale;
  final VoidCallback onToggleLocale;
  final bool hasSupabaseCredentials;

  @override
  State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final store = KellerStoreScope.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 900;
    final l10n = AppLocalizations.of(context);
    if (l10n == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final destinations = [
      (icon: Icons.inventory_2_outlined, selectedIcon: Icons.inventory_2, label: l10n.refillNow),
      (icon: Icons.view_list_outlined, selectedIcon: Icons.view_list, label: l10n.kellerManage),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 36,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const SizedBox.shrink(),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Viktualienmarkt',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                Text(
                  'Keller Refill · ${l10n.appSubtitle}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          if (!widget.hasSupabaseCredentials)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.errorContainer.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Text(
                    'Sin Supabase',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ),
            ),
          IconButton(
            onPressed: widget.onToggleLocale,
            icon: Text(
              widget.locale.languageCode == 'de' ? 'EN' : 'DE',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
            tooltip: widget.locale.languageCode == 'de' ? l10n.languageEn : l10n.languageDe,
          ),
          IconButton(
            onPressed: store.isLoading
                ? null
                : () async {
                    await store.refresh();
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.dataRefreshed),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
            icon: const Icon(Icons.refresh_rounded, size: 22),
            tooltip: l10n.refreshTooltip,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Row(
        children: [
          if (isWide) _buildRail(context, destinations),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              child: _selectedIndex == 0
                  ? RefillNowScreen(key: const ValueKey('refill'), store: store)
                  : KellerManageScreen(key: const ValueKey('keller'), store: store),
            ),
          ),
        ],
      ),
      bottomNavigationBar: isWide ? null : _buildBottomNav(context, destinations),
    );
  }

  Widget _buildRail(BuildContext context, List<({IconData icon, IconData selectedIcon, String label})> destinations) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          right: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
          ),
        ),
      ),
      child: NavigationRail(
        extended: MediaQuery.sizeOf(context).width >= 1100,
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        backgroundColor: Colors.transparent,
        selectedIconTheme: IconThemeData(color: theme.colorScheme.primary, size: 24),
        unselectedIconTheme: IconThemeData(
          color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.8),
          size: 24,
        ),
        destinations: destinations
            .asMap()
            .entries
            .map(
              (e) => NavigationRailDestination(
                icon: Icon(e.value.icon),
                selectedIcon: Icon(e.value.selectedIcon),
                label: Text(e.value.label),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context, List<({IconData icon, IconData selectedIcon, String label})> destinations) {
    return NavigationBar(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (index) => setState(() => _selectedIndex = index),
      elevation: 0,
      destinations: destinations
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
