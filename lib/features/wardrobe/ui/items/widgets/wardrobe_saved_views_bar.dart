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

    // No fixed height: chips grow with the text scale.
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final (index, view) in pinned.indexed) ...[
              if (index > 0) const SizedBox(width: HoomiSpacing.sm),
              _PinnedViewChip(
                label: view.name,
                active: state.appliedSavedViewId == view.id,
                clearTooltip: l10n.wardrobeSavedViewClearTooltip,
                onSelected: () {
                  if (state.appliedSavedViewId == view.id) {
                    controller.clearAppliedSavedView();
                  } else {
                    controller.applySavedView(view.id);
                  }
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PinnedViewChip extends StatelessWidget {
  const _PinnedViewChip({
    required this.label,
    required this.active,
    required this.clearTooltip,
    required this.onSelected,
  });

  final String label;
  final bool active;
  final String clearTooltip;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      avatar: Icon(active ? Icons.close : Icons.bookmark_outline, size: 18),
      label: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 220),
        child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      selected: active,
      showCheckmark: false,
      onSelected: (_) => onSelected(),
      tooltip: active ? clearTooltip : null,
    );
  }
}
