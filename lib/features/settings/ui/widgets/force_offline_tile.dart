import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/force_offline_provider.dart';
import '../../../../l10n/app_localizations.dart';

/// Developer-only "Force offline mode" toggle for the Settings screen.
///
/// Renders only in non-release builds (gated by [kReleaseMode]). When the
/// toggle is on, every subscriber to [onlineStatusProvider] sees the device
/// as offline, regardless of real connectivity.
class ForceOfflineTile extends ConsumerWidget {
  const ForceOfflineTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (kReleaseMode) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final forceOffline = ref.watch(forceOfflineProvider);

    return SwitchListTile(
      secondary: const Icon(Icons.wifi_off_outlined),
      title: Text(l10n.forceOfflineTileLabel),
      subtitle: Text(l10n.forceOfflineTileSubtitle),
      value: forceOffline,
      onChanged: (next) {
        ref.read(forceOfflineProvider.notifier).setOverride(value: next);
      },
    );
  }
}
