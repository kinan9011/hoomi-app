// Compact localized status pill for AI suggestion/proposal/batch/audit rows.
// A glass [HPill]; the label never wraps (single line, ellipsis).

import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'wardrobe_ai_labels.dart';

class WardrobeAiStatusChip extends StatelessWidget {
  const WardrobeAiStatusChip({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tone = switch (status) {
      'accepted' || 'succeeded' => HTone.ok,
      'rejected' || 'failed' => HTone.danger,
      'unavailable' || 'suppressed' => HTone.info,
      _ => HTone.warn,
    };
    return HPill(label: wardrobeAiStatusLabel(l10n, status), tone: tone);
  }
}
