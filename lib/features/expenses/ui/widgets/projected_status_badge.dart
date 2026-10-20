import 'package:flutter/material.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Phase 24 (v2.3) — color-blind-safe projected-status badge.
///
/// Resolves `behind` / `on_track` / `ahead` to a text label + icon, never
/// relying on colour alone (per v2.3 handoff §4.6 accessibility note). Drawn
/// as a glass [HPill] (danger / info / ok tone).
class ProjectedStatusBadge extends StatelessWidget {
  const ProjectedStatusBadge({super.key, required this.status});

  /// Wire value: `behind`, `on_track`, or `ahead` (case-sensitive).
  final String status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final (label, icon, tone) = switch (status) {
      'behind' => (
        l10n.expensesEnvelopeForecastBehind,
        Icons.trending_down,
        HTone.danger,
      ),
      'ahead' => (
        l10n.expensesEnvelopeForecastAhead,
        Icons.trending_up,
        HTone.ok,
      ),
      _ => (
        l10n.expensesEnvelopeForecastOnTrack,
        Icons.trending_flat,
        HTone.info,
      ),
    };

    return HPill(label: label, icon: icon, tone: tone);
  }
}
