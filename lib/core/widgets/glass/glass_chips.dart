import 'package:flutter/material.dart';

import '../../theme/hoomi_glass.dart';
import 'glass_card.dart';
import 'glass_text.dart';
import 'pressable.dart';

/// Semantic tone of pills and banners (design `T.ok/warn/danger/info`).
enum HTone { ok, warn, danger, info }

extension HToneGlass on HoomiGlass {
  HoomiTone tone(HTone t) => switch (t) {
    HTone.ok => ok,
    HTone.warn => warn,
    HTone.danger => danger,
    HTone.info => info,
  };
}

/// Filter / choice chip (`Chip`, `hoomi-core.jsx:204`): 40 high pill, accent
/// fill when [selected], card surface otherwise. The tap target is padded to
/// 44 × 44 around the pill ([HTapTarget]).
class HChip extends StatelessWidget {
  const HChip({
    super.key,
    required this.label,
    this.icon,
    this.selected = false,
    this.onTap,
  });

  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final pill = BorderRadius.circular(999);
    final fg = selected ? g.accentInk : g.ink;
    final deco = selected
        ? BoxDecoration(
            color: g.accent,
            borderRadius: pill,
            border: Border.all(color: Colors.transparent),
          )
        : g.card(radius: 999).copyWith(boxShadow: const []);
    return HTapTarget(
      child: Semantics(
        button: true,
        selected: selected,
        child: Pressable(
          onTap: onTap,
          borderRadius: pill,
          child: GlassSurface(
            decoration: deco,
            child: Container(
              constraints: const BoxConstraints(minHeight: 40),
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 18, color: fg),
                    const SizedBox(width: 6),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: hText(
                        context,
                        14,
                        weight: FontWeight.w600,
                        color: fg,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small status pill (`Pill`, `hoomi-core.jsx:213`).
class HPill extends StatelessWidget {
  const HPill({
    super.key,
    required this.label,
    this.tone = HTone.info,
    this.icon,
  });

  final String label;
  final HTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final t = context.glass.tone(tone);
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 10, 4),
      decoration: BoxDecoration(
        color: t.bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 15, color: t.fg),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 12.5, weight: FontWeight.w700, color: t.fg),
            ),
          ),
        ],
      ),
    );
  }
}
