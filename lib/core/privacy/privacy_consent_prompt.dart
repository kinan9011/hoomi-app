import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../env.dart';
import '../theme/hoomi_glass.dart';
import '../widgets/glass/glass.dart';
import '../widgets/legal_links.dart';
import 'privacy_consent.dart';

/// One-time "Help improve Hoomi?" sheet. Not dismissible: the user answers
/// Accept (crash reports + anonymous usage on) or Decline (both stay off),
/// and can change either later in Settings > Privacy.
///
/// Records the choice through [privacyConsentProvider] before closing.
Future<void> showPrivacyConsentPrompt(BuildContext context, WidgetRef ref) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<void>(
    context,
    title: l10n.privacyConsentTitle,
    dismissible: ValueNotifier<bool>(false),
    builder: (sheetContext) => _PrivacyConsentBody(ref: ref),
  );
}

class _PrivacyConsentBody extends StatelessWidget {
  const _PrivacyConsentBody({required this.ref});

  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final notifier = ref.read(privacyConsentProvider.notifier);

    Future<void> answer(Future<void> Function() choose) async {
      await choose();
      if (context.mounted) Navigator.of(context).pop();
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.privacyConsentBody,
          style: hText(context, 15, color: g.inkSoft, height: 1.4),
        ),
        const SizedBox(height: 18),
        HButton(
          key: const Key('privacy.accept'),
          full: true,
          label: l10n.privacyConsentAccept,
          onPressed: () => answer(notifier.acceptAll),
        ),
        const SizedBox(height: 10),
        HButton.glass(
          key: const Key('privacy.decline'),
          full: true,
          label: l10n.privacyConsentDecline,
          onPressed: () => answer(notifier.declineAll),
        ),
        const SizedBox(height: 4),
        HButton.ghost(
          key: const Key('privacy.policy'),
          full: true,
          label: l10n.privacyPolicyLabel,
          onPressed: () => openLegalLink(context, Env.privacyPolicyUrl),
        ),
      ],
    );
  }
}
