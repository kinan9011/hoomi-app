import 'package:flutter/material.dart';

import '../../../features/_shared/module_definitions.dart';
import '../../theme/hoomi_glass.dart';
import 'glass_rows.dart';

/// Text style at design size [size] (scaled by the user's text size like the
/// prototype's `T.f`), on top of the theme's body font.
TextStyle hText(
  BuildContext context,
  double size, {
  FontWeight weight = FontWeight.w500,
  Color? color,
  double? height,
  double? letterSpacing,
}) {
  final g = context.glass;
  return (Theme.of(context).textTheme.bodyMedium ?? const TextStyle()).copyWith(
    fontSize: (size * g.textScale * 10).round() / 10,
    fontWeight: weight,
    color: color ?? g.ink,
    height: height,
    letterSpacing: letterSpacing ?? 0,
  );
}

/// Section heading with an optional text action (`SecTitle`,
/// `hoomi-core.jsx:263`).
class SecTitle extends StatelessWidget {
  const SecTitle({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 26, 4, 12),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                style: hText(
                  context,
                  18,
                  weight: FontWeight.w800,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ),
          if (actionLabel != null)
            Flexible(
              child: TextButton(
                onPressed: onAction,
                style: TextButton.styleFrom(
                  foregroundColor: g.accentText,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 2,
                    vertical: 6,
                  ),
                  minimumSize: const Size(44, 44),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  actionLabel!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(
                    context,
                    14,
                    weight: FontWeight.w700,
                    color: g.accentText,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// [Text] that wraps normally, but scales down to one line when a single word
/// is wider than the available width (German "Speisekammer" at 320 px / 2x
/// text), instead of breaking it letter by letter. Used by [BigTitle] and the
/// sheet header.
class FitLongWordsText extends StatelessWidget {
  const FitLongWordsText(
    this.text, {
    super.key,
    required this.style,
    this.maxLines,
    this.overflow,
  });

  final String text;
  final TextStyle style;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    final normal = Text(
      text,
      style: style,
      maxLines: maxLines,
      overflow: overflow,
    );
    return LayoutBuilder(
      builder: (context, c) {
        if (!c.maxWidth.isFinite || _widestWord(context) <= c.maxWidth) {
          return normal;
        }
        return FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(text, style: style, maxLines: 1, softWrap: false),
        );
      },
    );
  }

  double _widestWord(BuildContext context) {
    var widest = 0.0;
    for (final word in text.split(RegExp(r'\s+'))) {
      if (word.isEmpty) continue;
      final painter = TextPainter(
        text: TextSpan(text: word, style: style),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
        maxLines: 1,
      )..layout();
      if (painter.width > widest) widest = painter.width;
      painter.dispose();
    }
    return widest;
  }
}

/// Screen title (`BigTitle`, `hoomi-core.jsx:273`). [leading] is the 48 px
/// module icon; Wave 3 adds a typed module parameter.
class BigTitle extends StatelessWidget {
  const BigTitle({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.module,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;

  /// Shows the module's 48 px [ModIcon] before the title (design `mod`).
  /// Ignored when [leading] is set.
  final HoomiModule? module;

  Widget? get _moduleIcon =>
      module == null ? null : ModIcon.module(module!, size: 48);

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 4, 18),
      child: Row(
        children: [
          if (leading ?? _moduleIcon case final lead?) ...[
            lead,
            const SizedBox(width: 14),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: FitLongWordsText(
                    title,
                    style: hText(
                      context,
                      30,
                      weight: FontWeight.w800,
                      height: 1.1,
                      letterSpacing: -0.6,
                    ),
                  ),
                ),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      subtitle!,
                      style: hText(context, 15, color: g.inkSoft),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Detail-page title with optional chip row (`HeroTitle`,
/// `hoomi-details1.jsx:50`).
class HeroTitle extends StatelessWidget {
  const HeroTitle({super.key, required this.title, this.subtitle, this.chips});

  final String title;
  final String? subtitle;
  final List<Widget>? chips;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 16, 4, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(
              title,
              style: hText(
                context,
                28,
                weight: FontWeight.w800,
                height: 1.15,
                letterSpacing: -0.5,
              ),
            ),
          ),
          if (subtitle != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                subtitle!,
                style: hText(context, 15, color: g.inkSoft),
              ),
            ),
          if (chips != null && chips!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Wrap(spacing: 6, runSpacing: 6, children: chips!),
            ),
        ],
      ),
    );
  }
}
