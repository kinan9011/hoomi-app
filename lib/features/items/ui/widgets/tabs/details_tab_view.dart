import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/breakpoints.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/item_detail_controller.dart';
import '../../../models/item_models.dart';
import '../item_detail_header.dart';
import '../item_detail_sections.dart';
import '../item_photo_gallery.dart';

class DetailsTabView extends StatelessWidget {
  const DetailsTabView({
    super.key,
    required this.itemId,
    required this.detail,
    required this.path,
    required this.showAll,
    this.onSetPrimary,
    this.canWrite = true,
    this.onAddAttachment,
  });

  final String itemId;
  final ItemDetail detail;
  final List<ItemPathEntry> path;
  final bool showAll;
  final void Function(String attachmentId)? onSetPrimary;
  // canWrite retained for API compatibility; edit/delete actions live in AppBar.
  // ignore: unused_field
  final bool canWrite;

  /// Optional handler invoked with the requested category
  /// ('photo'|'warranty'|'manual'|'receipt'|'other') when the user taps one
  /// of the inline `+` buttons rendered by [ItemDetailSections] or the empty
  /// state of [ItemPhotoGallery]. `null` hides all add UI.
  final void Function(String category)? onAddAttachment;

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        final l10n = AppLocalizations.of(context)!;
        final state = ref.watch(itemDetailControllerProvider(itemId));
        final controller = ref.read(
          itemDetailControllerProvider(itemId).notifier,
        );

        return RefreshIndicator(
          onRefresh: controller.refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final content = breakpoint == LayoutBreakpoint.compact
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ItemPhotoGallery(
                          itemId: itemId,
                          photos: detail.photos,
                          onAddPhoto: onAddAttachment == null
                              ? null
                              : () => onAddAttachment!('photo'),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        ItemDetailHeader(item: detail),
                        const SizedBox(height: HoomiSpacing.md),
                        ItemDetailSections(
                          item: detail,
                          path: path,
                          showAll: showAll,
                          onSetPrimary: onSetPrimary,
                          canWrite: canWrite,
                          onAddAttachment: onAddAttachment,
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 5,
                          child: Column(
                            children: [
                              ItemPhotoGallery(
                                itemId: itemId,
                                photos: detail.photos,
                                onAddPhoto: onAddAttachment == null
                                    ? null
                                    : () => onAddAttachment!('photo'),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.lg),
                        Expanded(
                          flex: 7,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ItemDetailHeader(item: detail),
                              const SizedBox(height: HoomiSpacing.md),
                              ItemDetailSections(
                                item: detail,
                                path: path,
                                showAll: showAll,
                                onSetPrimary: onSetPrimary,
                                canWrite: canWrite,
                                onAddAttachment: onAddAttachment,
                              ),
                            ],
                          ),
                        ),
                      ],
                    );

              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(HoomiSpacing.lg),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (state.isRefreshing) ...[
                          const LinearProgressIndicator(),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        if (state.error != null && state.detail != null) ...[
                          Card(
                            child: ListTile(
                              leading: const Icon(Icons.error_outline),
                              title: Text(l10n.itemDetailStaleWarning),
                              trailing: TextButton(
                                onPressed: controller.retry,
                                child: Text(l10n.retry),
                              ),
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        if (state.mediaMutationStatus ==
                                ItemMediaMutationStatus.failure &&
                            state.detail != null) ...[
                          Card(
                            child: ListTile(
                              leading: const Icon(Icons.warning_amber_outlined),
                              title: Text(l10n.itemMediaMutationFailure),
                              trailing: TextButton(
                                onPressed:
                                    controller.clearMediaMutationFeedback,
                                child: Text(l10n.dismiss),
                              ),
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        content,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
