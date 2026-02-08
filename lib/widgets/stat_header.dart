import 'package:flutter/material.dart';

/// Header de estadísticas: números grandes, labels sutiles.
class StatHeader extends StatelessWidget {
  const StatHeader({
    super.key,
    required this.stats,
  });

  final List<StatHeaderItem> stats;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: stats
            .map(
              (s) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    s.value,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s.label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.outline,
                      letterSpacing: 0.1,
                    ),
                  ),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}

class StatHeaderItem {
  const StatHeaderItem({required this.label, required this.value});
  final String label;
  final String value;
}
