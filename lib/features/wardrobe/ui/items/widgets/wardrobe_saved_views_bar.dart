// Horizontal row of pinned saved views above the items toolbar (Wave 5).
// Tapping a chip applies the view (server-side filter/search resolution via
// `POST /saved-views/{id}/apply`); tapping the active chip clears it back to
// the plain item list.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/widgets/glass/glass.dart';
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
      padding: const EdgeInsets.only(bottom: 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final (index, view) in pinned.indexed) ...[
              if (index > 0) const SizedBox(width: 8),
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
    final chip = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 240),
      child: HChip(
        icon: active ? Icons.close_rounded : Icons.bookmark_outline_rounded,
        label: label,
        selected: active,
        onTap: onSelected,
      ),
    );
    return active ? Tooltip(message: clearTooltip, child: chip) : chip;
  }
}
