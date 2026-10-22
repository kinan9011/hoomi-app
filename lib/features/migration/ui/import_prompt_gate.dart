import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/logging/logs.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../preferences/data/preferences_controller.dart';
import '../../shell/data/shell_layout_controller.dart';

/// Set once the prompt was put on screen in this app run, so rebuilding Home
/// (or coming back to it) never shows it twice before the flag has synced.
final importPromptShownProvider = StateProvider<bool>((ref) => false);

/// Wraps Home. Once per user, after the shell layout has loaded and synced,
/// shows "Coming from another app?" as a glass sheet. Renders [child] as is.
class ImportPromptGate extends ConsumerStatefulWidget {
  const ImportPromptGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<ImportPromptGate> createState() => _ImportPromptGateState();
}

class _ImportPromptGateState extends ConsumerState<ImportPromptGate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => unawaited(_maybeShow()),
    );
  }

  Future<void> _maybeShow() async {
    if (!mounted || ref.read(importPromptShownProvider)) return;
    // Signed in only: no prompt on login, onboarding or error screens.
    if (ref.read(authControllerProvider).user == null) return;

    final layout = ref.read(shellLayoutControllerProvider.notifier);
    await layout.load();
    if (!mounted || !await _prefsSynced()) return;
    if (!mounted ||
        ref.read(importPromptShownProvider) ||
        ref.read(shellLayoutControllerProvider).importPromptSeen) {
      return;
    }

    ref.read(importPromptShownProvider.notifier).state = true;
    // Home swaps this gate out while loading, on an error or on a group
    // switch, and the sheet outlives it. So everything needed after the sheet
    // closes is taken now, and the answer is acted on even when unmounted.
    final router = GoRouter.of(context);
    final go = await _showSheet(context);
    try {
      // Any way out of the sheet answers it.
      layout.markImportPromptSeen();
    } catch (e) {
      printLog('[ImportPromptGate] could not save the answer: $e');
    }
    if (go == true) unawaited(router.push<void>(Routes.importHub_));
  }

  ProviderSubscription<Object?>? _syncSub;
  Completer<bool>? _syncDone;

  /// True once the server preferences (with the synced layout, which carries
  /// the "seen" flag from other devices) are in. Offline, it just keeps
  /// waiting without a timer, so the prompt appears after the first
  /// successful load; false when Home goes away first.
  Future<bool> _prefsSynced() async {
    // The shell layout provider listens to the preferences, so in the app
    // they always exist by now; if not, nothing will ever sync the layout
    // and there is nothing to wait for (this also keeps a bare Home from
    // starting a preferences request).
    if (!ref.exists(preferencesControllerProvider)) return false;
    final prefs = ref.read(preferencesControllerProvider.notifier);
    if (prefs.loaded) return true;
    final done = _syncDone = Completer<bool>();
    _syncSub = ref.listenManual(preferencesControllerProvider, (_, _) {
      if (prefs.loaded && !done.isCompleted) done.complete(true);
    });
    final ok = await done.future;
    _stopSyncWait();
    return ok;
  }

  void _stopSyncWait() {
    _syncSub?.close();
    _syncSub = null;
  }

  @override
  void dispose() {
    _stopSyncWait();
    final done = _syncDone;
    if (done != null && !done.isCompleted) done.complete(false);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

Future<bool?> _showSheet(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<bool>(
    context,
    title: l10n.migrationPromptTitle,
    builder: (sheet) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 16),
          child: Text(
            l10n.migrationPromptBody,
            style: hText(sheet, 15, color: sheet.glass.inkSoft),
          ),
        ),
        HButton(
          key: const ValueKey('import-prompt-import'),
          full: true,
          icon: Icons.move_down_rounded,
          label: l10n.migrationPromptImport,
          onPressed: () => Navigator.of(sheet).pop(true),
        ),
        const SizedBox(height: 8),
        HButton.ghost(
          key: const ValueKey('import-prompt-later'),
          full: true,
          label: l10n.migrationPromptLater,
          onPressed: () => Navigator.of(sheet).pop(false),
        ),
      ],
    ),
  );
}
