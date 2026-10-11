import 'package:flutter/material.dart';
import '../../../core/api/app_exception.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../data/notifications_repository.dart';
import '../models/notification_models.dart';

class NotificationChannelSettingsScreen extends ConsumerStatefulWidget {
  const NotificationChannelSettingsScreen({super.key});

  @override
  ConsumerState<NotificationChannelSettingsScreen> createState() =>
      _NotificationChannelSettingsScreenState();
}

class _NotificationChannelSettingsScreenState
    extends ConsumerState<NotificationChannelSettingsScreen> {
  late NotificationChannelSettings _draft;
  bool _isLoading = true;
  bool _isSaving = false;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _draft = const NotificationChannelSettings();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    try {
      final loaded = await ref
          .read(notificationsRepositoryProvider)
          .fetchChannelSettings();
      if (!mounted) return;
      setState(() {
        _draft = loaded;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadError = userErrorMessage(
          e,
          AppLocalizations.of(context)!.commonActionFailed,
        );
        _isLoading = false;
      });
    }
  }

  Future<void> _save() async {
    setState(() => _isSaving = true);
    try {
      final updated = await ref
          .read(notificationsRepositoryProvider)
          .updateChannelSettings(_draft);
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.notificationChannelsSaved)));
      setState(() {
        _draft = updated;
        _isSaving = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            userErrorMessage(
              e,
              AppLocalizations.of(context)!.commonActionFailed,
            ),
          ),
        ),
      );
    }
  }

  TimeOfDay? _parseHHmm(String? value) {
    if (value == null) return null;
    final parts = value.split(':');
    if (parts.length != 2) return null;
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null) return null;
    if (h < 0 || h > 23 || m < 0 || m > 59) return null;
    return TimeOfDay(hour: h, minute: m);
  }

  String? _formatHHmm(TimeOfDay? tod) {
    if (tod == null) return null;
    return '${tod.hour.toString().padLeft(2, '0')}:${tod.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _pickTime(bool isStart) async {
    final current = isStart
        ? _parseHHmm(_draft.quietHoursStart)
        : _parseHHmm(_draft.quietHoursEnd);
    final picked = await showTimePicker(
      context: context,
      initialTime: current ?? const TimeOfDay(hour: 22, minute: 0),
    );
    if (picked == null) return;
    setState(() {
      if (isStart) {
        _draft = _draft.copyWith(quietHoursStart: _formatHHmm(picked));
      } else {
        _draft = _draft.copyWith(quietHoursEnd: _formatHHmm(picked));
      }
    });
  }

  void _clearTime(bool isStart) {
    setState(() {
      if (isStart) {
        _draft = _draft.copyWith(quietHoursStart: null);
      } else {
        _draft = _draft.copyWith(quietHoursEnd: null);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.notificationChannelsTitle),
        actions: [
          TextButton(
            onPressed: _isLoading || _isSaving ? null : _save,
            child: _isSaving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.save),
          ),
        ],
      ),
      body: SafeArea(
        child: _isLoading
            ? const LoadingView()
            : _loadError != null
            ? Column(
                children: [
                  AuthErrorBanner(message: _loadError!),
                  Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: FilledButton(
                      onPressed: _load,
                      child: const Text('Retry'),
                    ),
                  ),
                ],
              )
            : ListView(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
                children: [
                  SwitchListTile(
                    title: Text(l10n.notificationChannelsPushEnabled),
                    value: _draft.pushEnabled,
                    onChanged: (v) => setState(
                      () => _draft = _draft.copyWith(pushEnabled: v),
                    ),
                  ),
                  SwitchListTile(
                    title: Text(l10n.notificationChannelsEmailDigest),
                    value: _draft.emailDigestEnabled,
                    onChanged: (v) => setState(
                      () => _draft = _draft.copyWith(emailDigestEnabled: v),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.md,
                    ),
                    child: Text(
                      l10n.notificationChannelsQuietHours,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.inkSoft,
                      ),
                    ),
                  ),
                  ListTile(
                    title: Text(l10n.notificationChannelsQuietHoursStart),
                    subtitle: Text(
                      _draft.quietHoursStart ??
                          l10n.notificationChannelsQuietHoursOff,
                    ),
                    trailing: _draft.quietHoursStart == null
                        ? const Icon(Icons.chevron_right)
                        : IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => _clearTime(true),
                          ),
                    onTap: () => _pickTime(true),
                  ),
                  ListTile(
                    title: Text(l10n.notificationChannelsQuietHoursEnd),
                    subtitle: Text(
                      _draft.quietHoursEnd ??
                          l10n.notificationChannelsQuietHoursOff,
                    ),
                    trailing: _draft.quietHoursEnd == null
                        ? const Icon(Icons.chevron_right)
                        : IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => _clearTime(false),
                          ),
                    onTap: () => _pickTime(false),
                  ),
                ],
              ),
      ),
    );
  }
}
