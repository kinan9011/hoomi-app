import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/routing/auth_redirect.dart' show isManifestModuleAllowed;
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/providers.dart';
import '../../dashboard/data/dashboard_controller.dart';
import '../../locations/data/taxonomy_controller.dart';
import '../data/item_detail_controller.dart';
import '../data/item_form_controller.dart';
import '../data/items_controller.dart';
import '../models/item_models.dart';
import 'widgets/attachment_source_sheet.dart';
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
    // A collapsed section re-opens on error one frame after the rebuild and
    // only then has a context for its field: retry for a couple of frames.
    void attempt(int framesLeft) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final fieldContext = _anchors[field]?.currentContext;
        if (fieldContext == null || !fieldContext.mounted) {
          if (framesLeft > 0) {
            attempt(framesLeft - 1);
            WidgetsBinding.instance.scheduleFrame();
          }
          return;
        }
        Scrollable.ensureVisible(
          fieldContext,
          alignment: 0.1,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      });
    }

    attempt(2);
  }

  Future<void> _showDuplicateDialog(List<ItemDuplicateMatch> matches) async {
    final l10n = AppLocalizations.of(context)!;
    // true = save anyway, String = open that item.
    final choice = await showDialog<Object>(
      context: context,
      barrierColor: context.glass.scrim,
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
          HButton.ghost(
            small: true,
            label: l10n.cancel,
            onPressed: () => Navigator.of(dialogContext).pop(),
          ),
          HButton(
            small: true,
            label: l10n.itemFormDuplicateSaveAnyway,
            onPressed: () => Navigator.of(dialogContext).pop(true),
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
      barrierColor: context.glass.scrim,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.itemFormDiscardTitle),
        content: Text(l10n.itemFormDiscardBody),
        actions: [
          HButton.ghost(
            small: true,
            label: l10n.itemFormKeepEditing,
            onPressed: () => Navigator.of(dialogContext).pop(false),
          ),
          HButton.danger(
            small: true,
            label: l10n.itemFormDiscardAction,
            onPressed: () => Navigator.of(dialogContext).pop(true),
          ),
        ],
      ),
    );
    return discard ?? false;
  }

  void _addPhoto() => showAttachmentSourceSheet(
    context,
    category: 'photo',
    onDraftReady: (draft) => _controller.addQueuedMedia('photo', draft),
  );

  /// Fills the barcode from the shared barcode scanner route.
  Future<void> _scanBarcode() async {
    final code = await context.push<String>(Routes.foodBarcodeScan_);
    final value = code?.trim() ?? '';
    if (!mounted || value.isEmpty) return;
    _controller.updateForm(barcode: value);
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
        ? l10n.itemFormTitleNew
        : l10n.itemFormTitleEditItem;

    // Loading / failure keep a top bar so the user can always leave.
    if (state.status == ItemFormStatus.loading) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            _FormTopBar(title: title),
            Expanded(
              child: LoadingView(
                message: l10n.itemFormLoading,
                semanticsLabel: l10n.itemFormLoading,
              ),
            ),
          ],
        ),
      );
    }

    if (state.status == ItemFormStatus.failure &&
        state.isEditMode &&
        state.itemId == null) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            _FormTopBar(title: title),
            Expanded(
              child: ErrorView(
                message: l10n.itemFormLoadError,
                retryLabel: l10n.retry,
                onRetry: controller.load,
              ),
            ),
          ],
        ),
      );
    }

    _listenForOcr(l10n);

    final isSubmitting = state.status == ItemFormStatus.submitting;
    final canLeave =
        state.status == ItemFormStatus.success ||
        (!isSubmitting && !controller.hasUnsavedChanges);
    final save = isSubmitting ? null : _save;
    // Barcode scanning lives on the pantry scan route; hide it when that
    // module is off (the route guard would bounce the user to Home).
    final canScan = isManifestModuleAllowed(
      'pantry',
      ref.watch(permittedModulesProvider),
    );

    final failureWarning = state.hasPartialMediaFailure
        ? Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: HBanner(
              tone: HTone.warn,
              icon: Icons.warning_amber_rounded,
              title: l10n.itemPartialMediaFailure,
              subtitle: state.failedMedia.map((item) => item.name).join(', '),
              margin: EdgeInsets.zero,
            ),
          )
        : null;

    ItemFormAttachmentSection attachments(ItemAttachmentScope scope) =>
        ItemFormAttachmentSection(
          scope: scope,
          itemId: state.itemId ?? _args.itemId ?? state.savedItemId ?? '',
          queuedMediaByCategory: state.queuedMediaByCategory,
          savedAttachments: state.savedAttachments,
          uploadingDraftIds: state.uploadingDraftIds,
          failedDraftIds: {
            for (final draft in state.failedMedia)
              if (draft.draftId != null) draft.draftId!,
          },
          onRetryUpload: save,
          onAddQueued: controller.addQueuedMedia,
          onRemoveQueued: controller.removeQueuedMedia,
          onRenameQueued: controller.renameQueuedMedia,
          onReorderQueuedPhotos: controller.reorderQueuedPhotos,
          onRenameSaved: _renameSaved,
          onDeleteSaved: _deleteSaved,
        );

    void onFieldsChanged({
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
    }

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

    final hasPhotos =
        (state.queuedMediaByCategory['photo']?.isNotEmpty ?? false) ||
        state.savedAttachments.any((a) => a.type == 'photo');
    final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;

    final photoButtons = LayoutBuilder(
      builder: (context, constraints) {
        final buttons = [
          HButton.glass(
            small: true,
            full: true,
            icon: Icons.photo_camera_rounded,
            label: l10n.itemFormTakePhoto,
            onPressed: _addPhoto,
          ),
          if (canScan)
            HButton.glass(
              small: true,
              full: true,
              icon: Icons.qr_code_scanner_rounded,
              label: l10n.scanBarcode,
              onPressed: _scanBarcode,
            ),
        ];
        if (constraints.maxWidth / textScale < 320) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final b in buttons)
                Padding(padding: const EdgeInsets.only(top: 8), child: b),
            ],
          );
        }
        return Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(
            children: [
              for (final (i, b) in buttons.indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: b),
              ],
            ],
          ),
        );
      },
    );

    final mainColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ?failureWarning,
        if (state.args.parentId != null) ItemFormParentBanner(state: state),
        if (hasPhotos)
          GlassCard(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: attachments(ItemAttachmentScope.photos),
          )
        else
          Semantics(
            button: true,
            label: l10n.itemFormPhotoPlaceholder,
            excludeSemantics: true,
            child: Pressable(
              onTap: _addPhoto,
              borderRadius: BorderRadius.circular(context.glass.radius),
              child: HPlaceholder(
                label: l10n.itemFormPhotoPlaceholder,
                height: 150,
              ),
            ),
          ),
        photoButtons,
        ItemFormFields(
          state: state,
          errorAnchors: _anchors,
          onChanged: onFieldsChanged,
        ),
      ],
    );

    final filled = itemFormFilledCounts(state);
    final filledTotal = filled.values.fold<int>(0, (a, b) => a + b);
    final detailsColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // SecTitle look; a Wrap so the badge drops below a long title.
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 26, 4, 12),
          child: Wrap(
            spacing: 10,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Semantics(
                header: true,
                child: Text(
                  l10n.itemFormMoreDetails,
                  style: hText(
                    context,
                    18,
                    weight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              if (filledTotal > 0)
                HPill(label: l10n.itemFormFilledCount(filledTotal)),
            ],
          ),
        ),
        ItemFormDetailFields(
          state: state,
          errorAnchors: _anchors,
          onChanged: onFieldsChanged,
        ),
        ItemFormSection(
          id: 'attachments',
          icon: Icons.attach_file_rounded,
          title: l10n.attachmentsSection,
          filled: filled['attachments']!,
          // Short when empty and holds "Add attachment": always open.
          initiallyExpanded: true,
          children: [attachments(ItemAttachmentScope.files)],
        ),
        advancedSection,
      ],
    );

    final saveButton = Padding(
      padding: const EdgeInsets.only(top: 18),
      child: HButton(
        key: const ValueKey('item-form-save'),
        full: true,
        icon: Icons.check_rounded,
        label: isSubmitting
            ? l10n.itemFormSaving
            : state.isCreateMode
            ? l10n.itemFormSaveItem
            : l10n.saveItemChanges,
        onPressed: save,
      ),
    );

    // Narrow or large text: the bar's Save shrinks to an icon so the title
    // keeps its room.
    final compactBar = MediaQuery.sizeOf(context).width / textScale < 400;
    final topSave = compactBar
        ? HIconButton(
            icon: Icons.check_rounded,
            label: l10n.commonSave,
            accent: true,
            onPressed: save,
          )
        : HButton(small: true, label: l10n.commonSave, onPressed: save);

    final scaffold = Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropGroup(
        child: Column(
          children: [
            _FormTopBar(title: title, action: topSave),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= _twoColumnBreakpoint;
                  final side = constraints.maxWidth < 600 ? 16.0 : 24.0;
                  // Not a lazy ListView: scroll-to-error needs every field
                  // built.
                  return SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: EdgeInsetsDirectional.fromSTEB(
                      side,
                      4,
                      side,
                      40 + MediaQuery.paddingOf(context).bottom,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: isWide ? 1200 : 720,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (isWide)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(flex: 5, child: mainColumn),
                                  const SizedBox(width: 32),
                                  Expanded(flex: 4, child: detailsColumn),
                                ],
                              )
                            else ...[
                              mainColumn,
                              detailsColumn,
                            ],
                            saveButton,
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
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

/// Form top bar (`TopBar left="close"`, `hoomi-screens1.jsx:134`): close,
/// centred title, small primary Save. Close pops through the form's
/// [PopScope], so unsaved changes still ask first.
class _FormTopBar extends StatelessWidget {
  const _FormTopBar({required this.title, this.action});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mq = MediaQuery.of(context);
    final desk = mq.size.width >= 900;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        desk ? 32 : 16,
        mq.padding.top + (desk ? 22 : 10),
        desk ? 32 : 16,
        desk ? 14 : 10,
      ),
      child: Row(
        children: [
          HIconButton(
            icon: Icons.close_rounded,
            label: l10n.commonClose,
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: desk ? TextAlign.start : TextAlign.center,
                style: hText(
                  context,
                  desk ? 22 : 16,
                  weight: desk ? FontWeight.w800 : FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Keeps the title centred when there is no action yet.
          action ?? const SizedBox(width: 44),
        ],
      ),
    );
  }
}

class _SaveFormIntent extends Intent {
  const _SaveFormIntent();
}
