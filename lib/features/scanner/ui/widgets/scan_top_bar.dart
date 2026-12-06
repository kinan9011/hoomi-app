import 'package:flutter/material.dart';

import '../../../../core/theme/breakpoints.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// Top bar of the scanner's non-camera states (desk scanner, manual-entry
/// fallback, camera explainer): `TopBar left="back"` (`hoomi-core.jsx:319`).
/// Phone: a 44 px round back button; from 900 px a glass "Back" button.
///
/// The scanner routes sit outside the shell, so this bar has no search,
/// bell or Add actions.
class ScanTopBar extends StatelessWidget implements PreferredSizeWidget {
  const ScanTopBar({
    super.key,
    required this.onClose,
    required this.closeTooltip,
    this.title,
  });

  final VoidCallback onClose;
  final String closeTooltip;
  final String? title;

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mq = MediaQuery.of(context);
    final desk = context.isExpanded;
    final back = desk
        ? HButton.glass(
            small: true,
            icon: Icons.arrow_back_rounded,
            label: l10n.commonBack,
            tooltip: closeTooltip,
            onPressed: onClose,
          )
        : HIconButton(
            icon: Icons.arrow_back_rounded,
            label: closeTooltip,
            onPressed: onClose,
          );
    return Material(
      type: MaterialType.transparency,
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          desk ? 32 : 16,
          mq.padding.top + (desk ? 22 : 10),
          desk ? 32 : 16,
          desk ? 14 : 10,
        ),
        child: Row(
          children: [
            back,
            const SizedBox(width: 10),
            Expanded(
              child: title == null
                  ? const SizedBox(height: 44)
                  : Semantics(
                      header: true,
                      child: Text(
                        title!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: desk ? TextAlign.start : TextAlign.center,
                        style: hText(context, 16, weight: FontWeight.w700),
                      ),
                    ),
            ),
            if (!desk && title != null) const SizedBox(width: 54),
          ],
        ),
      ),
    );
  }
}
