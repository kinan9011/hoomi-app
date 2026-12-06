import 'package:flutter/material.dart';

import '../theme/hoomi_glass.dart';
import 'glass/glass.dart';

/// Shared section header used across dashboard and item screens.
///
/// The design's `SecTitle` (`hoomi-core.jsx:263`): a sentence-case 18/800
/// heading on the left and an optional accent text action on the right.
/// Vertical rhythm stays as before (callers already space their sections).
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.label,
    this.actionLabel,
    this.onAction,
  });

  final String label;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 4, 8),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: hText(
                  context,
                  18,
                  weight: FontWeight.w800,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ),
          if (actionLabel != null) ...[
            const SizedBox(width: 8),
            // TextButton (not a bare GestureDetector) gives the link a 48dp
            // hit area, ink feedback, and button semantics.
            // Flexible so a long label at large text scales ellipsizes
            // instead of overflowing the row.
            Flexible(
              child: TextButton(
                onPressed: onAction,
                style: TextButton.styleFrom(
                  foregroundColor: g.accentText,
                  minimumSize: const Size(48, 48),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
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
        ],
      ),
    );
  }
}
