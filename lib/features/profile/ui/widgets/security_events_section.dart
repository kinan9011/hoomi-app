import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';
import '../../models/security_models.dart';
import 'security_method_card.dart';

class SecurityEventsSection extends ConsumerStatefulWidget {
  const SecurityEventsSection({super.key});

  @override
  ConsumerState<SecurityEventsSection> createState() =>
      _SecurityEventsSectionState();
}

class _SecurityEventsSectionState extends ConsumerState<SecurityEventsSection> {
  bool _loaded = false;
  bool _loadingMore = false;

  Future<void> _loadMore() async {
    setState(() => _loadingMore = true);
    final ok = await ref
        .read(securityControllerProvider.notifier)
        .loadMoreSecurityEvents();
    if (!mounted) return;
    setState(() => _loadingMore = false);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.securityFailedToLoadEvents,
          ),
        ),
      );
    }
  }

  void _onExpansionChanged(bool expanded) {
    if (!expanded || _loaded) return;
    _loaded = true;
    ref.read(securityControllerProvider.notifier).loadSecurityEvents();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final events = ref.watch(
      securityControllerProvider.select((state) => state.securityEvents),
    );
    final hasMore = ref.watch(
      securityControllerProvider.select((state) => state.hasMoreEvents),
    );

    return SecurityExpandable(
      icon: Icons.history_outlined,
      title: l10n.securityRecentEvents,
      onExpansionChanged: _onExpansionChanged,
      child: events.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(HoomiSpacing.lg),
          child: LoadingView(),
        ),
        error: (_, _) => Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: HoomiInlineErrorBanner(
            message: l10n.securityFailedToLoadEvents,
            retryLabel: l10n.securityEventsRetry,
            onRetry: () => ref
                .read(securityControllerProvider.notifier)
                .loadSecurityEvents(),
          ),
        ),
        data: (items) {
          if (items.isEmpty) {
            return EmptyStateView(
              icon: Icons.shield_outlined,
              title: l10n.securityNoRecentEvents,
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, event) in items.indexed)
                _EventTile(
                  key: ValueKey(event.id),
                  event: event,
                  divider: i > 0,
                ),
              if (hasMore)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.sm,
                  ),
                  child: _loadingMore
                      ? const LoadingView()
                      : HButton.ghost(
                          key: const Key('security.events.more'),
                          label: l10n.profileEventsShowMore,
                          full: true,
                          onPressed: _loadMore,
                        ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({super.key, required this.event, this.divider = false});

  final SecurityEvent event;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final metadata = <String>[
      if (event.ipAddress.isNotEmpty) event.ipAddress,
      DateFormat.yMMMd(
        Localizations.localeOf(context).toLanguageTag(),
      ).add_jm().format(event.createdAt),
    ];

    final (icon, label) = _describe(event.eventType, l10n);
    return HRow(
      divider: divider,
      leading: ProfileIconSquare(icon),
      title: Text(label),
      subtitle: Text(metadata.join(' · ')),
    );
  }

  /// Backend enum: `ent/schema/security_event.go` `event_type`.
  static (IconData, String) _describe(String type, AppLocalizations l10n) {
    return switch (type.toLowerCase()) {
      'login' ||
      'login_success' => (Icons.login, l10n.securityEventLoginSuccess),
      'password_changed' => (Icons.password, l10n.securityEventPasswordChanged),
      'two_factor_enabled' => (
        Icons.verified_user_outlined,
        l10n.securityEventTwoFactorEnabled,
      ),
      'two_factor_disabled' => (
        Icons.gpp_maybe_outlined,
        l10n.securityEventTwoFactorDisabled,
      ),
      'recovery_codes_regenerated' => (
        Icons.key_outlined,
        l10n.securityEventRecoveryCodesRegenerated,
      ),
      'linked_account_added' => (
        Icons.link,
        l10n.securityEventLinkedAccountAdded,
      ),
      'linked_account_removed' => (
        Icons.link_off,
        l10n.securityEventLinkedAccountRemoved,
      ),
      'email_changed' => (Icons.alternate_email, l10n.profileEventEmailChanged),
      'session_revoked' => (Icons.logout, l10n.profileEventSessionRevoked),
      'login_failed' => (
        Icons.no_accounts_outlined,
        l10n.profileEventLoginFailed,
      ),
      'passkey_added' => (Icons.fingerprint, l10n.profileEventPasskeyAdded),
      'passkey_removed' => (
        Icons.fingerprint_outlined,
        l10n.profileEventPasskeyRemoved,
      ),
      _ => (Icons.shield_outlined, l10n.securityEventUnknown),
    };
  }
}
