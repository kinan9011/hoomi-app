import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/analytics/analytics_service.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../food/data/food_repository.dart';
import '../../food/models/food_models.dart';
import '../../items/models/item_collection_match.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../../settings/data/settings_repository.dart';
import '../../shell/data/module_nav_tree.dart';
import '../data/scanner_controller.dart';
import '../models/scan_result.dart';
import 'widgets/desk_scanner.dart';
import 'widgets/scan_other_collection_sheet.dart';
import 'widgets/scan_overlay.dart';
import 'widgets/scan_result_view.dart';
import 'widgets/scanner_camera_view.dart';

/// Wraps a scanned [code] in Unicode LTR isolates (U+2066 … U+2069) so it
/// keeps its order inside right-to-left running text (Arabic).
String ltrCode(String code) => '\u2066$code\u2069';

/// General-purpose scanner (bottom-bar scan button, `/scan`).
///
/// Phones: the camera with the glass overlay (`PhoneScanner`) and a
/// Things/Food mode when Pantry is usable. Desktop width (≥ 900) or no
/// camera: [DeskScanner], whose "Use this computer's camera" switches to the
/// camera where the platform has one.
///
/// Things resolves item labels (UUID / asset ID / `hoomi://items/<id>` /
/// backend label-maker URLs), location labels, printing spool labels and
/// product barcodes ([ScannerController]). Food looks an 8–14 digit barcode
/// up in the product database (the same lookup as the food form) and offers
/// Add to pantry.
class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key, this.controllerFactory});

  /// Test seam for the camera controller.
  final MobileScannerController Function()? controllerFactory;

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  /// "Use this computer's camera" was tapped on the desk layout.
  bool _useCamera = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final desk = context.isExpanded || !scannerCameraSupported();

    if (desk && !_useCamera) {
      return DeskScanner(
        closeTooltip: l10n.closeScannerSemantic,
        onClose: () => closeScanner(context),
        onUseCamera: _useThisCamera,
        onLookup: (code) => _resolve(code, ScanMode.things),
      );
    }

    final foodOn = ref
        .watch(shellModulesProvider)
        .contains(HoomiModule.food.id);
    return ScannerCameraView(
      title: l10n.scanTitle,
      closeSemanticLabel: l10n.closeScannerSemantic,
      controllerFactory: widget.controllerFactory,
      showModes: foodOn,
      onCode: (code, mode) => _resolve(code, foodOn ? mode : ScanMode.things),
    );
  }

  void _useThisCamera() {
    if (scannerCameraSupported()) {
      setState(() => _useCamera = true);
    } else {
      showHToast(
        context,
        AppLocalizations.of(context)!.desktopScannerTitle,
        icon: Icons.videocam_off_rounded,
      );
    }
  }

  ScanResultAction _again(AppLocalizations l10n) => ScanResultAction(
    label: l10n.scannerScanAgain,
    icon: Icons.refresh_rounded,
  );

  /// Resolves [code]. Returns the result to show, or `null` once it acted
  /// (pushed a route and the user is back, showed a sheet or a toast).
  Future<ScanResultView?> _resolve(String code, ScanMode mode) async {
    // Capture context-bound objects before any async gap.
    final router = GoRouter.of(context);
    final l10n = AppLocalizations.of(context)!;

    unawaited(AnalyticsService.instance.logEvent('scan'));

    // A Hoomi label scanned in Food mode is still a thing.
    if (mode == ScanMode.food && isLookupableBarcode(code)) {
      return _resolveFood(code, router, l10n);
    }

    final result = await ref
        .read(scannerControllerProvider)
        .processRawValue(code);
    if (!mounted) return null;

    switch (result.type) {
      case ScanResultType.hoomiMatch:
      case ScanResultType.barcodeMatch:
        final id = result.targetId!;
        return ScanResultView(
          tone: HTone.ok,
          status: l10n.scanFoundIt,
          thumb: HThumb(
            icon: HoomiModule.inventory.glyph,
            hue: HoomiModule.inventory.hue,
            size: 56,
          ),
          // Name and room come with the lookup (no second request).
          title: result.itemName ?? l10n.scanCodeLabel(ltrCode(code)),
          subtitle: result.locationName,
          secondary: _again(l10n),
          primary: ScanResultAction(
            label: l10n.scanOpen,
            run: () => router.push<void>(Routes.itemsDetail_(id: id)),
          ),
        );
      case ScanResultType.locationMatch:
        await router.push<void>(Routes.locationDetail_(id: result.targetId!));
        return null;
      case ScanResultType.spoolMatch:
        await router.push<void>(
          Routes.printingSpoolDetail_(id: result.targetId!),
        );
        return null;
      case ScanResultType.notFound:
        final barcode = result.rawValue ?? code;
        return ScanResultView(
          tone: HTone.warn,
          status: l10n.scanNewCode,
          title: l10n.scanNotInHomeTitle,
          subtitle: l10n.scanNotInHomeBody(ltrCode(barcode)),
          secondary: ScanResultAction(label: l10n.scanTryAgain),
          primary: ScanResultAction(
            label: l10n.scanAddAsNew,
            icon: Icons.add_rounded,
            run: () => router.push<void>(
              Uri(
                path: Routes.itemsNew_,
                queryParameters: {'barcode': barcode},
              ).toString(),
            ),
          ),
        );
      case ScanResultType.unavailable:
        // A label of a deleted item or another collection: creating a new
        // item from it would be wrong, so only "Scan again".
        return ScanResultView(
          tone: HTone.warn,
          title: l10n.scannerUnavailableTitle,
          subtitle: l10n.scannerUnavailableBody,
          secondary: _again(l10n),
        );
      case ScanResultType.otherCollection:
        final match = await showScanOtherCollectionSheet(
          context,
          matches: result.matches,
        );
        if (match == null || !mounted) return null;
        if (await _switchTo(match)) {
          if (mounted) {
            showHToast(context, l10n.groupSwitchedSuccess(match.groupName));
          }
          await router.push<void>(Routes.itemsDetail_(id: match.itemId));
        } else if (mounted) {
          showHToast(
            context,
            l10n.scannerOtherCollectionSwitchFailed,
            icon: Icons.error_rounded,
          );
        }
        return null;
      case ScanResultType.lookupFailed:
        showHToast(
          context,
          l10n.scannerLookupFailed,
          icon: Icons.error_rounded,
        );
        return null;
      case ScanResultType.unknown:
        showHToast(context, l10n.scanUnknownCode, icon: Icons.help_rounded);
        return null;
    }
  }

  /// Product database lookup (the food form's `lookupBarcode`). Every
  /// outcome offers Add to pantry, which opens the food form with the
  /// barcode (and the product's name, description and image) filled in.
  ///
  /// The design's "You already have N" line is left out: the food API has
  /// no barcode filter, so it would need the whole pantry list.
  Future<ScanResultView?> _resolveFood(
    String code,
    GoRouter router,
    AppLocalizations l10n,
  ) async {
    // The food form already takes these query parameters (its scanner
    // prefill); it keeps any field the user types.
    ScanResultAction add([FoodBarcodeResult? product]) => ScanResultAction(
      label: l10n.scanAddToPantry,
      icon: Icons.add_rounded,
      run: () => router.push<void>(
        Uri(
          path: Routes.pantryFoodNew_,
          queryParameters: {
            'barcode': code,
            if (product != null && product.name.isNotEmpty)
              'name': product.name,
            if (product != null && product.description.isNotEmpty)
              'description': product.description,
            if (product != null && product.imageURL.isNotEmpty)
              'imageUrl': product.imageURL,
          },
        ).toString(),
      ),
    );
    try {
      final product = await ref
          .read(foodRepositoryProvider)
          .lookupBarcode(code);
      final details = [
        product.brand,
        product.quantity,
      ].where((s) => s.trim().isNotEmpty).join(' · ');
      return ScanResultView(
        tone: HTone.ok,
        status: l10n.scanProductRecognised,
        thumb: HThumb(
          icon: HoomiModule.food.glyph,
          hue: HoomiModule.food.hue,
          size: 56,
        ),
        // A product without a name falls back to its code, as items do.
        title: product.name.trim().isEmpty
            ? l10n.scanCodeLabel(ltrCode(code))
            : product.name,
        subtitle: details.isEmpty ? null : details,
        secondary: _again(l10n),
        primary: add(product),
      );
    } on NotFoundException {
      return ScanResultView(
        tone: HTone.warn,
        status: l10n.scanNewCode,
        title: l10n.scanProductUnknownTitle,
        subtitle: l10n.foodBarcodeNotFound,
        secondary: ScanResultAction(label: l10n.scanTryAgain),
        primary: add(),
      );
    } catch (e, st) {
      printError(e, st, '[Scanner] food barcode lookup failed');
      // 429 (rate limit), 502/503 (product database down) or offline.
      return ScanResultView(
        tone: HTone.warn,
        status: l10n.scanNewCode,
        title: l10n.scanProductUnknownTitle,
        subtitle: l10n.foodBarcodeLookupUnavailable,
        secondary: ScanResultAction(label: l10n.scanTryAgain),
        primary: add(),
      );
    }
  }

  /// Makes [match]'s collection the active one. The membership list gives
  /// the full collection record the switcher needs.
  Future<bool> _switchTo(ItemCollectionMatch match) async {
    try {
      final groups = await ref
          .read(settingsRepositoryProvider)
          .fetchAllGroups();
      final group = groups.where((g) => g.id == match.groupId).firstOrNull;
      if (group == null) return false;
      await ref.read(activeGroupNotifierProvider.notifier).setGroup(group);
      return true;
    } catch (e, st) {
      printError(e, st, '[Scanner] collection switch failed');
      return false;
    }
  }
}
