import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/security_controller.dart';
import 'widgets/security_auth_links_section.dart';
import 'widgets/security_danger_zone.dart';
import 'widgets/security_events_section.dart';
import 'widgets/security_sessions_section.dart';
import 'widgets/security_totp_section.dart';
import 'widgets/security_webauthn_section.dart';

/// `/profile/security`: sign-in methods (2FA, passkeys, linked accounts),
/// sessions, security events and account deletion (Hub / settings pattern).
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
    final notifier = ref.read(securityControllerProvider.notifier);

    // The screen draws its own glass top bar (the route is standalone), so
    // the old Material appBar stays out:
    // appBar: widget.showAppBar ? _buildAppBar(context) : null,
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context, actions: const []),
        onRefresh: notifier.load,
        children: [
          BigTitle(
            title: l10n.securityTitle,
            subtitle: l10n.securityPageDescription,
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              final expanded = constraints.maxWidth >= 840;
              final authentication = _SecurityColumn(
                title: l10n.securityAuthenticationSection,
                children: [
                  const SecurityTotpSection(),
                  // Always mounted: the section hides itself only when there
                  // are no passkeys AND this platform can't add one, so "Add a
                  // passkey" is reachable with 0 passkeys.
                  const SecurityWebAuthnSection(),
                  const SecurityAuthLinksSection(),
                ],
              );
              final activity = _SecurityColumn(
                title: l10n.securityActivitySection,
                children: const [
                  SecuritySessionsSection(),
                  SecurityEventsSection(),
                  SecurityDangerZone(),
                ],
              );

              if (!expanded) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [authentication, activity],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: authentication),
                  const SizedBox(width: HoomiSpacing.xl),
                  Expanded(child: activity),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SecurityColumn extends StatelessWidget {
  const _SecurityColumn({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: title),
        for (var index = 0; index < children.length; index++) ...[
          children[index],
          if (index != children.length - 1)
            const SizedBox(height: HoomiSpacing.md),
        ],
      ],
    );
  }
}
