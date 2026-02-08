import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/keller_item.dart';
import '../state/keller_store.dart';
import '../widgets/empty_state.dart';
import '../widgets/refill_card.dart';
import '../widgets/confirm_dialog.dart';

/// Pantalla "Rellenar ahora": solo ítems listos (soldCount >= qtyKeller).
class RefillNowScreen extends StatefulWidget {
  const RefillNowScreen({super.key, required this.store});

  final KellerStore store;

  @override
  State<RefillNowScreen> createState() => _RefillNowScreenState();
}

class _RefillNowScreenState extends State<RefillNowScreen> {
  String? _markingEan;

  List<KellerItem> get _list => widget.store.refillNow;

  Future<void> _onRellenado(KellerItem item) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await ConfirmDialog.show(
      context,
      title: l10n.confirmRefillTitle,
      message: l10n.confirmRefillMessage(item.name),
      confirmLabel: l10n.yesRefill,
      cancelLabel: l10n.cancel,
      isDestructive: true,
    );
    if (confirmed != true) return;
    setState(() => _markingEan = item.ean);
    try {
      await widget.store.removeItem(item.ean);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.markedAsRefilled),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (_) {
      if (!mounted) return;
      final theme = Theme.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.errorGeneric,
            style: TextStyle(color: theme.colorScheme.onError, fontSize: 14),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: theme.colorScheme.error,
        ),
      );
    }
    setState(() => _markingEan = null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        if (widget.store.isLoading && widget.store.kellerItems.isEmpty) {
          return const _LoadingPlaceholder();
        }
        if (widget.store.errorMessage != null &&
            widget.store.kellerItems.isEmpty) {
          return _ErrorState(
            message: widget.store.errorMessage!,
            l10n: l10n,
            onRetry: () => widget.store.refresh(),
          );
        }
        final list = _list;
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 320),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.02),
                  end: Offset.zero,
                ).animate(CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeOutCubic,
                )),
                child: child,
              ),
            );
          },
          child: list.isEmpty
              ? EmptyState(
                  key: const ValueKey('empty'),
                  icon: Icons.inventory_2_outlined,
                  message: l10n.noProductsToRefill,
                  submessage: l10n.noProductsToRefillSub,
                )
              : CustomScrollView(
                  key: ValueKey('list-${list.length}'),
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.all(20),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final item = list[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: RefillCard(
                                item: item,
                                onRellenado: () => _onRellenado(item),
                                isLoading: _markingEan == item.ean,
                              ),
                            );
                          },
                          childCount: list.length,
                        ),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}

class _LoadingPlaceholder extends StatefulWidget {
  const _LoadingPlaceholder();

  @override
  State<_LoadingPlaceholder> createState() => _LoadingPlaceholderState();
}

class _LoadingPlaceholderState extends State<_LoadingPlaceholder>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.4, end: 0.7).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Opacity(
            opacity: _animation.value,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                  strokeWidth: 2,
                  color: theme.colorScheme.primary.withValues(alpha: 0.8),
                ),
                const SizedBox(height: 16),
                Text(
                  'Cargando…',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({
    required this.message,
    required this.l10n,
    required this.onRetry,
  });

  final String message;
  final AppLocalizations l10n;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 48,
              color: theme.colorScheme.outline.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.errorLoading,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 20),
              label: Text(l10n.refresh),
            ),
          ],
        ),
      ),
    );
  }
}
