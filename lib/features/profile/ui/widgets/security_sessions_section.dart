import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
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
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Revoke session?'),
        content: Text(
          'This will sign out the device: '
          '${session.deviceLabel ?? 'Unknown device'}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(ctx).colorScheme.error,
            ),
            child: const Text('Revoke'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await ref.read(securityRepositoryProvider).revokeSession(session.id);
    if (!mounted) return;
    setState(() {
      _sessionsFuture = ref.read(securityRepositoryProvider).fetchSessions();
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Session revoked')));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ExpansionTile(
      leading: const Icon(Icons.devices_outlined),
      title: Text('Active Sessions', style: theme.textTheme.titleMedium),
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
                    'Failed to load sessions',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                  ),
                );
              }
              final sessions = snapshot.data ?? [];
              if (sessions.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: Center(child: Text('No active sessions')),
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
    final label = session.deviceLabel ?? 'Unknown device';
    final expires = session.expiresAt != null
        ? 'Expires ${_formatDate(session.expiresAt!)}'
        : session.ipAddress.isNotEmpty
        ? session.ipAddress
        : '';

    return ListTile(
      leading: const Icon(Icons.phone_android_outlined),
      title: Text(label, style: theme.textTheme.bodyMedium),
      subtitle: expires.isNotEmpty ? Text(expires) : null,
      trailing: session.isCurrent
          ? Chip(
              label: const Text('This device'),
              visualDensity: VisualDensity.compact,
            )
          : IconButton(
              icon: Icon(Icons.logout, color: theme.colorScheme.error),
              tooltip: 'Revoke session',
              onPressed: onRevoke,
            ),
    );
  }

  String _formatDate(DateTime dt) =>
      '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
}
