import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/force_offline_provider.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../notifications/ui/widgets/notification_settings_parts.dart'
    show NotificationIconSquare;

/// Developer-only "Force offline mode" toggle row (hub pattern `HRow` +
/// `HToggle`) for the More hub's Advanced group.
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

    void set(bool next) =>
        ref.read(forceOfflineProvider.notifier).setOverride(value: next);

    // One screen-reader node for the whole row (also its tap target).
    return MergeSemantics(
      child: HRow(
        leading: const NotificationIconSquare(icon: Icons.wifi_off_rounded),
        title: Text(l10n.forceOfflineTileLabel),
        subtitle: Text(l10n.forceOfflineTileSubtitle),
        onTap: () => set(!forceOffline),
        trailing: HToggle(
          value: forceOffline,
          semanticLabel: l10n.forceOfflineTileLabel,
          onChanged: set,
        ),
      ),
    );
  }
}
