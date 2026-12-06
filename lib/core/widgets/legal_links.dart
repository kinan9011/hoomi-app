import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/app_localizations.dart';
import '../env.dart';
import '../logging/logs.dart';
import '../theme/hoomi_glass.dart';
import 'glass/glass.dart';

/// Opens a legal page (terms, privacy) in the system browser; toasts when it
/// cannot be opened. Same approach as the About screen.
Future<void> openLegalLink(BuildContext context, String url) async {
  var opened = false;
  try {
    opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
  } catch (e) {
    printLog('[LegalLinks] openLegalLink($url): $e');
  }
  if (!opened && context.mounted) {
    showHToast(
      context,
      AppLocalizations.of(context)!.aboutLinkError,
      icon: Icons.error_rounded,
    );
  }
}

/// "I agree to the Terms of Service and Privacy Policy" with both names as
/// inline, tappable links. The sentence comes from the ARB (word order
/// differs per language); the link labels are located inside it.
class LegalAgreementText extends StatefulWidget {
  const LegalAgreementText({
    super.key,
    this.enabled = true,
    this.fontSize = 14.5,
  });

  final bool enabled;
  final double fontSize;

  @override
  State<LegalAgreementText> createState() => _LegalAgreementTextState();
}

class _LegalAgreementTextState extends State<LegalAgreementText> {
  late final TapGestureRecognizer _terms;
  late final TapGestureRecognizer _privacy;

  @override
  void initState() {
    super.initState();
    _terms = TapGestureRecognizer()
      ..onTap = () => openLegalLink(context, Env.termsOfServiceUrl);
    _privacy = TapGestureRecognizer()
      ..onTap = () => openLegalLink(context, Env.privacyPolicyUrl);
  }

  @override
  void dispose() {
    _terms.dispose();
    _privacy.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final base = hText(
      context,
      widget.fontSize,
      color: widget.enabled ? g.ink : g.inkMuted,
    );
    final link = base.copyWith(
      color: widget.enabled ? g.accent : g.inkMuted,
      decoration: TextDecoration.underline,
      decorationColor: widget.enabled ? g.accent : g.inkMuted,
    );
    final termsLabel = l10n.termsOfServiceLabel;
    final privacyLabel = l10n.privacyPolicyLabel;
    final sentence = l10n.registerTermsAgreement(termsLabel, privacyLabel);

    return Text.rich(
      TextSpan(
        style: base,
        children: legalSpans(sentence, {
          termsLabel: widget.enabled ? _terms : null,
          privacyLabel: widget.enabled ? _privacy : null,
        }, link),
      ),
    );
  }
}

/// Splits [sentence] into plain spans and link spans: every key of [links]
/// found in the text is styled with [linkStyle] and gets its recognizer.
/// Keys not found are skipped, so a translation may drop a link.
@visibleForTesting
List<InlineSpan> legalSpans(
  String sentence,
  Map<String, GestureRecognizer?> links,
  TextStyle linkStyle,
) {
  final hits = <({int start, String label})>[];
  for (final label in links.keys) {
    final i = sentence.indexOf(label);
    if (i >= 0) hits.add((start: i, label: label));
  }
  hits.sort((a, b) => a.start.compareTo(b.start));

  final spans = <InlineSpan>[];
  var cursor = 0;
  for (final hit in hits) {
    if (hit.start < cursor) continue; // overlapping labels
    if (hit.start > cursor) {
      spans.add(TextSpan(text: sentence.substring(cursor, hit.start)));
    }
    spans.add(
      TextSpan(
        text: hit.label,
        style: linkStyle,
        recognizer: links[hit.label],
        semanticsLabel: hit.label,
      ),
    );
    cursor = hit.start + hit.label.length;
  }
  if (cursor < sentence.length) {
    spans.add(TextSpan(text: sentence.substring(cursor)));
  }
  return spans;
}

/// Small "Privacy Policy · Terms of Service" footer for the sign-in screen.
class LegalFooterLinks extends StatelessWidget {
  const LegalFooterLinks({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final style = hText(context, 12.5, color: g.inkSoft);

    Widget link(Key key, String label, String url) => InkWell(
      key: key,
      onTap: () => openLegalLink(context, url),
      borderRadius: BorderRadius.circular(6),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Center(
            widthFactor: 1,
            child: Text(
              label,
              style: style.copyWith(decoration: TextDecoration.underline),
            ),
          ),
        ),
      ),
    );

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        link(
          const Key('login.privacyLink'),
          l10n.privacyPolicyLabel,
          Env.privacyPolicyUrl,
        ),
        ExcludeSemantics(child: Text('·', style: style)),
        link(
          const Key('login.termsLink'),
          l10n.termsOfServiceLabel,
          Env.termsOfServiceUrl,
        ),
      ],
    );
  }
}
