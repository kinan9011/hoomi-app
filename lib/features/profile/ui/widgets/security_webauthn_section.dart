import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';
import '../../models/security_models.dart';

class SecurityWebAuthnSection extends ConsumerWidget {
  const SecurityWebAuthnSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(securityControllerProvider);

    return state.status.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(HoomiSpacing.lg),
        child: LoadingView(),
      ),
      error: (_, _) => ErrorView(
        message: l10n.securityLoadError,
        onRetry: () => ref.read(securityControllerProvider.notifier).load(),
        retryLabel: l10n.securityLoadRetry,
      ),
      data: (status) => _buildCard(context, colors, status),
    );
  }

  Widget _buildCard(
    BuildContext context,
    HoomiColors colors,
    TwoFactorStatus status,
  ) {
    final webauthnCount = status.webauthnCount;
    final l10n = AppLocalizations.of(context)!;

    return HoomiOneUiInteractionBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colors.accentSoft,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Icon(
                  Icons.fingerprint,
                  color: colors.accent,
                  size: 24,
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Text(
                l10n.securityPasskeyTitle,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: colors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            webauthnCount > 0
                ? l10n.securityPasskeysRegistered(webauthnCount)
                : l10n.securityNoPasskeys,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: colors.inkMuted,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.securityPasskeyUnavailable,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: colors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}
