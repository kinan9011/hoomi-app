import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';
import '../../data/security_repository.dart';

class SecurityWebAuthnSection extends ConsumerWidget {
  const SecurityWebAuthnSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(securityControllerProvider);

    return state.status.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Text(l10n.securityLoadError),
      data: (status) => _buildCard(context, ref, colors, status),
    );
  }

  Widget _buildCard(
    BuildContext context,
    WidgetRef ref,
    HoomiColors colors,
    dynamic status,
  ) {
    final webauthnCount = status.webauthnCount as int;

    return Card(
      color: colors.surfaceAlt,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pattern E: 48dp accentSoft icon header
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
                  'Passkey / WebAuthn',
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
                  ? 'You have $webauthnCount passkey${webauthnCount == 1 ? '' : 's'} registered.'
                  : 'No passkeys registered.',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (webauthnCount == 0) ...[
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Passkey registration requires device biometrics'
                          ' — full support coming in a future release.',
                        ),
                      ),
                    );
                  },
                  child: const Text('Register passkey'),
                ),
              ),
            ] else ...[
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {
                    final repo = ref.read(securityRepositoryProvider);
                    repo.deleteWebAuthnCredential('').catchError((_) {});
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Individual credential management requires listing'
                          ' support — coming in a future release.',
                        ),
                      ),
                    );
                  },
                  child: const Text('Remove all passkeys'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
