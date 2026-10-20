import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// Form top bar (`TopBar left="close"`, `hoomi-screens1.jsx:134`): close,
/// centred title and a small primary Save. Close pops through the form's own
/// `PopScope`, so unsaved changes still ask first.
///
/// Not `GlassTopBar`: on desktop that one adds the shell's search, bell and
/// Add, which don't belong on a form.
class WardrobeFormTopBar extends StatelessWidget
    implements PreferredSizeWidget {
  const WardrobeFormTopBar({
    super.key,
    required this.title,
    this.showSave = false,
    this.onSave,
  });

  final String title;

  /// Loading / error / not-found states leave Save out (the title stays
  /// centred); while a save is in flight it is shown disabled ([onSave] null).
  final bool showSave;
  final VoidCallback? onSave;

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final mq = MediaQuery.of(context);
    final desk = mq.size.width >= 900;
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
            HIconButton(
              icon: Icons.close_rounded,
              label: l10n.commonClose,
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: desk ? TextAlign.start : TextAlign.center,
                  style: hText(
                    context,
                    desk ? 22 : 16,
                    weight: desk ? FontWeight.w800 : FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            _save(context, l10n),
          ],
        ),
      ),
    );
  }

  Widget _save(BuildContext context, AppLocalizations l10n) {
    if (!showSave) return const SizedBox(width: 44);
    final scale = MediaQuery.textScalerOf(context).scale(1);
    // An accent check on narrow / large-text bars keeps the title its room.
    if (MediaQuery.sizeOf(context).width / scale < 400) {
      return HIconButton(
        icon: Icons.check_rounded,
        label: l10n.save,
        accent: true,
        onPressed: onSave,
      );
    }
    // The small pill is 40; stretch it to the 44 px tap-target floor.
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: HButton(small: true, label: l10n.save, onPressed: onSave),
    );
  }
}
