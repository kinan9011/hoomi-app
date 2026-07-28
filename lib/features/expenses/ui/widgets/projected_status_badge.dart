import 'package:flutter/material.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Phase 24 (v2.3) — color-blind-safe projected-status badge.
///
/// Resolves `behind` / `on_track` / `ahead` to a text label + icon, never
/// relying on colour alone (per v2.3 handoff §4.6 accessibility note).
class ProjectedStatusBadge extends StatelessWidget {
  const ProjectedStatusBadge({super.key, required this.status});

  /// Wire value: `behind`, `on_track`, or `ahead` (case-sensitive).
  final String status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final (label, icon, tint) = switch (status) {
      'behind' => (
          l10n.expensesEnvelopeForecastBehind,
          Icons.trending_down,
          theme.colorScheme.error,
        ),
      'ahead' => (
          l10n.expensesEnvelopeForecastAhead,
          Icons.trending_up,
          Colors.green.shade700,
        ),
      _ => (
          l10n.expensesEnvelopeForecastOnTrack,
          Icons.trending_flat,
          theme.colorScheme.primary,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tint, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: tint, size: 16),
          const SizedBox(width: 6),
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: tint,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
