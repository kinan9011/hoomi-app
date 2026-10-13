import 'dart:async';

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
import '../data/item_detail_controller.dart';
import '../data/item_form_controller.dart';
import '../data/items_controller.dart';
import '../models/item_models.dart';
import 'widgets/item_form_advanced_sections.dart';
import 'widgets/item_form_attachment_section.dart';
import 'widgets/item_form_fields.dart';

/// Width from which the form splits into two columns (tablet landscape,
/// desktop). Below it everything stacks in one column.
const double _twoColumnBreakpoint = 720;

class ItemFormScreen extends ConsumerStatefulWidget {
  const ItemFormScreen({super.key, required this.args});

  final ItemFormArgs args;

  @override
  ConsumerState<ItemFormScreen> createState() => _ItemFormScreenState();
}

class _ItemFormScreenState extends ConsumerState<ItemFormScreen> {
  /// Anchors for scrolling to the first field with a validation error.
  final Map<ItemFormField, GlobalKey> _anchors = {
    for (final field in ItemFormField.values)
      field: GlobalKey(debugLabel: 'itemForm-${field.name}'),
  };

  ItemFormArgs get _args => widget.args;

  ItemFormController get _controller =>
      ref.read(itemFormControllerProvider(_args).notifier);

  void _showSnack(String message, {SnackBarAction? action, int seconds = 4}) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: action,
          duration: Duration(seconds: seconds),
        ),
      );
  }

  Future<void> _save({bool skipDuplicateCheck = false}) async {
    final l10n = AppLocalizations.of(context)!;
    FocusScope.of(context).unfocus();
    await _controller.save(
      locale: Localizations.localeOf(context).toString(),
      skipDuplicateCheck: skipDuplicateCheck,
    );
    if (!mounted) return;

    final postState = ref.read(itemFormControllerProvider(_args));

    if (postState.validationErrors.hasAny) {
      _scrollToField(postState.validationErrors.first);
      _showSnack(l10n.itemFormFixErrors);
      return;
    }

    final matches = postState.duplicateMatches;
    if (postState.status == ItemFormStatus.failure && matches != null) {
      await _showDuplicateDialog(matches);
      return;
    }

    if (postState.status == ItemFormStatus.failure) {
      _showSnack(
        switch (postState.error) {
          NetworkException() => l10n.itemFormSaveErrorNetwork,
          // 422 `parentId`: the chosen parent sits below this item (IT14).
          ValidationException(:final fieldErrors)
              when fieldErrors.containsKey('parentId') =>
            l10n.itemFormParentIsDescendant,
          ValidationException() => l10n.itemFormSaveErrorInvalid,
          _ => l10n.itemFormSaveError,
        },
        seconds: 8,
        action: SnackBarAction(label: l10n.itemFormSaveRetry, onPressed: _save),
      );
      return;
    }

    final savedItemId = postState.savedItemId;
    if (postState.status != ItemFormStatus.success || savedItemId == null) {
      return;
    }

    _refreshAfterSave(savedItemId);

    // The item is saved but some files did not upload: stay so the user can
    // retry them (a retry updates the saved item, it never re-creates it).
    if (postState.hasPartialMediaFailure) {
      _showSnack(
        l10n.itemFormMediaFailed,
        seconds: 8,
        action: SnackBarAction(label: l10n.itemFormSaveRetry, onPressed: _save),
      );
      return;
    }

    if (postState.offlineCreateQueued) {
      _showSnack(l10n.itemFormSavedOfflinePartial, seconds: 6);
      context.go(Routes.items_);
      return;
    }

    if (postState.error is QueuedOfflineException) {
      _showSnack(l10n.savedOfflineWillSync);
    }
    context.go(Routes.itemsDetail_(id: savedItemId));
  }

  /// Fire-and-forget: navigation must not wait on (or fail because of) the
  /// list/dashboard refresh.
  void _refreshAfterSave(String itemId) {
    void run(Future<void> Function() refresh) {
      unawaited(
        refresh().catchError((Object e) {
          printLog('[ItemFormScreen] post-save refresh failed: $e');
        }),
      );
    }

    run(ref.read(itemsControllerProvider.notifier).refreshAfterItemMutation);
    run(ref.read(dashboardControllerProvider.notifier).refresh);
    run(ref.read(taxonomyControllerProvider.notifier).refresh);
    // The detail page under an edit form is reused by context.go: reload it.
    if (itemId.isNotEmpty) ref.invalidate(itemDetailControllerProvider(itemId));
  }

  void _scrollToField(ItemFormField? field) {
    if (field == null) return;
    // Next frame: a collapsed section re-opens on error and only then has a
    // context for its field.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final fieldContext = _anchors[field]?.currentContext;
      if (fieldContext == null || !fieldContext.mounted) return;
      Scrollable.ensureVisible(
        fieldContext,
        alignment: 0.1,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _showDuplicateDialog(List<ItemDuplicateMatch> matches) async {
    final l10n = AppLocalizations.of(context)!;
    // true = save anyway, String = open that item.
    final choice = await showDialog<Object>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.itemFormDuplicateTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.itemFormDuplicateBody),
              const SizedBox(height: HoomiSpacing.sm),
              for (final match in matches.take(5))
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.inventory_2_outlined),
                  title: Text(match.name),
                  trailing: match.isItem
                      ? const Icon(Icons.chevron_right)
                      : null,
                  onTap: match.isItem
                      ? () => Navigator.of(dialogContext).pop(match.id)
                      : null,
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.itemFormDuplicateSaveAnyway),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (choice == true) {
      await _save(skipDuplicateCheck: true);
    } else if (choice is String) {
      // push, not go: the user can come back to the unsaved form.
      unawaited(context.push(Routes.itemsDetail_(id: choice)));
    }
  }

  Future<bool> _confirmDiscard() async {
    final l10n = AppLocalizations.of(context)!;
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.itemFormDiscardTitle),
        content: Text(l10n.itemFormDiscardBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.itemFormKeepEditing),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.itemFormDiscardAction),
          ),
        ],
      ),
    );
    return discard ?? false;
  }

  Future<void> _deleteSaved(String attachmentId) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      await _controller.deleteSavedAttachment(attachmentId);
      if (mounted) _showSnack(l10n.attachmentRemovedSnackbar);
    } catch (e) {
      printLog('[ItemFormScreen] deleteSavedAttachment: $e');
      if (mounted) _showSnack(l10n.attachmentDeleteError);
    }
  }

  Future<void> _renameSaved(String attachmentId, String title) async {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.read(itemFormControllerProvider(_args));
    try {
      await _controller.renameSavedAttachment(
        state.itemId ?? _args.itemId ?? '',
        attachmentId,
        title,
      );
    } catch (e) {
      printLog('[ItemFormScreen] renameSavedAttachment: $e');
      if (mounted) _showSnack(l10n.attachmentRenameError);
    }
  }

  void _listenForOcr(AppLocalizations l10n) {
    // OCR success MaterialBanner listener
    ref.listen(
      itemFormControllerProvider(_args).select((s) => s.ocrSuccessResult),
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
                  _controller.undoOcrFill();
                  scaffoldMessenger.hideCurrentMaterialBanner();
                },
                child: Text(l10n.ocrSuccessBannerUndo),
              ),
              TextButton(
                onPressed: () {
                  _controller.clearOcrResult();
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
    ref.listen(itemFormControllerProvider(_args).select((s) => s.ocrFailed), (
      previous,
      next,
    ) {
      if (next != true) return;
      _controller.clearOcrFailed();
      _showSnack(l10n.ocrFailureSnackbar);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(itemFormControllerProvider(_args));
    final controller = _controller;

    final title = state.isCreateMode
        ? l10n.itemFormTitleCreate
        : l10n.itemFormTitleEdit;

    if (state.status == ItemFormStatus.loading) {
      return Scaffold(
        appBar: AppBar(title: Text(title)),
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
        appBar: AppBar(title: Text(title)),
        body: SafeArea(
          child: ErrorView(
            message: l10n.itemFormLoadError,
            retryLabel: l10n.retry,
            onRetry: controller.load,
          ),
        ),
      );
    }

    _listenForOcr(l10n);

    final primaryAction = state.isCreateMode
        ? l10n.itemFormTitleCreate
        : l10n.saveItemChanges;
    final isSubmitting = state.status == ItemFormStatus.submitting;
    final canLeave =
        state.status == ItemFormStatus.success ||
        (!isSubmitting && !controller.hasUnsavedChanges);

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
        : null;

    final attachmentSection = ItemFormAttachmentSection(
      itemId: state.itemId ?? _args.itemId ?? state.savedItemId ?? '',
      queuedMediaByCategory: state.queuedMediaByCategory,
      savedAttachments: state.savedAttachments,
      uploadingDraftIds: state.uploadingDraftIds,
      failedDraftIds: {
        for (final draft in state.failedMedia)
          if (draft.draftId != null) draft.draftId!,
      },
      onRetryUpload: isSubmitting ? null : _save,
      onAddQueued: controller.addQueuedMedia,
      onRemoveQueued: controller.removeQueuedMedia,
      onRenameQueued: controller.renameQueuedMedia,
      onReorderQueuedPhotos: controller.reorderQueuedPhotos,
      onRenameSaved: _renameSaved,
      onDeleteSaved: _deleteSaved,
    );

    final formFieldsSection = ItemFormFields(
      state: state,
      errorAnchors: _anchors,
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
      errorAnchors: _anchors,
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

    final saveBar = Material(
      color: Theme.of(context).colorScheme.surface,
      elevation: 3,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= _twoColumnBreakpoint;
              // heightFactor 1: without it Align grows to the full height
              // the Scaffold offers a bottom bar and covers the whole form.
              return Align(
                alignment: AlignmentDirectional.centerEnd,
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: wide ? 240 : constraints.maxWidth,
                    minHeight: 48,
                  ),
                  child: FilledButton.icon(
                    key: const ValueKey('item-form-save'),
                    onPressed: isSubmitting ? null : _save,
                    icon: isSubmitting
                        ? const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check),
                    label: Text(
                      isSubmitting ? l10n.itemFormSaving : primaryAction,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );

    final scaffold = Scaffold(
      appBar: AppBar(title: Text(title)),
      bottomNavigationBar: saveBar,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= _twoColumnBreakpoint;
            final padding = constraints.maxWidth < 600
                ? HoomiSpacing.md
                : HoomiSpacing.lg;

            final mainColumn = Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ?failureWarning,
                formFieldsSection,
                const SizedBox(height: HoomiSpacing.lg),
                attachmentSection,
              ],
            );

            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.all(padding),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isWide ? 1200 : 720),
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 5, child: mainColumn),
                            const SizedBox(width: HoomiSpacing.xl),
                            Expanded(flex: 4, child: advancedSection),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            mainColumn,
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

    final guarded = PopScope(
      canPop: canLeave,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || isSubmitting) return;
        if (await _confirmDiscard() && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: scaffold,
    );

    final isDesktop =
        !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.linux ||
            defaultTargetPlatform == TargetPlatform.windows);
    if (!isDesktop) return guarded;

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
              if (!isSubmitting) _save();
              return null;
            },
          ),
        },
        child: Focus(autofocus: true, child: guarded),
      ),
    );
  }
}

class _SaveFormIntent extends Intent {
  const _SaveFormIntent();
}
