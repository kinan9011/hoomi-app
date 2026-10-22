import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../l10n/app_localizations.dart';
import '../api/server_config_provider.dart';
import '../env.dart';
import '../logging/logs.dart';
import '../routing/generated/manifest.dart';
import '../theme/hoomi_glass.dart';
import '../widgets/glass/glass.dart';
import 'support_nudge.dart';

/// Set once the reminder was put on screen in this app run.
final supportNudgeShownProvider = StateProvider<bool>((ref) => false);

/// Wraps Home. Once per `major.minor` release cycle, 30 days after the cycle
/// began, shows "Enjoying Hoomi?" with a way to the Support page. Any way out
/// of the sheet (or opening the Support page by other means) answers it for
/// the cycle. Renders [child] as is.
class SupportNudgeGate extends ConsumerStatefulWidget {
  const SupportNudgeGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<SupportNudgeGate> createState() => _SupportNudgeGateState();
}

class _SupportNudgeGateState extends ConsumerState<SupportNudgeGate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => unawaited(_maybeShow()),
    );
  }

  Future<void> _maybeShow() async {
    if (!Env.enableSupportPage || ref.read(supportNudgeShownProvider)) return;
    try {
      final prefs = ref.read(sharedPreferencesProvider);
      final version = (await PackageInfo.fromPlatform()).version;
      if (!mounted || !await supportNudgeDue(prefs, version: version)) return;
      if (!mounted || ref.read(supportNudgeShownProvider)) return;

      ref.read(supportNudgeShownProvider.notifier).state = true;
      // Answered the moment it appears, so a crash or app kill mid-sheet
      // never shows it twice. Home may swap this gate out under the sheet,
      // so the router is taken now and used after (see ImportPromptGate).
      await markSupportNudgeDone(prefs, version: version);
      if (!mounted) return;
      final router = GoRouter.of(context);
      final go = await _showSheet(context);
      if (go == true) unawaited(router.push<void>(Routes.settingsSupport_));
    } catch (e) {
      printLog('[SupportNudgeGate] $e');
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

Future<bool?> _showSheet(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<bool>(
    context,
    title: l10n.supportNudgeTitle,
    builder: (sheet) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 16),
          child: Text(
            l10n.supportNudgeBody,
            style: hText(sheet, 15, color: sheet.glass.inkSoft),
          ),
        ),
        HButton(
          key: const ValueKey('support-nudge-open'),
          full: true,
          icon: Icons.favorite_rounded,
          label: l10n.supportNudgeAction,
          onPressed: () => Navigator.of(sheet).pop(true),
        ),
        const SizedBox(height: 8),
        HButton.ghost(
          key: const ValueKey('support-nudge-later'),
          full: true,
          label: l10n.supportNudgeLater,
          onPressed: () => Navigator.of(sheet).pop(false),
        ),
      ],
    ),
  );
}
