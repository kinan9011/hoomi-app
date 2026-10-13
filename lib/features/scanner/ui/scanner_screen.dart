import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/analytics/analytics_service.dart';
import '../../../core/routing/app_router.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/models/item_collection_match.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../../settings/data/settings_repository.dart';
import '../data/scanner_controller.dart';
import '../models/scan_result.dart';
import 'widgets/scan_not_found_sheet.dart';
import 'widgets/scan_other_collection_sheet.dart';
import 'widgets/scanner_camera_view.dart';

/// General-purpose scanner (bottom-bar scan button, `/scan`).
///
/// Resolves item labels (UUID / asset ID / `hoomi://items/<id>` / backend
/// label-maker URLs), location labels, printing spool labels and product
/// barcodes. See [ScannerController].
class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key, this.controllerFactory});

  /// Test seam for the camera controller.
  final MobileScannerController Function()? controllerFactory;

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ScannerCameraView(
      title: l10n.scanTitle,
      instruction: l10n.scanInstruction,
      closeSemanticLabel: l10n.closeScannerSemantic,
      controllerFactory: widget.controllerFactory,
      onCode: _processValue,
    );
  }

  /// Resolves [rawValue] and navigates. Completes once the user is back on
  /// the scanner so the camera stays paused meanwhile.
  Future<void> _processValue(String rawValue) async {
    // Capture context-bound objects before any async gap.
    final router = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;

    unawaited(AnalyticsService.instance.logEvent('scan'));

    final result = await ref
        .read(scannerControllerProvider)
        .processRawValue(rawValue);
    if (!mounted) return;

    switch (result.type) {
      case ScanResultType.hoomiMatch:
      case ScanResultType.barcodeMatch:
        await router.push<void>(Routes.itemsDetail_(id: result.targetId!));
      case ScanResultType.locationMatch:
        await router.push<void>(Routes.locationDetail_(id: result.targetId!));
      case ScanResultType.spoolMatch:
        await router.push<void>(
          Routes.printingSpoolDetail_(id: result.targetId!),
        );
      case ScanResultType.notFound:
        final code = result.rawValue ?? rawValue;
        final action = await showScanNotFoundSheet(context, rawValue: code);
        if (action == ScanNotFoundAction.addItem) {
          await router.push<void>(
            Uri(
              path: Routes.itemsNew_,
              queryParameters: {'barcode': code},
            ).toString(),
          );
        }
      case ScanResultType.unavailable:
        await showScanNotFoundSheet(
          context,
          rawValue: result.rawValue ?? rawValue,
          unavailable: true,
        );
      case ScanResultType.otherCollection:
        final match = await showScanOtherCollectionSheet(
          context,
          matches: result.matches,
        );
        if (match == null || !mounted) return;
        if (await _switchTo(match)) {
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.groupSwitchedSuccess(match.groupName))),
          );
          await router.push<void>(Routes.itemsDetail_(id: match.itemId));
        } else {
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.scannerOtherCollectionSwitchFailed)),
          );
        }
      case ScanResultType.lookupFailed:
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.scannerLookupFailed)),
        );
      case ScanResultType.unknown:
        messenger.showSnackBar(SnackBar(content: Text(l10n.scanUnknownCode)));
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
    } catch (_) {
      return false;
    }
  }
}
