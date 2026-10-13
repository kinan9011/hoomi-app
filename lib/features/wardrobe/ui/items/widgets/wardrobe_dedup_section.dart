// Duplicate check for one item (dedup.md). `POST /dedup/compare` matches on
// the identity keys the caller supplies (barcode, product code, product
// link); when none are given the backend uses the item's own stored EAN/SKU
// and import URL (WR12), so every field is optional. Owners can dismiss a
// match and open the perceptual-matching settings.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/routing/app_router.dart';
import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/inline_error_banner.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_dedup_controller.dart';
import '../../../models/wardrobe_secondary_models.dart';
import 'wardrobe_dedup_settings_sheet.dart';
import 'wardrobe_section_card.dart';

class WardrobeDedupSection extends ConsumerStatefulWidget {
  const WardrobeDedupSection({
    required this.itemId,
    required this.isOwner,
    super.key,
  });

  final String itemId;
  final bool isOwner;

  @override
  ConsumerState<WardrobeDedupSection> createState() =>
      _WardrobeDedupSectionState();
}

class _WardrobeDedupSectionState extends ConsumerState<WardrobeDedupSection> {
  final _barcodeCtrl = TextEditingController();
  final _productCodeCtrl = TextEditingController();
  final _urlCtrl = TextEditingController();

  @override
  void dispose() {
    _barcodeCtrl.dispose();
    _productCodeCtrl.dispose();
    _urlCtrl.dispose();
    super.dispose();
  }

  WardrobeDedupController get _controller =>
      ref.read(wardrobeDedupCompareControllerProvider(widget.itemId).notifier);

  /// Empty fields are fine: the backend then checks the item's own keys.
  void _check() {
    FocusManager.instance.primaryFocus?.unfocus();
    _controller.compare(
      barcode: _barcodeCtrl.text.trim(),
      productCode: _productCodeCtrl.text.trim(),
      url: _urlCtrl.text.trim(),
    );
  }

  Future<void> _dismiss(WardrobeDedupMatch match) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await _controller.dismissMatch(
      candidateItemId: match.candidateId,
      signalKind: match.signalKind,
    );
    if (!ok && mounted) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.wardrobeDedupDismissError)));
    }
  }

  void _openSettings() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 640),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => const WardrobeDedupSettingsSheet(),
    );
  }

  String _keyLabel(AppLocalizations l10n, String key) => switch (key) {
    'barcode' => l10n.wardrobeDedupBarcodeLabel,
    'product_code' => l10n.wardrobeDedupProductCodeLabel,
    'url' => l10n.wardrobeDedupUrlLabel,
    _ => key,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final state = ref.watch(
      wardrobeDedupCompareControllerProvider(widget.itemId),
    );
    final loading = state.status == WardrobeDedupCompareStatus.loading;

    return WardrobeSectionCard(
      title: l10n.wardrobeDedupHeading,
      icon: Icons.copy_all_outlined,
      trailing: widget.isOwner
          ? IconButton(
              tooltip: l10n.wardrobeDedupSettingsHeading,
              icon: const Icon(Icons.tune_outlined),
              onPressed: _openSettings,
            )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.wardrobeDedupIntro,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkSoft),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            key: const ValueKey('wardrobeDedupBarcode'),
            controller: _barcodeCtrl,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: l10n.wardrobeDedupBarcodeLabel,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _productCodeCtrl,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: l10n.wardrobeDedupProductCodeLabel,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _urlCtrl,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _check(),
            decoration: InputDecoration(labelText: l10n.wardrobeDedupUrlLabel),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FilledButton.tonalIcon(
              icon: loading
                  ? const SizedBox.square(
                      dimension: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.search, size: 18),
              label: Text(l10n.wardrobeDedupCheckAction),
              onPressed: loading ? null : _check,
            ),
          ),
          if (state.status == WardrobeDedupCompareStatus.failure) ...[
            const SizedBox(height: HoomiSpacing.sm),
            HoomiInlineErrorBanner(
              message: l10n.wardrobeDedupCompareError,
              retryLabel: l10n.retry,
              onRetry: _check,
            ),
          ] else if (state.status == WardrobeDedupCompareStatus.empty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 18,
                  color: colors.success,
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(child: Text(l10n.wardrobeDedupNoMatches)),
              ],
            ),
          ] else if (state.status == WardrobeDedupCompareStatus.loaded) ...[
            const SizedBox(height: HoomiSpacing.sm),
            for (final match in state.matches)
              _MatchTile(
                match: match,
                matchedOn: match.evidence
                    .map((e) => _keyLabel(l10n, e.key))
                    .toSet()
                    .join(', '),
                isOwner: widget.isOwner,
                onOpen: () => context.push(
                  Routes.wardrobeItemDetail_(id: match.candidateId),
                ),
                onDismiss: () => _dismiss(match),
              ),
          ],
        ],
      ),
    );
  }
}

class _MatchTile extends StatelessWidget {
  const _MatchTile({
    required this.match,
    required this.matchedOn,
    required this.isOwner,
    required this.onOpen,
    required this.onDismiss,
  });

  final WardrobeDedupMatch match;
  final String matchedOn;
  final bool isOwner;
  final VoidCallback onOpen;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
      child: Material(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.wardrobeDedupMatchFound(match.candidateName),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (matchedOn.isNotEmpty)
                  Text(
                    l10n.wardrobeDedupMatchedOn(matchedOn),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
                const SizedBox(height: HoomiSpacing.xs),
                Wrap(
                  spacing: HoomiSpacing.xs,
                  runSpacing: HoomiSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (match.signalKind == WardrobeDedupSignalKind.exact)
                      Chip(
                        label: Text(l10n.wardrobeDedupExactBadge),
                        visualDensity: VisualDensity.compact,
                      ),
                    if (match.isDismissed)
                      Chip(
                        label: Text(l10n.wardrobeDedupDismissedBadge),
                        visualDensity: VisualDensity.compact,
                      )
                    else if (isOwner)
                      TextButton(
                        onPressed: onDismiss,
                        child: Text(l10n.wardrobeDedupDismissAction),
                      ),
                    TextButton(
                      onPressed: onOpen,
                      child: Text(l10n.wardrobeDedupOpenItem),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
