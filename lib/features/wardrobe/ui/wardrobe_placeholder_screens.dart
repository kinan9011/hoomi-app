// Phase 2 route stubs — every screen in this file is a placeholder for a
// destination that Phase 3 (core items) or Phase 4 (lifecycle/planning) will
// replace with the real workflow. They exist only to prove that routing,
// typed parameter passing, and module gating work end-to-end; they must
// never simulate backend data (see the implementation plan's anti-pattern
// guard against simulating unavailable capabilities).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/feature_placeholder_view.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';

/// Shared placeholder body for every Wardrobe destination that has a real
/// route today but no implemented workflow yet. Reuses the app's existing
/// generic "coming next" copy (`featureComingNext` / `modulePlaceholderBody`
/// / `comingSoon`) — the same keys the Recipes module's placeholder route
/// already relies on — so no per-destination filler copy is invented.
class WardrobePlaceholderScreen extends ConsumerWidget {
  const WardrobePlaceholderScreen({
    super.key,
    required this.title,
    required this.icon,
    this.referenceId,
  });

  /// AppBar title — always a localized, destination-specific string.
  final String title;

  /// Illustrative icon for the placeholder body.
  final IconData icon;

  /// Path parameter (item/look id) this route resolved, if any. Shown only
  /// so a widget/deep-link test can assert the parsed id reached the screen;
  /// never fabricated data.
  final String? referenceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return ResponsiveScaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: FeaturePlaceholderView(
              icon: icon,
              title: l10n.featureComingNext,
              body: l10n.modulePlaceholderBody,
              actionLabel: l10n.comingSoon,
            ),
          ),
          if (referenceId != null)
            Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.lg),
              child: Center(
                child: Text(
                  referenceId!,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// `/wardrobe/items/new` (no [itemId]) and `/wardrobe/items/:id/edit`
/// ([itemId] set) — Phase 3 replaces this with the real create/edit form
/// driven by the frozen item request contract.
class WardrobeItemFormPlaceholderScreen extends ConsumerWidget {
  const WardrobeItemFormPlaceholderScreen({super.key, this.itemId});

  final String? itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return WardrobePlaceholderScreen(
      title: itemId == null
          ? l10n.wardrobeAddItemAction
          : l10n.wardrobeEditItemTitle,
      icon: Icons.checkroom_outlined,
      referenceId: itemId,
    );
  }
}

/// `/wardrobe/items/:id` — Phase 3 replaces this with the real item detail
/// (attributes, purchase, location, photos, timeline, wear).
class WardrobeItemDetailPlaceholderScreen extends ConsumerWidget {
  const WardrobeItemDetailPlaceholderScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return WardrobePlaceholderScreen(
      title: l10n.wardrobeItemDetailTitle,
      icon: Icons.checkroom_outlined,
      referenceId: itemId,
    );
  }
}

/// `/wardrobe/today` — Phase 3 replaces this with today's wear count/list.
class WardrobeTodayPlaceholderScreen extends ConsumerWidget {
  const WardrobeTodayPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return WardrobePlaceholderScreen(
      title: l10n.wardrobeTodayAction,
      icon: Icons.today_outlined,
    );
  }
}

/// `/wardrobe/looks` — Phase 4 replaces this with the looks list/CRUD.
class WardrobeLooksPlaceholderScreen extends ConsumerWidget {
  const WardrobeLooksPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return WardrobePlaceholderScreen(
      title: l10n.wardrobeLooksAction,
      icon: Icons.style_outlined,
    );
  }
}

/// `/wardrobe/looks/:id` — Phase 4 replaces this with the real look detail.
class WardrobeLookDetailPlaceholderScreen extends ConsumerWidget {
  const WardrobeLookDetailPlaceholderScreen({super.key, required this.lookId});

  final String lookId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return WardrobePlaceholderScreen(
      title: l10n.wardrobeLookDetailTitle,
      icon: Icons.style_outlined,
      referenceId: lookId,
    );
  }
}

/// `/wardrobe/looks/:id/edit` — Phase 4 replaces this with the real look
/// edit form (item swap/remove, clone).
class WardrobeLookFormPlaceholderScreen extends ConsumerWidget {
  const WardrobeLookFormPlaceholderScreen({super.key, required this.lookId});

  final String lookId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return WardrobePlaceholderScreen(
      title: l10n.wardrobeLookEditTitle,
      icon: Icons.style_outlined,
      referenceId: lookId,
    );
  }
}

/// `/wardrobe/calendar` — Phase 4 replaces this with the month calendar/plan.
class WardrobeCalendarPlaceholderScreen extends ConsumerWidget {
  const WardrobeCalendarPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return WardrobePlaceholderScreen(
      title: l10n.wardrobeCalendarAction,
      icon: Icons.calendar_month_outlined,
    );
  }
}

/// `/wardrobe/lending` — Phase 4 replaces this with the active
/// lending/borrowing list and return actions.
class WardrobeLendingPlaceholderScreen extends ConsumerWidget {
  const WardrobeLendingPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return WardrobePlaceholderScreen(
      title: l10n.wardrobeLendingAction,
      icon: Icons.swap_horiz_outlined,
    );
  }
}

/// `/wardrobe/reports` — Phase 4 replaces this with keep/repair/sell/
/// donate/replace/buy reports.
class WardrobeReportsPlaceholderScreen extends ConsumerWidget {
  const WardrobeReportsPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return WardrobePlaceholderScreen(
      title: l10n.wardrobeReportsAction,
      icon: Icons.summarize_outlined,
    );
  }
}
