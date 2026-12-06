// Style profile card (Wave 5) — owner-only deterministic wardrobe
// aggregation (`GET/POST /style-profile(/recompute)`), shown at the top of
// each Reports tab (inside the scroll view, so it never squeezes the list). `profile` is a raw map (its shape was never contract-frozen
// beyond `counts.by_category`/`by_color`, `unused_30d`/`90d`), so every read
// here is defensive.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_glass.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../_shared/module_definitions.dart';
import '../../../data/wardrobe_items_repository.dart';
import '../../../models/wardrobe_core_models.dart';
import '../../items/wardrobe_item_format.dart';

/// The owner's style profile, shared by every Reports tab (the card is
/// shown at the top of each tab, so it must not refetch per tab).
final wardrobeStyleProfileProvider =
    AsyncNotifierProvider.autoDispose<
      WardrobeStyleProfileNotifier,
      WardrobeStyleProfileResponse
    >(WardrobeStyleProfileNotifier.new);

class WardrobeStyleProfileNotifier
    extends AutoDisposeAsyncNotifier<WardrobeStyleProfileResponse> {
  @override
  Future<WardrobeStyleProfileResponse> build() =>
      ref.watch(wardrobeItemsRepositoryProvider).fetchStyleProfile();

  /// Rebuilds the profile on the server. Returns false on failure; the
  /// current profile then stays on screen. The backend has a 30s cooldown
  /// that just returns the cached profile with a plain 200.
  Future<bool> recompute() async {
    try {
      final response = await ref
          .read(wardrobeItemsRepositoryProvider)
          .recomputeStyleProfile();
      state = AsyncData(response);
      return true;
    } catch (_) {
      return false;
    }
  }
}

class WardrobeStyleProfileCard extends ConsumerStatefulWidget {
  const WardrobeStyleProfileCard({super.key});

  @override
  ConsumerState<WardrobeStyleProfileCard> createState() =>
      _WardrobeStyleProfileCardState();
}

class _WardrobeStyleProfileCardState
    extends ConsumerState<WardrobeStyleProfileCard> {
  bool _recomputing = false;

  Future<void> _recompute() async {
    setState(() => _recomputing = true);
    final ok = await ref
        .read(wardrobeStyleProfileProvider.notifier)
        .recompute();
    if (!mounted) return;
    setState(() => _recomputing = false);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.wardrobeStyleProfileRecomputeError,
          ),
        ),
      );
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
    final g = context.glass;
    final profile = ref.watch(wardrobeStyleProfileProvider);

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              HThumb(
                icon: Icons.auto_awesome_rounded,
                hue: HoomiModule.wardrobe.hue,
                size: 40,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    l10n.wardrobeStyleProfileHeading,
                    style: hText(context, 17, weight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          profile.when(
            skipLoadingOnRefresh: true,
            skipLoadingOnReload: true,
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: LoadingView(),
            ),
            error: (_, _) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.wardrobeStyleProfileLoadError,
                  style: hText(context, 14.5, color: g.danger.fg),
                ),
                const SizedBox(height: 8),
                HButton.glass(
                  icon: Icons.refresh_rounded,
                  label: l10n.retry,
                  onPressed: () => ref.invalidate(wardrobeStyleProfileProvider),
                ),
              ],
            ),
            data: (data) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildLoaded(context, l10n, data),
                const SizedBox(height: 12),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: HButton.glass(
                    icon: Icons.refresh_rounded,
                    label: l10n.wardrobeStyleProfileRecomputeAction,
                    loading: _recomputing,
                    onPressed: _recompute,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoaded(
    BuildContext context,
    AppLocalizations l10n,
    WardrobeStyleProfileResponse profile,
  ) {
    if (profile.empty) {
      return Text(l10n.wardrobeStyleProfileEmpty);
    }

    final g = context.glass;
    final display = profile.display;
    final topCategories = _topN(profile.profile, 'by_category', 3);
    final topColors = _topN(profile.profile, 'by_color', 3);

    Widget group(String label, List<MapEntry<String, num>> entries) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 14, bottom: 8),
          child: Text(
            label,
            style: hText(
              context,
              13,
              weight: FontWeight.w700,
              color: g.inkSoft,
            ),
          ),
        ),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final entry in entries)
              HPill(
                label: '${formatWardrobeEnumValue(entry.key)} (${entry.value})',
              ),
          ],
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (display != null)
          Text(
            l10n.wardrobeStyleProfileTotalItems(display.totalItems),
            style: hText(context, 15, weight: FontWeight.w700),
          ),
        if (topCategories.isNotEmpty)
          group(l10n.wardrobeStyleProfileTopCategoriesLabel, topCategories),
        if (topColors.isNotEmpty)
          group(l10n.wardrobeStyleProfileTopColorsLabel, topColors),
        if (display != null && display.unused30d.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Text(
              l10n.wardrobeStyleProfileUnused30dLabel(display.unused30d.length),
              style: hText(context, 13.5, color: g.inkSoft),
            ),
          ),
        if (display != null && display.unused90d.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              l10n.wardrobeStyleProfileUnused90dLabel(display.unused90d.length),
              style: hText(context, 13.5, color: g.inkSoft),
            ),
          ),
      ],
    );
  }
}
