import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';

/// Step heading (`hoomi-screens2.jsx:378`): 28/800 title, 15.5 subtitle.
class StepHeading extends StatelessWidget {
  const StepHeading({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0, 12, 0, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
                letterSpacing: -0.6,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: hText(
              context,
              15.5,
              color: context.glass.inkSoft,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

/// Small group label (`hoomi-screens2.jsx:396`): 14/700 inkSoft.
class StepLabel extends StatelessWidget {
  const StepLabel(this.text, {super.key, this.top = 20});

  final String text;
  final double top;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.fromSTEB(4, top, 4, 8),
    child: Text(
      text,
      style: hText(
        context,
        14,
        weight: FontWeight.w700,
        color: context.glass.inkSoft,
      ),
    ),
  );
}

/// Pick tile (`hoomi-screens2.jsx:385`): glass card that gets a 2.5 px accent
/// border and a filled check when [selected]. [toggle] announces it as a
/// switch-like pick (apps) instead of a single choice (language).
class ChoiceTile extends StatelessWidget {
  const ChoiceTile({
    super.key,
    required this.selected,
    required this.label,
    required this.onTap,
    required this.child,
    this.toggle = false,
  });

  final bool selected;
  final String label;
  final VoidCallback onTap;
  final Widget child;
  final bool toggle;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final card = g.card();
    final radius = BorderRadius.circular(g.radius);
    return Semantics(
      button: true,
      selected: toggle ? null : selected,
      toggled: toggle ? selected : null,
      label: label,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        borderRadius: radius,
        child: GlassSurface(
          decoration: card.copyWith(
            boxShadow: const [],
            border: selected
                ? Border.all(color: g.accent, width: 2.5)
                : card.border,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(padding: const EdgeInsets.all(12), child: child),
          ),
        ),
      ),
    );
  }
}

/// Check mark of a [ChoiceTile]: filled accent when on, a hairline ring when
/// off so the tile reads as pickable.
class ChoiceCheck extends StatelessWidget {
  const ChoiceCheck({super.key, required this.on});

  final bool on;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Icon(
      on ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
      size: 22,
      color: on ? g.accent : g.inkMuted,
    );
  }
}
