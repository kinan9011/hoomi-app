// "Report this suggestion" (Play AI-generated content policy). There is no
// backend endpoint for reports, so the sheet collects a reason + optional
// note and hands a prefilled `mailto:` to the system mail app (support
// address: `Env.supportEmail`). No network code, nothing is sent silently.

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/env.dart';
import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// Reason codes. They go into the mail body as-is (support reads English).
const kAiReportReasons = ['offensive', 'inaccurate', 'other'];

/// Longest slice of the AI text that is quoted in the mail.
const kAiReportExcerptLength = 300;

/// Builds the `mailto:` URI for a report. [kind] is `suggestion` or
/// `proposal`; [excerpt] is trimmed to [kAiReportExcerptLength].
@visibleForTesting
Uri buildAiReportMailto({
  required String kind,
  required String id,
  required String excerpt,
  required String reason,
  String details = '',
  String email = Env.supportEmail,
}) {
  final trimmed = excerpt.trim();
  final quoted = trimmed.length > kAiReportExcerptLength
      ? '${trimmed.substring(0, kAiReportExcerptLength)}...'
      : trimmed;
  final body = StringBuffer()
    ..writeln('Reason: $reason')
    ..writeln('Content type: wardrobe AI $kind')
    ..writeln('Content id: $id')
    ..writeln()
    ..writeln('AI text:')
    ..writeln(quoted);
  if (details.trim().isNotEmpty) {
    body
      ..writeln()
      ..writeln('Details:')
      ..writeln(details.trim());
  }
  // Uri.encodeComponent (not the query encoder): spaces must be %20, mail
  // apps show '+' literally.
  final query =
      'subject=${Uri.encodeComponent('Hoomi AI content report')}'
      '&body=${Uri.encodeComponent(body.toString())}';
  return Uri.parse('mailto:$email?$query');
}

/// Opens the report sheet; on Send, opens the mail app with the prefilled
/// report and toasts the outcome.
Future<void> showWardrobeAiReportSheet(
  BuildContext context, {
  required String kind,
  required String id,
  required String excerpt,
}) async {
  final l10n = AppLocalizations.of(context)!;
  // The sheet closes before the mail app opens; the root navigator's context
  // outlives it for the toast.
  final toastContext = Navigator.of(context, rootNavigator: true).context;
  final picked = await showGlassSheet<({String reason, String details})>(
    context,
    title: l10n.wardrobeAiReportTitle,
    builder: (_) => const _ReportSheet(),
  );
  if (picked == null || !toastContext.mounted) return;

  var opened = false;
  try {
    opened = await launchUrl(
      buildAiReportMailto(
        kind: kind,
        id: id,
        excerpt: excerpt,
        reason: picked.reason,
        details: picked.details,
      ),
    );
  } catch (e) {
    printLog('[WardrobeAiReport] launch failed: $e');
  }
  if (!toastContext.mounted) return;
  showHToast(
    toastContext,
    opened
        ? l10n.wardrobeAiReportSent
        : l10n.wardrobeAiReportNoMail(Env.supportEmail),
    icon: opened ? Icons.check_circle_rounded : Icons.error_outline_rounded,
  );
}

class _ReportSheet extends StatefulWidget {
  const _ReportSheet();

  @override
  State<_ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends State<_ReportSheet> {
  String? _reason;
  final _detailsCtrl = TextEditingController();

  @override
  void dispose() {
    _detailsCtrl.dispose();
    super.dispose();
  }

  String _label(AppLocalizations l10n, String reason) => switch (reason) {
    'offensive' => l10n.wardrobeAiReportReasonOffensive,
    'inaccurate' => l10n.wardrobeAiReportReasonInaccurate,
    _ => l10n.wardrobeAiReportReasonOther,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.wardrobeAiReportIntro,
          style: hText(context, 15, color: g.inkSoft),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final reason in kAiReportReasons)
              HChip(
                label: _label(l10n, reason),
                selected: reason == _reason,
                onTap: () => setState(() => _reason = reason),
              ),
          ],
        ),
        const SizedBox(height: 18),
        TextField(
          controller: _detailsCtrl,
          minLines: 1,
          maxLines: 4,
          maxLength: 500,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: l10n.wardrobeAiReportDetailsLabel,
          ),
        ),
        const SizedBox(height: 12),
        HButton(
          full: true,
          label: l10n.wardrobeAiReportSend,
          onPressed: _reason == null
              ? null
              : () => Navigator.of(
                  context,
                ).pop((reason: _reason!, details: _detailsCtrl.text.trim())),
        ),
      ],
    );
  }
}
