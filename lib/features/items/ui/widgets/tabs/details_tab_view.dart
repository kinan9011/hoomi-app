import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/breakpoints.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/inline_error_banner.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/item_detail_controller.dart';
import '../../../models/item_models.dart';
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
    this.canEditQuantity = true,
    this.onAddAttachment,
  });

  final String itemId;
  final ItemDetail detail;
  final List<ItemPathEntry> path;
  final bool showAll;
  final void Function(String attachmentId)? onSetPrimary;

  /// Attachment permission: gates the add-photo / add-attachment buttons.
  final bool canWrite;

  /// `items:edit`: gates the inline quantity stepper.
  final bool canEditQuantity;

  /// Optional handler invoked with the requested category
  /// ('photo'|'warranty'|'manual'|'receipt'|'other') when the user taps one
  /// of the inline `+` buttons rendered by [ItemDetailSections] or the empty
  /// state of [ItemPhotoGallery]. `null` hides all add UI.
  final void Function(String category)? onAddAttachment;

  @override
  Widget build(BuildContext context) {
    final photoAddCb = (onAddAttachment == null || !canWrite)
        ? null
        : () => onAddAttachment!('photo');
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
                          onAddPhoto: photoAddCb,
                          onSetPrimary: onSetPrimary,
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        ItemDetailSections(
                          item: detail,
                          path: path,
                          showAll: showAll,
                          onSetPrimary: onSetPrimary,
                          canWrite: canWrite,
                          canEditQuantity: canEditQuantity,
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
                                onAddPhoto: photoAddCb,
                                onSetPrimary: onSetPrimary,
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
                              const SizedBox(height: HoomiSpacing.md),
                              ItemDetailSections(
                                item: detail,
                                path: path,
                                showAll: showAll,
                                onSetPrimary: onSetPrimary,
                                canWrite: canWrite,
                                canEditQuantity: canEditQuantity,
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
                          HoomiInlineErrorBanner(
                            message: l10n.itemDetailStaleWarning,
                            retryLabel: l10n.retry,
                            onRetry: controller.retry,
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        if (state.mediaMutationStatus ==
                                ItemMediaMutationStatus.failure &&
                            state.detail != null) ...[
                          HoomiInlineErrorBanner(
                            message: l10n.itemMediaMutationFailure,
                            retryLabel: l10n.dismiss,
                            onRetry: controller.clearMediaMutationFeedback,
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
