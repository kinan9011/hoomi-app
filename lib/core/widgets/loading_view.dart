import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/hoomi_spacing.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key, this.message, this.semanticsLabel});

  final String? message;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    // Without a label TalkBack/VoiceOver announce nothing for the spinner, so
    // fall back to the localized "Loading…".
    final label =
        semanticsLabel ??
        message ??
        AppLocalizations.of(context)?.commonLoading ??
        'Loading...';

    return Center(
      child: Semantics(
        label: label,
        liveRegion: true,
        excludeSemantics: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(),
            ),
            if (message != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              Text(
                message!,
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
