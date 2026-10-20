import 'package:flutter/material.dart';

import '../../theme/hoomi_glass.dart';
import 'glass_card.dart';
import 'glass_text.dart';
import 'pressable.dart';

/// Choice tile (`OptionCard`, `hoomi-home.jsx:126`): a [preview] (or
/// [icon]) over a 14.5/800 title and optional 12.5 inkSoft [subtitle].
/// [selected] true draws a 2.5 px accent border; null makes it a plain
/// button (no selected state announced).
class OptionCard extends StatelessWidget {
  const OptionCard({
    super.key,
    required this.selected,
    this.icon,
    required this.title,
    this.subtitle,
    this.preview,
    this.onTap,
  });

  final bool? selected;
  final IconData? icon;
  final String title;
  final String? subtitle;
  final Widget? preview;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final radius = BorderRadius.circular(g.radius);
    final card = g.card();
    final on = selected ?? false;
    final deco = card.copyWith(
      boxShadow: const [],
      border: on ? Border.all(color: g.accent, width: 2.5) : card.border,
    );
    return Semantics(
      button: true,
      selected: selected,
      child: Pressable(
        onTap: onTap,
        borderRadius: radius,
        child: GlassSurface(
          decoration: deco,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  preview ??
                      Icon(
                        icon,
                        size: 26,
                        color: on ? g.accentText : g.inkSoft,
                      ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: hText(context, 14.5, weight: FontWeight.w800),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      subtitle!,
                      style: hText(
                        context,
                        12.5,
                        color: g.inkSoft,
                        height: 1.3,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// [OptionCard]s side by side with equal widths and heights (design
/// `repeat(n, minmax(0,1fr))`, gap 10). Drops to fewer columns when a card
/// would get under 90 px (scaled with the text), so words don't break.
class OptionCardGrid extends StatelessWidget {
  const OptionCardGrid({super.key, required this.children});

  final List<Widget> children;

  static const _gap = 10.0, _minWidth = 90.0;

  @override
  Widget build(BuildContext context) {
    final minWidth =
        MediaQuery.textScalerOf(context).scale(_minWidth) *
        context.glass.textScale;
    return LayoutBuilder(
      builder: (context, constraints) {
        var cols = children.length;
        while (cols > 1 &&
            (constraints.maxWidth - _gap * (cols - 1)) / cols < minWidth) {
          cols--;
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var start = 0; start < children.length; start += cols) ...[
              if (start > 0) const SizedBox(height: _gap),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = start; i < start + cols; i++) ...[
                      if (i > start) const SizedBox(width: _gap),
                      Expanded(
                        child: i < children.length
                            ? children[i]
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
