import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';

class LocationBulkDuplicateSheet extends ConsumerStatefulWidget {
  const LocationBulkDuplicateSheet({
    super.key,
    required this.count,
    required this.onSubmit,
  });

  final int count;
  final void Function(ItemDuplicateRequest) onSubmit;

  @override
  ConsumerState<LocationBulkDuplicateSheet> createState() =>
      _LocationBulkDuplicateSheetState();
}

class _LocationBulkDuplicateSheetState
    extends ConsumerState<LocationBulkDuplicateSheet> {
  TextEditingController? _suffix;

  @override
  void dispose() {
    _suffix?.dispose();
    super.dispose();
  }

  TextEditingController _ensureSuffix(AppLocalizations l10n) => _suffix ??=
      TextEditingController(text: l10n.locationBulkDuplicateDefaultSuffix);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final suffix = _ensureSuffix(l10n);
    final viewInsets = MediaQuery.viewInsetsOf(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.locationBulkDuplicateTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              key: const Key('suffixField'),
              controller: suffix,
              decoration: InputDecoration(
                labelText: l10n.locationBulkDuplicateSuffixLabel,
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton(
              key: const Key('applyButton'),
              onPressed: () => widget.onSubmit(
                ItemDuplicateRequest(
                  nameSuffix: suffix.text.isEmpty ? null : suffix.text,
                ),
              ),
              child: Text(l10n.locationBulkDuplicateApply(widget.count)),
            ),
          ],
        ),
      ),
    );
  }
}
