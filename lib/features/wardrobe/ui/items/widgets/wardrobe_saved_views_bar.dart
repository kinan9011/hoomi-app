// Horizontal row of pinned saved views above the items toolbar (Wave 5).
// Tapping a chip applies the view (server-side filter/search resolution via
// `POST /saved-views/{id}/apply`); tapping the active chip clears it back to
// the plain item list.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_items_controller.dart';

class WardrobeSavedViewsBar extends ConsumerWidget {
  const WardrobeSavedViewsBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(wardrobeItemsControllerProvider);
    final pinned = state.savedViews.where((v) => v.pinned).toList();
    if (pinned.isEmpty) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);

    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: SizedBox(
        height: 40,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: pinned.length,
          separatorBuilder: (_, _) => const SizedBox(width: HoomiSpacing.sm),
          itemBuilder: (context, index) {
            final view = pinned[index];
            final active = state.appliedSavedViewId == view.id;
            return ChoiceChip(
              avatar: active ? const Icon(Icons.close, size: 18) : null,
              label: Text(view.name),
              selected: active,
              onSelected: (_) {
                if (active) {
                  controller.clearAppliedSavedView();
                } else {
                  controller.applySavedView(view.id);
                }
              },
              tooltip: active ? l10n.wardrobeSavedViewClearTooltip : null,
            );
          },
        ),
      ),
    );
  }
}
