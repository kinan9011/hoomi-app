import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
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
          AppLocalizations.of(context)!.notificationChannelsLoadError,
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

  Widget _quietHoursTile(
    BuildContext context, {
    required String label,
    required String? value,
    required bool isStart,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final time = _parseHHmm(value);
    return ListTile(
      title: Text(label),
      subtitle: Text(
        time == null
            ? l10n.notificationChannelsQuietHoursOff
            : MaterialLocalizations.of(context).formatTimeOfDay(
                time,
                alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(
                  context,
                ),
              ),
      ),
      trailing: value == null
          ? const Icon(Icons.chevron_right)
          : IconButton(
              icon: const Icon(Icons.close),
              tooltip: l10n.notificationsQuietHoursClear(label),
              onPressed: () => _clearTime(isStart),
            ),
      onTap: () => _pickTime(isStart),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    // The backend ignores quiet hours unless both ends are set.
    final halfSet =
        (_draft.quietHoursStart == null) != (_draft.quietHoursEnd == null);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.notificationChannelsTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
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
            ? ErrorView(message: _loadError!, onRetry: _load)
            : Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: ListView(
                    padding: const EdgeInsets.symmetric(
                      vertical: HoomiSpacing.md,
                    ),
                    children: [
                      SwitchListTile.adaptive(
                        title: Text(l10n.notificationChannelsPushEnabled),
                        value: _draft.pushEnabled,
                        onChanged: (v) => setState(
                          () => _draft = _draft.copyWith(pushEnabled: v),
                        ),
                      ),
                      SwitchListTile.adaptive(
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
                        child: Semantics(
                          header: true,
                          child: Text(
                            l10n.notificationChannelsQuietHours,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colors.inkSoft,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          HoomiSpacing.md,
                          HoomiSpacing.xs,
                          HoomiSpacing.md,
                          0,
                        ),
                        child: Text(
                          l10n.notificationsQuietHoursHint,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: halfSet ? colors.warning : colors.inkSoft,
                          ),
                        ),
                      ),
                      _quietHoursTile(
                        context,
                        label: l10n.notificationChannelsQuietHoursStart,
                        value: _draft.quietHoursStart,
                        isStart: true,
                      ),
                      _quietHoursTile(
                        context,
                        label: l10n.notificationChannelsQuietHoursEnd,
                        value: _draft.quietHoursEnd,
                        isStart: false,
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
