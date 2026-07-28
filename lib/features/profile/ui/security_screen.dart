import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../data/security_controller.dart';
import 'widgets/security_auth_links_section.dart';
import 'widgets/security_danger_zone.dart';
import 'widgets/security_events_section.dart';
import 'widgets/security_sessions_section.dart';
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
    final notifier = ref.read(securityControllerProvider.notifier);
    final hasActionError = ref.watch(
      securityControllerProvider.select((state) => state.sectionError != null),
    );

    return ResponsiveScaffold(
      maxContentWidth: HoomiOneUi.detailMaxContentWidth,
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this title and
      // navigation action single-source.
      appBar: AppBar(title: Text(l10n.securityTitle)),
      body: RefreshIndicator(
        onRefresh: notifier.load,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // When optional app bar support is enabled, hide this page header so the
                    // title and navigation action remain single-source.
                    HoomiOneUiViewingHeader(
                      title: l10n.securityTitle,
                      subtitle: l10n.securityPageDescription,
                    ),
                    if (hasActionError) ...[
                      HoomiInlineErrorBanner(
                        message: l10n.securityActionError,
                        retryLabel: l10n.securityLoadRetry,
                        onRetry: notifier.load,
                      ),
                      const SizedBox(height: HoomiSpacing.lg),
                    ],
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final expanded = constraints.maxWidth >= 840;
                        final authentication = _SecurityColumn(
                          title: l10n.securityAuthenticationSection,
                          children: const [
                            SecurityTotpSection(),
                            SecurityWebAuthnSection(),
                            SecurityAuthLinksSection(),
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
                            children: [
                              authentication,
                              const SizedBox(height: HoomiSpacing.xl),
                              activity,
                            ],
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
                    const SizedBox(height: HoomiSpacing.xl),
                  ],
                ),
              ),
            ),
          ],
        ),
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
        Text(
          title,
          style: HoomiOneUi.title(context)?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        for (var index = 0; index < children.length; index++) ...[
          children[index],
          if (index != children.length - 1)
            const SizedBox(height: HoomiSpacing.lg),
        ],
      ],
    );
  }
}
