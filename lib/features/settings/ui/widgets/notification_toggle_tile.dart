import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/env.dart';
import '../../../../core/logging/logs.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../features/settings/data/theme_mode_notifier.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../notifications/ui/widgets/notification_settings_parts.dart'
    show NotificationIconSquare;

/// Hub row (`HRow` + `HToggle`) for in-app notification banners. Persists to
/// SharedPreferences ([Env.keyNotificationsEnabled]); `NotificationService`
/// skips the foreground banner while it is off. Local only: the OS still
/// shows pushes that arrive while the app is in the background.
class NotificationToggleTile extends ConsumerStatefulWidget {
  const NotificationToggleTile({super.key});

  @override
  ConsumerState<NotificationToggleTile> createState() =>
      _NotificationToggleTileState();
}

class _NotificationToggleTileState
    extends ConsumerState<NotificationToggleTile> {
  bool _enabled = true;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadPreference();
  }

  Future<void> _loadPreference() async {
    try {
      final store = ref.read(appPreferencesStoreProvider);
      final value = await store.getString(Env.keyNotificationsEnabled);
      if (mounted) {
        setState(() {
          // Default to true when absent; false only when explicitly stored as 'false'
          _enabled = value != 'false';
          _loaded = true;
        });
      }
    } catch (e) {
      printLog('[NotificationToggleTile] _loadPreference: $e');
      if (mounted) {
        setState(() {
          _enabled = true;
          _loaded = true;
        });
      }
    }
  }

  Future<void> _toggle(bool value) async {
    setState(() => _enabled = value);
    try {
      final store = ref.read(appPreferencesStoreProvider);
      await store.setString(Env.keyNotificationsEnabled, value.toString());
    } catch (e) {
      printLog('[NotificationToggleTile] _toggle: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (!_loaded) {
      return const SizedBox.shrink();
    }

    // One screen-reader node for the whole row (also its tap target).
    return MergeSemantics(
      child: HRow(
        leading: const NotificationIconSquare(
          icon: Icons.notifications_active_rounded,
        ),
        title: Text(l10n.notificationsToggleLabel),
        subtitle: Text(l10n.notificationsToggleDescription),
        onTap: () => _toggle(!_enabled),
        trailing: HToggle(
          value: _enabled,
          semanticLabel: l10n.notificationsToggleLabel,
          onChanged: _toggle,
        ),
      ),
    );
  }
}
