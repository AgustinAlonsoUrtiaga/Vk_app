import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/keller_item.dart';
import '../theme/app_theme.dart';
import 'keller_badge.dart';
import 'premium_card.dart';

/// Card con urgencia (color según sold/qty) y acciones: + Venta, Eliminar, opcional Rellenado.
class KellerItemCard extends StatelessWidget {
  const KellerItemCard({
    super.key,
    required this.item,
    required this.onVenta,
    required this.onEliminar,
    this.onRellenado,
    this.isMarkingRellenado = false,
  });

  final KellerItem item;
  final VoidCallback onVenta;
  final VoidCallback onEliminar;
  final VoidCallback? onRellenado;
  final bool isMarkingRellenado;

  static Color _urgencyColor(UrgencyLevel level, ColorScheme scheme) {
    switch (level) {
      case UrgencyLevel.urgent:
        return const Color(0xFFE53935);
      case UrgencyLevel.soon:
        return const Color(0xFFFFB300);
      case UrgencyLevel.ok:
        return AppTheme.viktualienGreen;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isRefill = item.isRefillReady;
    final urgency = item.urgencyLevel;
    final accentColor = _urgencyColor(urgency, theme.colorScheme);

    return PremiumCard(
      padding: EdgeInsets.zero,
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              color: accentColor,
              width: 4,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                  if (isRefill)
                    KellerBadge(
                      label: l10n.readyBadge,
                      variant: KellerBadgeVariant.ready,
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                item.ean,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontFeatures: [FontFeature.tabularFigures()],
                  color: theme.colorScheme.outline,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    '${l10n.kellerLabel} ${item.qtyKeller}',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(width: 16),
                  Text(
                    '${l10n.vendidosLabel} ${item.soldCount}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  FilledButton.tonalIcon(
                    onPressed: onVenta,
                    icon: const Icon(Icons.add_rounded, size: 20),
                    label: Text(l10n.addSale),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton.outlined(
                    onPressed: onEliminar,
                    tooltip: l10n.deleteButton,
                    icon: Icon(
                      Icons.delete_outline_rounded,
                      size: 20,
                      color: theme.colorScheme.error,
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.error,
                      side: BorderSide(
                        color: theme.colorScheme.error.withValues(alpha: 0.6),
                      ),
                    ),
                  ),
                  if (onRellenado != null && isRefill) ...[
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        onPressed: isMarkingRellenado ? null : onRellenado,
                        style: FilledButton.styleFrom(
                          backgroundColor: accentColor,
                          minimumSize: const Size(0, 44),
                        ),
                        child: isMarkingRellenado
                            ? SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: theme.colorScheme.onPrimary,
                                ),
                              )
                            : Text(
                                l10n.buttonRefilled.replaceAll('✅ ', '').trim(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
