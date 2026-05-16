import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/security_controller.dart';

class SecurityWebAuthnSection extends ConsumerWidget {
  const SecurityWebAuthnSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final state = ref.watch(securityControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.securityWebAuthnSection,
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        state.status.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text(l10n.securityLoadError),
          data: (status) => Card(
            child: ListTile(
              leading: const Icon(Icons.fingerprint),
              title: Text(l10n.securityWebAuthnComingSoon),
              subtitle: Text(
                l10n.securityWebAuthnCount(status.webauthnCount),
              ),
              trailing: const Chip(label: Text('Coming Soon')),
            ),
          ),
        ),
      ],
    );
  }
}
