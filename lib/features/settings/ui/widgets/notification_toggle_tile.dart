import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/env.dart';
import '../../../../core/logging/logs.dart';
import '../../../../features/settings/data/theme_mode_notifier.dart';
import '../../../../l10n/app_localizations.dart';

/// A settings tile that provides a master toggle for push notifications.
/// Persists the enabled state to SharedPreferences via [appPreferencesStoreProvider].
/// No backend call in Phase 8 — local preference only.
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
      final value = await store.getString(environment['KEY_NOTIFICATIONS_ENABLED'] as String);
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
      await store.setString(environment['KEY_NOTIFICATIONS_ENABLED'] as String, value.toString());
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

    return SwitchListTile(
      title: Text(l10n.notificationsToggleLabel),
      subtitle: Text(l10n.notificationsToggleDescription),
      value: _enabled,
      onChanged: _toggle,
    );
  }
}
