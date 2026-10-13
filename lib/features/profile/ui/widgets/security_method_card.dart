import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';

/// Card shell shared by the sign-in method sections (authenticator, passkeys):
/// icon tile + title header, then [children].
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return HoomiOneUiInteractionBlock(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colors.accentSoft,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Icon(icon, color: colors.accent, size: 24),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: HoomiOneUi.mainList(
                      context,
                    )?.copyWith(fontWeight: FontWeight.w700, color: colors.ink),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Text(
      text,
      style: HoomiOneUi.body(context)?.copyWith(color: colors.inkMuted),
    );
  }
}
