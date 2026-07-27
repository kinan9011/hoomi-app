import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_repository.dart';
import '../../models/security_models.dart';

class SecuritySessionsSection extends ConsumerStatefulWidget {
  const SecuritySessionsSection({super.key});

  @override
  ConsumerState<SecuritySessionsSection> createState() =>
      _SecuritySessionsSectionState();
}

class _SecuritySessionsSectionState
    extends ConsumerState<SecuritySessionsSection> {
  bool _expanded = false;
  Future<List<UserSession>>? _sessionsFuture;

  void _onExpansionChanged(bool expanded) {
    setState(() {
      _expanded = expanded;
      if (expanded && _sessionsFuture == null) {
        _sessionsFuture = ref.read(securityRepositoryProvider).fetchSessions();
      }
    });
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
          session.deviceLabel ?? l10n.securityUnknownDevice,
        ),
        destructiveLabel: l10n.securityRevoke,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          await ref.read(securityRepositoryProvider).revokeSession(session.id);
          if (!mounted) return;
          setState(() {
            _sessionsFuture = ref
                .read(securityRepositoryProvider)
                .fetchSessions();
          });
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.securitySessionRevoked)));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return ExpansionTile(
      leading: const Icon(Icons.devices_outlined),
      title: Text(
        l10n.securityActiveSessions,
        style: theme.textTheme.titleMedium,
      ),
      onExpansionChanged: _onExpansionChanged,
      children: [
        if (!_expanded)
          const SizedBox.shrink()
        else
          FutureBuilder<List<UserSession>>(
            future: _sessionsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (snapshot.hasError) {
                return Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Text(
                    l10n.securityFailedToLoadSessions,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                );
              }
              final sessions = snapshot.data ?? [];
              if (sessions.isEmpty) {
                return Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: Center(child: Text(l10n.securityNoActiveSessions)),
                );
              }
              return Column(
                children: sessions
                    .map(
                      (s) => _SessionTile(
                        session: s,
                        onRevoke: () => _revokeSession(s),
                      ),
                    )
                    .toList(),
              );
            },
          ),
      ],
    );
  }
}

class _SessionTile extends StatelessWidget {
  const _SessionTile({required this.session, required this.onRevoke});

  final UserSession session;
  final VoidCallback onRevoke;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final label = session.deviceLabel ?? l10n.securityUnknownDevice;
    final expires = session.expiresAt != null
        ? l10n.securitySessionExpires(_formatDate(context, session.expiresAt!))
        : session.ipAddress.isNotEmpty
        ? session.ipAddress
        : '';

    return ListTile(
      leading: const Icon(Icons.phone_android_outlined),
      title: Text(label, style: theme.textTheme.bodyMedium),
      subtitle: expires.isNotEmpty ? Text(expires) : null,
      trailing: session.isCurrent
          ? Chip(
              label: Text(l10n.securityThisDevice),
              visualDensity: VisualDensity.compact,
            )
          : IconButton(
              icon: Icon(Icons.logout, color: theme.colorScheme.error),
              tooltip: l10n.securityRevokeSessionTooltip,
              onPressed: onRevoke,
            ),
    );
  }

  String _formatDate(BuildContext context, DateTime dt) => DateFormat.yMMMd(
    Localizations.localeOf(context).toLanguageTag(),
  ).format(dt);
}
