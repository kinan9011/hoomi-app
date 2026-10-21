import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';

/// 40 px accent-soft rounded square holding a glyph: the leading of hub rows
/// and card headers (`MoreScreen` rows, `hoomi-screens2.jsx:319`).
class ProfileIconSquare extends StatelessWidget {
  const ProfileIconSquare(this.icon, {super.key, this.danger = false});

  final IconData icon;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final tone = g.danger;
    return ExcludeSemantics(
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: danger ? tone.bg : g.accentSoft,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 22, color: danger ? tone.fg : g.accentText),
      ),
    );
  }
}

/// Card shell shared by the sign-in method sections (authenticator, passkeys):
/// icon square + title header, then [children].
class SecurityMethodCard extends StatelessWidget {
  const SecurityMethodCard({
    super.key,
    required this.icon,
    required this.title,
    required this.children,
  });

  final IconData icon;
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              ProfileIconSquare(icon),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: hText(context, 16, weight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

/// Muted body copy used inside [SecurityMethodCard].
class SecurityMethodBody extends StatelessWidget {
  const SecurityMethodBody(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: hText(context, 14, color: context.glass.inkSoft));
  }
}

/// Status pill that sits at the start of a [SecurityMethodCard] body.
class SecurityStatusPill extends StatelessWidget {
  const SecurityStatusPill({
    super.key,
    required this.label,
    required this.tone,
    this.icon,
  });

  final String label;
  final HTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: HPill(label: label, tone: tone, icon: icon),
      ),
    );
  }
}

/// Collapsible glass card (sessions, events): a [HRow] header with an icon
/// square and chevron, [children] below the divider while open.
/// [onExpansionChanged] fires on every toggle.
class SecurityExpandable extends StatefulWidget {
  const SecurityExpandable({
    super.key,
    required this.icon,
    required this.title,
    required this.child,
    this.onExpansionChanged,
  });

  final IconData icon;
  final String title;
  final Widget child;
  final ValueChanged<bool>? onExpansionChanged;

  @override
  State<SecurityExpandable> createState() => _SecurityExpandableState();
}

class _SecurityExpandableState extends State<SecurityExpandable> {
  bool _open = false;

  void _toggle() {
    setState(() => _open = !_open);
    widget.onExpansionChanged?.call(_open);
  }

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final still = MediaQuery.disableAnimationsOf(context);
    return GlassCard(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 2, 14, 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            expanded: _open,
            child: HRow(
              leading: ProfileIconSquare(widget.icon),
              title: Text(widget.title),
              trailing: AnimatedRotation(
                turns: _open ? 0.5 : 0,
                duration: still
                    ? Duration.zero
                    : const Duration(milliseconds: 200),
                child: Icon(
                  Icons.expand_more_rounded,
                  color: g.inkMuted,
                  size: 24,
                ),
              ),
              onTap: _toggle,
            ),
          ),
          AnimatedSize(
            duration: still ? Duration.zero : const Duration(milliseconds: 200),
            alignment: Alignment.topCenter,
            child: _open
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Divider(height: 1, thickness: 1, color: g.hair),
                      widget.child,
                    ],
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
