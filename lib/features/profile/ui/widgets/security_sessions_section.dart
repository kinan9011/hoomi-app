import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../core/widgets/settings_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';
import '../../models/security_models.dart';

class SecuritySessionsSection extends ConsumerStatefulWidget {
  const SecuritySessionsSection({super.key});

  @override
  ConsumerState<SecuritySessionsSection> createState() =>
      _SecuritySessionsSectionState();
}

class _SecuritySessionsSectionState
    extends ConsumerState<SecuritySessionsSection> {
  bool _loaded = false;

  void _onExpansionChanged(bool expanded) {
    if (!expanded || _loaded) return;
    _loaded = true;
    ref.read(securityControllerProvider.notifier).loadSessions();
  }

  Future<void> _revokeSession(UserSession session) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.logout,
        title: l10n.securityRevokeSessionTitle,
        description: l10n.securityRevokeSessionDeviceBody(
          _deviceLabel(session, l10n),
        ),
        destructiveLabel: l10n.securityRevoke,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          final notifier = ref.read(securityControllerProvider.notifier);
          await notifier.revokeSession(session.id);
          if (!mounted) return;
          final failed =
              ref.read(securityControllerProvider).sectionError != null;
          if (!failed) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.securitySessionRevoked)),
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final sessions = ref.watch(
      securityControllerProvider.select((state) => state.sessions),
    );

    return SettingsCard(
      children: [
        ExpansionTile(
          leading: const Icon(Icons.devices_outlined),
          title: Text(
            l10n.securityActiveSessions,
            style: HoomiOneUi.mainList(context)?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          onExpansionChanged: _onExpansionChanged,
          children: [
            sessions.when(
              loading: () => const _SectionProgress(),
              error: (_, _) => Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: HoomiInlineErrorBanner(
                  message: l10n.securityFailedToLoadSessions,
                  retryLabel: l10n.securitySessionsRetry,
                  onRetry: () => ref
                      .read(securityControllerProvider.notifier)
                      .loadSessions(),
                ),
              ),
              data: (items) {
                if (!_loaded) return const SizedBox.shrink();
                if (items.isEmpty) {
                  return _SectionMessage(
                    icon: Icons.devices_other_outlined,
                    message: l10n.securityNoActiveSessions,
                  );
                }
                return Column(
                  children: [
                    for (final session in items)
                      _SessionTile(
                        key: ValueKey(session.id),
                        session: session,
                        onRevoke: () => _revokeSession(session),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _SessionTile extends StatelessWidget {
  const _SessionTile({
    super.key,
    required this.session,
    required this.onRevoke,
  });

  final UserSession session;
  final VoidCallback onRevoke;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final metadata = <String>[
      if (session.ipAddress.isNotEmpty) session.ipAddress,
      if (session.expiresAt != null)
        l10n.securitySessionExpires(_formatDate(context, session.expiresAt!)),
    ];

    return ListTile(
      contentPadding: const EdgeInsetsDirectional.only(
        start: HoomiSpacing.md,
        end: HoomiSpacing.xs,
      ),
      leading: Icon(
        session.isCurrent ? Icons.phone_android : Icons.devices_other,
        color: session.isCurrent ? theme.colorScheme.primary : null,
      ),
      title: Text(
        _deviceLabel(session, l10n),
        style: theme.textTheme.bodyMedium,
      ),
      subtitle: metadata.isEmpty ? null : Text(metadata.join(' · ')),
      trailing: session.isCurrent
          ? HoomiStatusPill(
              label: l10n.securityThisDevice,
              color: theme.colorScheme.primary,
            )
          : IconButton(
              icon: Icon(Icons.logout, color: theme.colorScheme.error),
              tooltip: l10n.securityRevokeSessionTooltip,
              onPressed: onRevoke,
            ),
    );
  }

  String _formatDate(BuildContext context, DateTime date) => DateFormat.yMMMd(
        Localizations.localeOf(context).toLanguageTag(),
      ).format(date);
}

String _deviceLabel(UserSession session, AppLocalizations l10n) {
  final device = session.deviceLabel?.trim();
  if (device != null && device.isNotEmpty) return device;
  final agent = session.userAgent.trim();
  if (agent.isNotEmpty) return agent;
  return l10n.securityUnknownDevice;
}

class _SectionProgress extends StatelessWidget {
  const _SectionProgress();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(HoomiSpacing.lg),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class _SectionMessage extends StatelessWidget {
  const _SectionMessage({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Column(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.onSurfaceVariant),
          const SizedBox(height: HoomiSpacing.sm),
          Text(message, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
