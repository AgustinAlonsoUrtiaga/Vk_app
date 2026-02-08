import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/keller_item.dart';
import '../theme/app_theme.dart';
import 'keller_badge.dart';
import 'premium_card.dart';

/// Card premium para un ítem en "Rellenar ahora": jerarquía clara, progress minimal, CTA sobrio.
class RefillCard extends StatelessWidget {
  const RefillCard({
    super.key,
    required this.item,
    required this.onRellenado,
    this.isLoading = false,
  });

  final KellerItem item;
  final VoidCallback onRellenado;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final progress = item.qtyKeller > 0 ? item.soldCount / item.qtyKeller : 1.0;

    return PremiumCard(
      padding: EdgeInsets.zero,
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            left: BorderSide(
              color: Color(0xFFE53935),
              width: 4,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            item.name,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.ean,
            style: theme.textTheme.bodySmall?.copyWith(
              fontFeatures: [FontFeature.tabularFigures()],
              color: theme.colorScheme.outline,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.vendidosKeller(item.soldCount, item.qtyKeller),
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 6,
              backgroundColor: theme.colorScheme.surfaceContainerHighest,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFE53935)),
            ),
          ),
          const SizedBox(height: 14),
          KellerBadge(
            label: l10n.readyToRefill,
            variant: KellerBadgeVariant.ready,
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: isLoading ? null : onRellenado,
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              backgroundColor: AppTheme.viktualienGreenDark,
            ),
            child: isLoading
                ? SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: theme.colorScheme.onPrimary,
                    ),
                  )
                : Text(
                    l10n.buttonRefilled.replaceAll('✅ ', '').trim(),
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
          ),
        ],
      ),
        ),
      ),
    );
  }
}
