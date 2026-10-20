import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';

/// Shared shell for the export cards ("Print or share",
/// `hoomi-screens3.jsx:227`): icon tile + title + description, optional form
/// [children], a full-width primary button with a labelled busy state, and
/// the outcome as a banner (error, or the cached-copy notice as info).
class ReportCard extends StatelessWidget {
  const ReportCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.actionLabel,
    required this.busyLabel,
    required this.busy,
    required this.onAction,
    this.actionIcon,
    this.children = const [],
    this.errorText,
    this.noticeText,
  });

  final IconData icon;
  final String title;
  final String description;
  final String actionLabel;
  final String busyLabel;
  final bool busy;

  /// Receives the button's global rect (the iPad share popover anchor).
  final void Function(Rect? origin) onAction;

  /// Button glyph; swapped for the spinner while [busy].
  final IconData? actionIcon;
  final List<Widget> children;
  final String? errorText;
  final String? noticeText;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: HThumb(
                  icon: icon,
                  hue: HoomiModule.reports.hue,
                  size: 44,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        title,
                        style: hText(context, 17, weight: FontWeight.w800),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      description,
                      style: hText(context, 14, color: g.inkSoft),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (children.isNotEmpty) ...[const SizedBox(height: 16), ...children],
          const SizedBox(height: 16),
          Builder(
            builder: (buttonContext) => HButton(
              full: true,
              icon: actionIcon,
              label: busy ? busyLabel : actionLabel,
              loading: busy,
              onPressed: busy
                  ? null
                  : () => onAction(_globalRect(buttonContext)),
            ),
          ),
          if (errorText != null)
            _StatusBanner(
              tone: HTone.danger,
              icon: Icons.error_outline_rounded,
              text: errorText!,
            )
          else if (noticeText != null)
            _StatusBanner(
              tone: HTone.info,
              icon: Icons.history_rounded,
              text: noticeText!,
            ),
        ],
      ),
    );
  }

  static Rect? _globalRect(BuildContext context) {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return null;
    return box.localToGlobal(Offset.zero) & box.size;
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    required this.tone,
    required this.icon,
    required this.text,
  });

  final HTone tone;
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: HBanner(
      tone: tone,
      icon: icon,
      title: text,
      margin: const EdgeInsets.only(top: 12),
    ),
  );
}

/// User-facing message for a failed report export.
String reportErrorMessage(AppLocalizations l10n, Object error) {
  return switch (error) {
    ForbiddenException() => l10n.reportsErrorForbidden,
    NetworkException() => l10n.reportGenerateRequiresConnection,
    _ => l10n.reportsErrorGeneric,
  };
}

/// "Couldn't reach the server — shared the copy saved {date}."
String reportCachedCopyNotice(
  BuildContext context,
  AppLocalizations l10n,
  DateTime savedAt,
) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  return l10n.reportsCachedCopyShared(
    DateFormat.yMMMd(locale).add_jm().format(savedAt.toLocal()),
  );
}
