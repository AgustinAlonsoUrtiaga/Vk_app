import 'package:flutter/material.dart';

/// Badge refinado para estado "Listo para rellenar" / "Listo".
class KellerBadge extends StatelessWidget {
  const KellerBadge({
    super.key,
    required this.label,
    this.variant = KellerBadgeVariant.ready,
  });

  final String label;
  final KellerBadgeVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final (bg, fg) = switch (variant) {
      KellerBadgeVariant.ready => (
          colorScheme.primaryContainer.withValues(alpha: 0.7),
          colorScheme.onPrimaryContainer,
        ),
      KellerBadgeVariant.neutral => (
          colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
          colorScheme.onSurfaceVariant,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: fg.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
          color: fg,
        ),
      ),
    );
  }
}

enum KellerBadgeVariant { ready, neutral }
