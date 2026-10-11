import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../dashboard/data/dashboard_controller.dart';
import '../../locations/data/taxonomy_controller.dart';
import '../data/item_form_controller.dart';
import '../data/items_controller.dart';
import '../models/item_models.dart';
import 'widgets/item_form_advanced_sections.dart';
import 'widgets/item_form_attachment_section.dart';
import 'widgets/item_form_fields.dart';

class ItemFormScreen extends ConsumerWidget {
  const ItemFormScreen({super.key, required this.args});

  final ItemFormArgs args;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(itemFormControllerProvider(args));
    final controller = ref.read(itemFormControllerProvider(args).notifier);

    if (state.status == ItemFormStatus.loading) {
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: LoadingView(
            message: l10n.itemFormLoading,
            semanticsLabel: l10n.itemFormLoading,
          ),
        ),
      );
    }

    if (state.status == ItemFormStatus.failure &&
        state.isEditMode &&
        state.itemId == null) {
      return Scaffold(
        appBar: AppBar(),
        body: SafeArea(
          child: ErrorView(
            message: l10n.itemFormLoadError,
            retryLabel: l10n.retry,
            onRetry: controller.load,
          ),
        ),
      );
    }

    final title = state.isCreateMode
        ? l10n.itemFormTitleCreate
        : l10n.itemFormTitleEdit;
    final primaryAction = state.isCreateMode
        ? l10n.itemFormTitleCreate
        : l10n.saveItemChanges;
    final isSubmitting = state.status == ItemFormStatus.submitting;

    // OCR success MaterialBanner listener
    ref.listen(
      itemFormControllerProvider(args).select((s) => s.ocrSuccessResult),
      (previous, next) {
        if (next == null) return;
        final scaffoldMessenger = ScaffoldMessenger.of(context);
        scaffoldMessenger.hideCurrentMaterialBanner();
        scaffoldMessenger.showMaterialBanner(
          MaterialBanner(
            backgroundColor: Theme.of(context).colorScheme.secondaryContainer,
            leading: const Icon(Icons.document_scanner_outlined, size: 20),
            content: Text(l10n.ocrSuccessBannerText),
            actions: [
              TextButton(
                onPressed: () {
                  ref
                      .read(itemFormControllerProvider(args).notifier)
                      .undoOcrFill();
                  scaffoldMessenger.hideCurrentMaterialBanner();
                },
                child: Text(l10n.ocrSuccessBannerUndo),
              ),
              TextButton(
                onPressed: () {
                  ref
                      .read(itemFormControllerProvider(args).notifier)
                      .clearOcrResult();
                  scaffoldMessenger.hideCurrentMaterialBanner();
                },
                child: Text(l10n.ocrSuccessBannerDismiss),
              ),
            ],
          ),
        );
        // Auto-dismiss after 8 seconds
        Future.delayed(const Duration(seconds: 8), () {
          scaffoldMessenger.hideCurrentMaterialBanner();
        });
      },
    );

    // OCR failure snackbar listener
    ref.listen(itemFormControllerProvider(args).select((s) => s.ocrFailed), (
      previous,
      next,
    ) {
      if (next != true) return;
      ref.read(itemFormControllerProvider(args).notifier).clearOcrFailed();
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.ocrFailureSnackbar),
            duration: const Duration(seconds: 4),
          ),
        );
    });

    Future<void> doSave() async {
      await controller.save();
      if (!context.mounted) return;

      final postState = ref.read(itemFormControllerProvider(args));

      // 409 conflict snackbar
      if (postState.conflictItemId != null) {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.itemForm409Conflict),
            duration: const Duration(seconds: 6),
            action: SnackBarAction(
              label: l10n.itemForm409ViewItem,
              onPressed: () {
                if (context.mounted) {
                  context.go(
                    Routes.itemsDetail_(id: postState.conflictItemId!),
                  );
                }
              },
            ),
          ),
        );
        return;
      }

      // Generic failure snackbar
      if (postState.status == ItemFormStatus.failure &&
          postState.savedItemId == null) {
        final err = postState.error;
        String message = l10n.itemFormSaveError;
        if (err is DioException) {
          final status = err.response?.statusCode ?? 0;
          if (status >= 500) {
            final body = err.response?.data;
            final bodyStr = body is String ? body : body?.toString() ?? '';
            if (bodyStr.isNotEmpty) {
              message = '${l10n.itemFormSaveError}\n$bodyStr';
            }
          }
        }
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            duration: const Duration(seconds: 8),
            action: SnackBarAction(
              label: l10n.itemFormSaveRetry,
              onPressed: () async {
                if (context.mounted) {
                  await ref
                      .read(itemFormControllerProvider(args).notifier)
                      .save();
                }
              },
            ),
          ),
        );
        return;
      }

      final savedItemId = postState.savedItemId;
      if (savedItemId == null) return;

      if (postState.error is QueuedOfflineException) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.savedOfflineWillSync)));
      }

      await ref
          .read(itemsControllerProvider.notifier)
          .refreshAfterItemMutation();
      await ref.read(dashboardControllerProvider.notifier).refresh();
      await ref.read(taxonomyControllerProvider.notifier).refresh();
      if (context.mounted) {
        context.go(Routes.itemsDetail_(id: savedItemId));
      }
    }

    final isDesktop =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.linux ||
            defaultTargetPlatform == TargetPlatform.windows);

    final scaffold = Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: HoomiSpacing.md),
            child: FilledButton(
              onPressed: isSubmitting ? null : doSave,
              child: Text(primaryAction),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWideScreen = constraints.maxWidth >= 900;

            final failureWarning = state.hasPartialMediaFailure
                ? Padding(
                    padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
                    child: Card(
                      child: ListTile(
                        leading: const Icon(Icons.warning_amber_outlined),
                        title: Text(l10n.itemPartialMediaFailure),
                        subtitle: Text(
                          state.failedMedia.map((item) => item.name).join(', '),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink();

            final attachmentSection = ItemFormAttachmentSection(
              itemId: args.itemId ?? state.savedItemId ?? '',
              queuedMediaByCategory: state.queuedMediaByCategory,
              savedAttachments: state.savedAttachments,
              uploadingDraftIds: state.uploadingDraftIds,
              onAddQueued: (cat, draft) => ref
                  .read(itemFormControllerProvider(args).notifier)
                  .addQueuedMedia(cat, draft),
              onRemoveQueued: (cat, draftId) => ref
                  .read(itemFormControllerProvider(args).notifier)
                  .removeQueuedMedia(cat, draftId),
              onRenameQueued: (cat, draftId, title) => ref
                  .read(itemFormControllerProvider(args).notifier)
                  .renameQueuedMedia(cat, draftId, title),
              onReorderQueuedPhotos: (oldIdx, newIdx) => ref
                  .read(itemFormControllerProvider(args).notifier)
                  .reorderQueuedPhotos(oldIdx, newIdx),
              onRenameSaved: (attachmentId, title) => ref
                  .read(itemFormControllerProvider(args).notifier)
                  .renameSavedAttachment(
                    args.itemId ?? state.savedItemId ?? '',
                    attachmentId,
                    title,
                  ),
              onDeleteSaved: (attachmentId) async {
                try {
                  await ref
                      .read(itemFormControllerProvider(args).notifier)
                      .deleteSavedAttachment(attachmentId);
                } catch (e) {
                  printLog('[ItemFormScreen] deleteSavedAttachment: $e');
                  if (context.mounted) {
                    ScaffoldMessenger.of(context)
                      ..clearSnackBars()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(l10n.itemFormSaveError),
                          duration: const Duration(seconds: 4),
                        ),
                      );
                  }
                }
              },
              onUndoDeleteSaved: (attachment) => ref
                  .read(itemFormControllerProvider(args).notifier)
                  .undoDeleteAttachment(
                    args.itemId ?? state.savedItemId ?? '',
                    attachment,
                  ),
            );

            final formFieldsSection = ItemFormFields(
              state: state,
              onChanged:
                  ({
                    String? name,
                    String? locationId,
                    String? quantityText,
                    String? valueText,
                    List<String>? tagIds,
                    String? condition,
                    String? description,
                    String? barcode,
                    String? serialNumber,
                    String? modelNumber,
                    String? manufacturer,
                    String? itemType,
                    String? lowStockThresholdText,
                    String? assetId,
                    String? parentId,
                    String? parentName,
                    bool? clearParent,
                    bool? syncChildItemsLocations,
                  }) {
                    controller.updateForm(
                      name: name,
                      locationId: locationId,
                      quantityText: quantityText,
                      valueText: valueText,
                      tagIds: tagIds,
                      condition: condition,
                      description: description,
                      barcode: barcode,
                      serialNumber: serialNumber,
                      modelNumber: modelNumber,
                      manufacturer: manufacturer,
                      itemType: itemType,
                      lowStockThresholdText: lowStockThresholdText,
                      assetId: assetId,
                      parentId: clearParent == true ? null : parentId,
                      clearParentId: clearParent == true,
                      parentName: clearParent == true ? null : parentName,
                      clearParentName: clearParent == true,
                      syncChildItemsLocations: syncChildItemsLocations,
                    );
                  },
            );

            final advancedSection = ItemFormAdvancedSections(
              state: state,
              onChanged:
                  ({
                    String? purchaseFrom,
                    DateTime? purchaseTime,
                    bool setPurchaseTime = false,
                    DateTime? insuranceStartDate,
                    bool setInsuranceStartDate = false,
                    DateTime? insuranceEndDate,
                    bool setInsuranceEndDate = false,
                    String? insuranceProvider,
                    String? insurancePolicyNumber,
                    String? insuranceValueText,
                    String? insuranceNotes,
                    bool? insured,
                    bool? lifetimeWarranty,
                    DateTime? warrantyExpires,
                    bool setWarrantyExpires = false,
                    String? warrantyDetails,
                    bool? archived,
                    String? soldTo,
                    String? soldPriceText,
                    DateTime? soldDate,
                    bool setSoldDate = false,
                    String? soldNotes,
                    List<ItemCustomField>? customFields,
                    String? notes,
                  }) {
                    controller.updateForm(
                      purchaseFrom: purchaseFrom,
                      purchaseTime: purchaseTime,
                      setPurchaseTime: setPurchaseTime,
                      insuranceStartDate: insuranceStartDate,
                      setInsuranceStartDate: setInsuranceStartDate,
                      insuranceEndDate: insuranceEndDate,
                      setInsuranceEndDate: setInsuranceEndDate,
                      insuranceProvider: insuranceProvider,
                      insurancePolicyNumber: insurancePolicyNumber,
                      insuranceValueText: insuranceValueText,
                      insuranceNotes: insuranceNotes,
                      insured: insured,
                      lifetimeWarranty: lifetimeWarranty,
                      warrantyExpires: warrantyExpires,
                      setWarrantyExpires: setWarrantyExpires,
                      warrantyDetails: warrantyDetails,
                      archived: archived,
                      soldTo: soldTo,
                      soldPriceText: soldPriceText,
                      soldDate: soldDate,
                      setSoldDate: setSoldDate,
                      soldNotes: soldNotes,
                      customFields: customFields,
                      notes: notes,
                    );
                  },
            );

            return SingleChildScrollView(
              padding: const EdgeInsets.all(HoomiSpacing.lg),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isWideScreen ? 1400 : 960,
                  ),
                  child: isWideScreen
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  failureWarning,
                                  attachmentSection,
                                  const SizedBox(height: HoomiSpacing.md),
                                  formFieldsSection,
                                ],
                              ),
                            ),
                            const SizedBox(width: HoomiSpacing.xl),
                            Expanded(
                              flex: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [advancedSection],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            failureWarning,
                            attachmentSection,
                            const SizedBox(height: HoomiSpacing.md),
                            formFieldsSection,
                            const SizedBox(height: HoomiSpacing.md),
                            advancedSection,
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );

    if (!isDesktop) return scaffold;

    return Shortcuts(
      shortcuts: {
        LogicalKeySet(
          defaultTargetPlatform == TargetPlatform.macOS
              ? LogicalKeyboardKey.meta
              : LogicalKeyboardKey.control,
          LogicalKeyboardKey.keyS,
        ): const _SaveFormIntent(),
      },
      child: Actions(
        actions: {
          _SaveFormIntent: CallbackAction<_SaveFormIntent>(
            onInvoke: (_) {
              if (!isSubmitting) doSave();
              return null;
            },
          ),
        },
        child: Focus(autofocus: true, child: scaffold),
      ),
    );
  }
}

class _SaveFormIntent extends Intent {
  const _SaveFormIntent();
}
