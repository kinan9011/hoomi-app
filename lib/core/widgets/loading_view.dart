import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/hoomi_glass.dart';
import '../theme/hoomi_spacing.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key, this.message, this.semanticsLabel});

  final String? message;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Bare test themes carry no glass tokens; fall back to the scheme.
    final g = theme.extension<HoomiGlass>();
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
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                color: g?.accent,
                strokeCap: StrokeCap.round,
              ),
            ),
            if (message != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              Text(
                message!,
                style: theme.textTheme.bodyMedium?.copyWith(color: g?.inkSoft),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
