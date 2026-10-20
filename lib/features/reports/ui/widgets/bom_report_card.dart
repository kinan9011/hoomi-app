import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../controllers/bom_report_controller.dart';
import 'report_card.dart';

/// Bill of Materials: one-tap CSV export of every item.
class BomReportCard extends ConsumerWidget {
  const BomReportCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(bomReportControllerProvider);
    final error = state.error;
    final cachedAt = state.cachedCopySavedAt;

    return ReportCard(
      icon: Icons.list_alt_outlined,
      title: l10n.reportsBomTitle,
      description: l10n.reportsBomDescription,
      actionLabel: l10n.reportsBomDownload,
      busyLabel: l10n.reportsBomDownloading,
      actionIcon: Icons.download_rounded,
      busy: state.isLoading,
      onAction: (origin) => ref
          .read(bomReportControllerProvider.notifier)
          .download(shareOrigin: origin),
      errorText: error == null ? null : reportErrorMessage(l10n, error),
      noticeText: cachedAt == null
          ? null
          : reportCachedCopyNotice(context, l10n, cachedAt),
    );
  }
}
