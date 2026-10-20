import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';

/// A button on a [ScanResultView]. [run] performs it (navigation, usually
/// awaited until the user is back); `null` just dismisses the result, e.g.
/// "Scan again".
@immutable
class ScanResultAction {
  const ScanResultAction({required this.label, this.icon, this.run});

  final String label;
  final IconData? icon;
  final Future<void> Function()? run;
}

/// What a scanned or typed code resolved to.
///
/// Phone: the bottom glass card over the camera (`hoomi-screens1.jsx:292`)
/// with [secondary] (glass) and [primary] buttons side by side. Desk
/// ([inline]): the compact row under the code field
/// (`hoomi-screens1.jsx:225-226`) with only the [primary] button.
///
/// The owner binds [onAction] with [withHandler]; it runs the action and
/// clears the result.
class ScanResultView extends StatelessWidget {
  const ScanResultView({
    super.key,
    required this.tone,
    required this.title,
    this.status,
    this.thumb,
    this.subtitle,
    this.secondary,
    this.primary,
    this.onAction,
    this.inline = false,
  });

  /// Colour of the status line: ok (found / recognised) or warn (new code).
  final HTone tone;

  /// "Found it", "Product recognised", "New code"; null for none.
  final String? status;

  /// Thumb next to the title (found / product); null puts the title under
  /// the status line.
  final Widget? thumb;
  final String title;
  final String? subtitle;
  final ScanResultAction? secondary;
  final ScanResultAction? primary;
  final ValueChanged<ScanResultAction>? onAction;
  final bool inline;

  /// This result with its buttons wired to [handler].
  ScanResultView withHandler(
    ValueChanged<ScanResultAction> handler, {
    bool? inline,
  }) => ScanResultView(
    key: key,
    tone: tone,
    title: title,
    status: status,
    thumb: thumb,
    subtitle: subtitle,
    secondary: secondary,
    primary: primary,
    onAction: handler,
    inline: inline ?? this.inline,
  );

  IconData get _statusIcon =>
      tone == HTone.ok ? Icons.check_circle_rounded : Icons.help_rounded;

  VoidCallback? _tap(ScanResultAction? a) =>
      a == null || onAction == null ? null : () => onAction!(a);

  @override
  Widget build(BuildContext context) =>
      inline ? _inline(context) : _card(context);

  Widget _card(BuildContext context) {
    final g = context.glass;
    final t = g.tone(tone);
    final radius = BorderRadius.circular(g.radius + 6);
    final titleText = Text(
      title,
      style: hText(context, 19, weight: FontWeight.w800),
    );
    final subText = subtitle == null
        ? null
        : Text(subtitle!, style: hText(context, 14.5, color: g.inkSoft));
    final buttons = <Widget>[
      if (secondary != null)
        HButton.glass(
          icon: secondary!.icon,
          label: secondary!.label,
          full: true,
          onPressed: _tap(secondary),
        ),
      if (primary != null)
        HButton(
          icon: primary!.icon,
          label: primary!.label,
          full: true,
          onPressed: _tap(primary),
        ),
    ];
    return Semantics(
      container: true,
      liveRegion: true,
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: g.sheetBlur, sigmaY: g.sheetBlur),
          child: DecoratedBox(
            decoration: g.sheet.copyWith(
              borderRadius: radius,
              boxShadow: const [],
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (status != null)
                    Row(
                      children: [
                        Icon(_statusIcon, size: 20, color: t.fg),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            status!,
                            style: hText(
                              context,
                              14,
                              weight: FontWeight.w800,
                              color: t.fg,
                            ),
                          ),
                        ),
                      ],
                    ),
                  if (thumb != null) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        thumb!,
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [titleText, ?subText],
                          ),
                        ),
                      ],
                    ),
                  ] else ...[
                    SizedBox(height: status == null ? 0 : 10),
                    titleText,
                    if (subText != null) ...[
                      const SizedBox(height: 4),
                      subText,
                    ],
                  ],
                  const SizedBox(height: 16),
                  _Buttons(buttons: buttons),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _inline(BuildContext context) {
    final g = context.glass;
    final t = g.tone(tone);
    final lead =
        thumb ??
        Icon(
          tone == HTone.ok ? Icons.check_circle_rounded : Icons.help_rounded,
          size: 30,
          color: t.fg,
        );
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (status != null && thumb != null)
          Row(
            children: [
              Icon(_statusIcon, size: 16, color: t.fg),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  status!,
                  style: hText(
                    context,
                    13,
                    weight: FontWeight.w800,
                    color: t.fg,
                  ),
                ),
              ),
            ],
          ),
        Text(
          title,
          style: hText(
            context,
            thumb != null ? 17 : 16,
            weight: FontWeight.w800,
          ),
        ),
        if (subtitle != null)
          Text(subtitle!, style: hText(context, 14, color: g.inkSoft)),
      ],
    );
    final button = primary == null
        ? null
        : HButton(
            icon: primary!.icon,
            label: primary!.label,
            onPressed: _tap(primary),
          );
    return Semantics(
      container: true,
      liveRegion: true,
      child: GlassCard(
        flat: true,
        padding: const EdgeInsets.all(14),
        child: LayoutBuilder(
          builder: (context, c) {
            final row = Row(
              children: [
                lead,
                const SizedBox(width: 14),
                Expanded(child: text),
                if (button != null && c.maxWidth >= 420) ...[
                  const SizedBox(width: 10),
                  button,
                ],
              ],
            );
            if (button == null || c.maxWidth >= 420) return row;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                row,
                const SizedBox(height: 12),
                HButton(
                  icon: primary!.icon,
                  label: primary!.label,
                  full: true,
                  onPressed: _tap(primary),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Side by side (design), stacked when the pair would squeeze its labels.
class _Buttons extends StatelessWidget {
  const _Buttons({required this.buttons});

  final List<Widget> buttons;

  @override
  Widget build(BuildContext context) {
    if (buttons.isEmpty) return const SizedBox.shrink();
    if (buttons.length == 1) return buttons.single;
    final scale = MediaQuery.textScalerOf(context).scale(1);
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth / scale < 300) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [buttons.last, const SizedBox(height: 10), buttons.first],
          );
        }
        return Row(
          children: [
            Expanded(child: buttons.first),
            const SizedBox(width: 10),
            Expanded(child: buttons.last),
          ],
        );
      },
    );
  }
}
