import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../data/security_controller.dart';
import 'widgets/security_auth_links_section.dart';
import 'widgets/security_danger_zone.dart';
import 'widgets/security_totp_section.dart';
import 'widgets/security_webauthn_section.dart';

class SecurityScreen extends ConsumerStatefulWidget {
  const SecurityScreen({super.key});

  @override
  ConsumerState<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends ConsumerState<SecurityScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(securityControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.securityTitle),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(securityControllerProvider.notifier).load();
        },
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(HoomiSpacing.md),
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
                const SecurityDangerZone(),
                const SizedBox(height: HoomiSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
