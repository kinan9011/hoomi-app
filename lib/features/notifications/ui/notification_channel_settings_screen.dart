import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/notifications_repository.dart';
import '../models/notification_models.dart';
import 'widgets/notification_settings_parts.dart';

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
      showHToast(context, l10n.notificationChannelsSaved);
      setState(() {
        _draft = updated;
        _isSaving = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      showHToast(
        context,
        userErrorMessage(e, AppLocalizations.of(context)!.commonActionFailed),
        icon: Icons.error_outline_rounded,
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
    return HRow(
      leading: NotificationIconSquare(
        icon: isStart ? Icons.bedtime_outlined : Icons.wb_twilight_rounded,
      ),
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
          ? const NotificationChevron()
          : HIconButton(
              icon: Icons.close_rounded,
              label: l10n.notificationsQuietHoursClear(label),
              onPressed: () => _clearTime(isStart),
            ),
      onTap: () => _pickTime(isStart),
    );
  }

  Widget _switchRow({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) => HRow(
    leading: NotificationIconSquare(icon: icon),
    title: Text(title),
    trailing: HToggle(value: value, onChanged: onChanged, semanticLabel: title),
    onTap: () => onChanged(!value),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    // The backend ignores quiet hours unless both ends are set.
    final halfSet =
        (_draft.quietHoursStart == null) != (_draft.quietHoursEnd == null);

    // The desktop top bar already carries Back, search, bell and Add, which
    // leaves no room for Save at large text: it moves under the settings.
    final desk = context.isExpanded;
    // Full-size (50, not the design's small 40) so the tap target is >= 44.
    final saveButton = HButton(
      full: desk,
      label: l10n.save,
      onPressed: _isLoading || _isSaving ? null : _save,
    );

    final List<Widget> body;
    if (_isLoading) {
      body = [
        notificationColumn(const SizedBox(height: 320, child: LoadingView())),
      ];
    } else if (_loadError != null) {
      body = [
        notificationColumn(
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 320),
            child: ErrorView(message: _loadError!, onRetry: _load),
          ),
        ),
      ];
    } else {
      body = [
        notificationColumn(
          GlassList(
            children: [
              _switchRow(
                icon: Icons.notifications_active_outlined,
                title: l10n.notificationChannelsPushEnabled,
                value: _draft.pushEnabled,
                onChanged: (v) =>
                    setState(() => _draft = _draft.copyWith(pushEnabled: v)),
              ),
              _switchRow(
                icon: Icons.mail_outline_rounded,
                title: l10n.notificationChannelsEmailDigest,
                value: _draft.emailDigestEnabled,
                onChanged: (v) => setState(
                  () => _draft = _draft.copyWith(emailDigestEnabled: v),
                ),
              ),
            ],
          ),
        ),
        notificationColumn(
          SecTitle(title: l10n.notificationChannelsQuietHours),
        ),
        notificationColumn(
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 12),
            child: Text(
              l10n.notificationsQuietHoursHint,
              style: hText(context, 14, color: halfSet ? g.warn.fg : g.inkSoft),
            ),
          ),
        ),
        notificationColumn(
          GlassList(
            children: [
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
        if (desk)
          notificationColumn(
            Padding(padding: const EdgeInsets.only(top: 24), child: saveButton),
          ),
      ];
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: GlassTopBar(
          leading: TopBarLeading.back,
          onLeading: () => notificationBack(context, Routes.more_),
          actions: desk
              ? null
              : [
                  // Capped so a long label at large text ellipsizes.
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.sizeOf(context).width * 0.45,
                    ),
                    child: saveButton,
                  ),
                ],
        ),
        children: [
          notificationColumn(BigTitle(title: l10n.notificationChannelsTitle)),
          if (_isSaving)
            notificationColumn(
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: LinearProgressIndicator(minHeight: 2),
              ),
            ),
          ...body,
        ],
      ),
    );
  }
}
