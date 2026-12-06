import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/location_detail_controller.dart';

/// Modal progress for per-item bulk runs. Closes itself once the controller
/// clears `bulkProgress`, so the non-dismissible barrier can never get stuck.
class LocationBulkProgressDialog extends ConsumerWidget {
  const LocationBulkProgressDialog({super.key, required this.locationId});

  final String locationId;

  /// Shows the dialog; it pops itself when the run ends.
  static Future<void> show(BuildContext context, {required String locationId}) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => LocationBulkProgressDialog(locationId: locationId),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final provider = locationDetailControllerProvider(locationId);
    final progress = ref.watch(provider.select((s) => s.bulkProgress));

    ref.listen<bool>(provider.select((s) => s.bulkProgress == null), (
      _,
      finished,
    ) {
      if (!finished) return;
      final route = ModalRoute.of(context);
      if (route != null && route.isCurrent) Navigator.of(context).pop();
    });

    if (progress == null) return const SizedBox.shrink();
    final value = progress.total == 0 ? null : progress.done / progress.total;
    final cancelling = progress.status == BulkProgressStatus.cancelling;

    return PopScope(
      canPop: false,
      child: AlertDialog(
        scrollable: true,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              liveRegion: true,
              child: Text(
                l10n.locationBulkProgressLabel(progress.done, progress.total),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            LinearProgressIndicator(value: value),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              progress.currentLabel,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: cancelling
                ? null
                : () => ref.read(provider.notifier).cancelBulkProgress(),
            child: Text(l10n.locationBulkCancel),
          ),
        ],
      ),
    );
  }
}
