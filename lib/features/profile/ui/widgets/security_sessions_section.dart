import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/loading_view.dart';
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
          final ok = await ref
              .read(securityControllerProvider.notifier)
              .revokeSession(session.id);
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                ok ? l10n.securitySessionRevoked : l10n.securityActionError,
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _revokeOthers() async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.logout,
        title: l10n.profileSessionsSignOutOthers,
        description: l10n.profileSessionsSignOutOthersBody,
        destructiveLabel: l10n.profileSessionsSignOutOthers,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          final revoked = await ref
              .read(securityControllerProvider.notifier)
              .revokeOtherSessions();
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                revoked == null
                    ? l10n.securityActionError
                    : l10n.profileSessionsSignedOutOthers(revoked),
              ),
            ),
          );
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
            style: HoomiOneUi.mainList(
              context,
            )?.copyWith(fontWeight: FontWeight.w600),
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
                if (items.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.devices_other_outlined,
                    title: l10n.securityNoActiveSessions,
                  );
                }
                // Current device first, then most recent sign-in.
                final sorted = [...items]
                  ..sort((a, b) {
                    if (a.isCurrent != b.isCurrent) return a.isCurrent ? -1 : 1;
                    return b.createdAt.compareTo(a.createdAt);
                  });
                return Column(
                  children: [
                    for (final session in sorted)
                      _SessionTile(
                        key: ValueKey(session.id),
                        session: session,
                        onRevoke: () => _revokeSession(session),
                      ),
                    if (sorted.any((session) => !session.isCurrent))
                      Padding(
                        padding: const EdgeInsets.all(HoomiSpacing.md),
                        child: OutlinedButton.icon(
                          key: const Key('security.sessions.revokeOthers'),
                          icon: const Icon(Icons.logout),
                          label: Text(
                            l10n.profileSessionsSignOutOthers,
                            textAlign: TextAlign.center,
                          ),
                          onPressed: _revokeOthers,
                        ),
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
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      // The "this device" pill sits under the title, not in `trailing`, so a
      // long translation or large text can't squeeze the title to one letter
      // per line.
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (metadata.isNotEmpty) Text(metadata.join(' · ')),
          if (session.isCurrent) ...[
            const SizedBox(height: HoomiSpacing.xs),
            HoomiStatusPill(
              label: l10n.securityThisDevice,
              color: theme.colorScheme.primary,
            ),
          ],
        ],
      ),
      trailing: session.isCurrent
          ? null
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
  if (agent.isNotEmpty) return summarizeUserAgent(agent);
  return l10n.securityUnknownDevice;
}

/// `Mozilla/5.0 (Linux; Android 15; …) Chrome/129 …` → `Chrome · Android`.
/// Fallback for sessions without a `deviceLabel` (web sign-ins, old tokens).
/// ponytail: substring sniffing, not a UA parser; unknown agents pass through.
@visibleForTesting
String summarizeUserAgent(String agent) {
  if (agent.startsWith('Dart/')) return 'Hoomi app';
  String? first(List<(String, String)> rules) {
    for (final (needle, name) in rules) {
      if (agent.contains(needle)) return name;
    }
    return null;
  }

  // Order matters: Edge/Opera UAs also contain "Chrome", Chrome contains "Safari".
  final browser = first(const [
    ('Edg/', 'Edge'),
    ('OPR/', 'Opera'),
    ('Firefox/', 'Firefox'),
    ('Chrome/', 'Chrome'),
    ('Safari/', 'Safari'),
  ]);
  final os = first(const [
    ('Android', 'Android'),
    ('iPhone', 'iPhone'),
    ('iPad', 'iPad'),
    ('Windows', 'Windows'),
    ('Mac OS X', 'macOS'),
    ('CrOS', 'ChromeOS'),
    ('Linux', 'Linux'),
  ]);
  final parts = [?browser, ?os];
  return parts.isEmpty ? agent : parts.join(' · ');
}

class _SectionProgress extends StatelessWidget {
  const _SectionProgress();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(HoomiSpacing.lg),
      child: LoadingView(),
    );
  }
}
