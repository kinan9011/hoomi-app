import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../data/security_controller.dart';
import '../models/security_models.dart';
import 'widgets/security_auth_links_section.dart';
import 'widgets/security_danger_zone.dart';
import 'widgets/security_totp_section.dart';
import 'widgets/security_webauthn_section.dart';

class SecurityScreen extends ConsumerStatefulWidget {
  const SecurityScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends ConsumerState<SecurityScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(securityControllerProvider);
    final notifier = ref.read(securityControllerProvider.notifier);

    return ResponsiveScaffold(
      maxContentWidth: HoomiOneUi.detailMaxContentWidth,
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this title and
      // navigation action single-source.
      appBar: AppBar(title: Text(l10n.securityTitle)),
      body: RefreshIndicator(
        onRefresh: () async {
          await notifier.load();
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (state.sectionError != null)
                AuthErrorBanner(message: state.sectionError!),
              const SecurityTotpSection(),
              const SizedBox(height: HoomiSpacing.lg),
              const SecurityWebAuthnSection(),
              const SizedBox(height: HoomiSpacing.lg),
              const SecurityAuthLinksSection(),
              const SizedBox(height: HoomiSpacing.lg),
              _SessionsExpansionTile(notifier: notifier, state: state),
              const SizedBox(height: HoomiSpacing.sm),
              _SecurityEventsExpansionTile(notifier: notifier, state: state),
              const SizedBox(height: HoomiSpacing.lg),
              const SecurityDangerZone(),
              const SizedBox(height: HoomiSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Active Sessions ────────────────────────────────────────────────────────────

class _SessionsExpansionTile extends StatefulWidget {
  const _SessionsExpansionTile({required this.notifier, required this.state});

  final SecurityController notifier;
  final SecurityState state;

  @override
  State<_SessionsExpansionTile> createState() => _SessionsExpansionTileState();
}

class _SessionsExpansionTileState extends State<_SessionsExpansionTile> {
  bool _loaded = false;

  void _onExpand(bool expanded) {
    if (expanded && !_loaded) {
      _loaded = true;
      widget.notifier.loadSessions();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: EdgeInsets.zero,
      color: colors.surfaceAlt,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: ExpansionTile(
        leading: const Icon(Icons.devices_outlined),
        title: Text(l10n.securityActiveSessions),
        onExpansionChanged: _onExpand,
        children: [
          widget.state.sessions.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(HoomiSpacing.md),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Text(
                l10n.securityFailedToLoadSessions,
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ),
            data: (sessions) {
              if (sessions.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Text(l10n.securityNoActiveSessions),
                );
              }
              return Column(
                children: sessions
                    .map(
                      (s) =>
                          _SessionTile(session: s, notifier: widget.notifier),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SessionTile extends StatelessWidget {
  const _SessionTile({required this.session, required this.notifier});

  final UserSession session;
  final SecurityController notifier;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final label =
        (session.deviceLabel?.isNotEmpty == true
            ? session.deviceLabel!
            : null) ??
        (session.userAgent.isNotEmpty
            ? session.userAgent
            : l10n.securityUnknownDevice);
    return ListTile(
      leading: Icon(
        session.isCurrent ? Icons.phone_android : Icons.devices_other,
        color: session.isCurrent ? theme.colorScheme.primary : null,
      ),
      title: Text(
        label.length > 40 ? '${label.substring(0, 40)}…' : label,
        style: theme.textTheme.bodyMedium,
      ),
      subtitle: Text(
        [
          if (session.ipAddress.isNotEmpty) session.ipAddress,
          if (session.isCurrent) l10n.securityThisDevice,
        ].join(' · '),
        style: theme.textTheme.bodySmall,
      ),
      trailing: session.isCurrent
          ? null
          : TextButton(
              onPressed: () => _confirmRevoke(context),
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.error,
              ),
              child: Text(l10n.securityRevoke),
            ),
    );
  }

  Future<void> _confirmRevoke(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) => ConfirmDeleteSheet(
        icon: Icons.logout,
        title: l10n.securityRevokeSessionTitle,
        description: l10n.securityRevokeSessionBody,
        destructiveLabel: l10n.securityRevoke,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          await notifier.revokeSession(session.id);
        },
      ),
    );
  }
}

// ── Security Events ───────────────────────────────────────────────────────────

class _SecurityEventsExpansionTile extends StatefulWidget {
  const _SecurityEventsExpansionTile({
    required this.notifier,
    required this.state,
  });

  final SecurityController notifier;
  final SecurityState state;

  @override
  State<_SecurityEventsExpansionTile> createState() =>
      _SecurityEventsExpansionTileState();
}

class _SecurityEventsExpansionTileState
    extends State<_SecurityEventsExpansionTile> {
  bool _loaded = false;

  void _onExpand(bool expanded) {
    if (expanded && !_loaded) {
      _loaded = true;
      widget.notifier.loadSecurityEvents();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: EdgeInsets.zero,
      color: colors.surfaceAlt,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: ExpansionTile(
        leading: const Icon(Icons.history_outlined),
        title: Text(l10n.securityRecentEvents),
        onExpansionChanged: _onExpand,
        children: [
          widget.state.securityEvents.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(HoomiSpacing.md),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Text(
                l10n.securityFailedToLoadEvents,
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ),
            data: (events) {
              if (events.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Text(l10n.securityNoRecentEvents),
                );
              }
              return Column(
                children: events
                    .take(5)
                    .map((e) => _EventTile(event: e))
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.event});

  final SecurityEvent event;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      leading: const Icon(Icons.security_outlined),
      title: Text(
        event.eventType.replaceAll('_', ' '),
        style: theme.textTheme.bodyMedium,
      ),
      subtitle: Text(
        [
          if (event.ipAddress.isNotEmpty) event.ipAddress,
          _formatDate(event.createdAt, AppLocalizations.of(context)!),
        ].join(' · '),
        style: theme.textTheme.bodySmall,
      ),
    );
  }

  String _formatDate(DateTime dt, AppLocalizations l10n) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inDays > 0) return l10n.securityDaysAgo(diff.inDays);
    if (diff.inHours > 0) return l10n.securityHoursAgo(diff.inHours);
    return l10n.securityMinutesAgo(diff.inMinutes);
  }
}
