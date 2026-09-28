// Style profile card (Wave 5) — owner-only deterministic wardrobe
// aggregation (`GET/POST /style-profile(/recompute)`), shown above the
// Reports tabs. `profile` is a raw map (its shape was never contract-frozen
// beyond `counts.by_category`/`by_color`, `unused_30d`/`90d`), so every read
// here is defensive.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/hoomi_card.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/wardrobe_items_repository.dart';
import '../../../models/wardrobe_core_models.dart';
import '../../items/wardrobe_item_format.dart';

enum _StyleProfileStatus { loading, loaded, failure }

class WardrobeStyleProfileCard extends ConsumerStatefulWidget {
  const WardrobeStyleProfileCard({super.key});

  @override
  ConsumerState<WardrobeStyleProfileCard> createState() =>
      _WardrobeStyleProfileCardState();
}

class _WardrobeStyleProfileCardState
    extends ConsumerState<WardrobeStyleProfileCard> {
  _StyleProfileStatus _status = _StyleProfileStatus.loading;
  WardrobeStyleProfileResponse? _profile;
  bool _recomputing = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _status = _StyleProfileStatus.loading);
    try {
      final response = await ref
          .read(wardrobeItemsRepositoryProvider)
          .fetchStyleProfile();
      if (!mounted) return;
      setState(() {
        _profile = response;
        _status = _StyleProfileStatus.loaded;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _status = _StyleProfileStatus.failure);
    }
  }

  Future<void> _recompute() async {
    setState(() => _recomputing = true);
    try {
      // The backend has a 30s cooldown that just returns the cached
      // profile with a plain 200 — no special handling needed here.
      final response = await ref
          .read(wardrobeItemsRepositoryProvider)
          .recomputeStyleProfile();
      if (!mounted) return;
      setState(() {
        _profile = response;
        _status = _StyleProfileStatus.loaded;
      });
    } catch (_) {
      // Non-fatal — the existing profile (if any) stays on screen.
    } finally {
      if (mounted) setState(() => _recomputing = false);
    }
  }

  List<MapEntry<String, num>> _topN(
    Map<String, dynamic> profile,
    String key,
    int n,
  ) {
    final counts = profile['counts'];
    if (counts is! Map) return const [];
    final bucket = counts[key];
    if (bucket is! Map) return const [];
    final entries =
        bucket.entries
            .where((e) => e.value is num)
            .map((e) => MapEntry(e.key.toString(), e.value as num))
            .toList()
          ..sort((a, b) => b.value.compareTo(a.value));
    return entries.take(n).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return HoomiCard(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome_outlined, size: 20),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    l10n.wardrobeStyleProfileHeading,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (_status == _StyleProfileStatus.loaded)
                  TextButton(
                    onPressed: _recomputing ? null : _recompute,
                    child: _recomputing
                        ? const SizedBox.square(
                            dimension: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.wardrobeStyleProfileRecomputeAction),
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            switch (_status) {
              _StyleProfileStatus.loading => const Padding(
                padding: EdgeInsets.all(HoomiSpacing.md),
                child: LoadingView(),
              ),
              _StyleProfileStatus.failure => Text(
                l10n.wardrobeStyleProfileLoadError,
                style: TextStyle(color: colors.danger),
              ),
              _StyleProfileStatus.loaded => _buildLoaded(context, l10n, colors),
            },
          ],
        ),
      ),
    );
  }

  Widget _buildLoaded(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    final profile = _profile!;
    if (profile.empty) {
      return Text(l10n.wardrobeStyleProfileEmpty);
    }

    final theme = Theme.of(context);
    final display = profile.display;
    final topCategories = _topN(profile.profile, 'by_category', 3);
    final topColors = _topN(profile.profile, 'by_color', 3);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (display != null)
          Text(
            l10n.wardrobeStyleProfileTotalItems(display.totalItems),
            style: theme.textTheme.bodyMedium,
          ),
        if (topCategories.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.wardrobeStyleProfileTopCategoriesLabel,
            style: theme.textTheme.labelMedium,
          ),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              for (final entry in topCategories)
                Chip(
                  label: Text(
                    '${formatWardrobeEnumValue(entry.key)} (${entry.value})',
                  ),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ],
        if (topColors.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.wardrobeStyleProfileTopColorsLabel,
            style: theme.textTheme.labelMedium,
          ),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              for (final entry in topColors)
                Chip(
                  label: Text(
                    '${formatWardrobeEnumValue(entry.key)} (${entry.value})',
                  ),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ],
        if (display != null && display.unused30d.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.wardrobeStyleProfileUnused30dLabel(display.unused30d.length),
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkSoft),
          ),
        ],
        if (display != null && display.unused90d.isNotEmpty) ...[
          Text(
            l10n.wardrobeStyleProfileUnused90dLabel(display.unused90d.length),
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkSoft),
          ),
        ],
      ],
    );
  }
}
