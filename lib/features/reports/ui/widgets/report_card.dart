import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

/// Shared shell for the export cards: icon + title + description header,
/// optional form [children], a full-width action button with a labelled
/// busy state, and an inline status line (error or cached-copy notice).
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
  final List<Widget> children;
  final String? errorText;
  final String? noticeText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: colors.accentSoft,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: colors.accent, size: 22),
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.ink,
                        ),
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (children.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.md),
            ...children,
          ],
          const SizedBox(height: HoomiSpacing.md),
          Builder(
            builder: (buttonContext) => FilledButton(
              onPressed: busy
                  ? null
                  : () => onAction(_globalRect(buttonContext)),
              style: FilledButton.styleFrom(
                backgroundColor: colors.accent,
                foregroundColor: colors.accentInk,
                minimumSize: const Size.fromHeight(48),
              ),
              child: busy
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.38,
                            ),
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.sm),
                        Flexible(
                          child: Text(
                            busyLabel,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    )
                  : Text(actionLabel, textAlign: TextAlign.center),
            ),
          ),
          if (errorText != null)
            _StatusLine(
              icon: Icons.error_outline,
              color: theme.colorScheme.error,
              text: errorText!,
            )
          else if (noticeText != null)
            _StatusLine(
              icon: Icons.history,
              color: colors.warning,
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

class _StatusLine extends StatelessWidget {
  const _StatusLine({
    required this.icon,
    required this.color,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: HoomiSpacing.sm),
      child: Semantics(
        liveRegion: true,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(child: Icon(icon, size: 16, color: color)),
            const SizedBox(width: HoomiSpacing.xs),
            Expanded(
              child: Text(
                text,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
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
