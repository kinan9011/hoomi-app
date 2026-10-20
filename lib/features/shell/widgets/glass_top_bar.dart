import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../search/ui/global_search_overlay.dart';
import 'notification_bell.dart';
import 'quick_add_sheet.dart';

enum TopBarLeading { menu, back, close, none }

/// Top bar (`TopBar`, `hoomi-core.jsx:319-340`).
///
/// Below 900 px: safe area + 10 top, 16 sides, 44 px [HIconButton]s, centred
/// 16/700 title, [actions] default to a search button. From 900 px: 22/32/14
/// padding, a glass Back/Cancel button, left-aligned title, [actions], the
/// 280 px search pill with its Ctrl K / ⌘K hint, the bell and a primary Add.
///
/// The menu button opens the nearest drawer and is left out when none is
/// reachable (medium and expanded layouts show the sidebar instead). The bar
/// sizes itself; [preferredSize] is its tallest (desktop) height.
class GlassTopBar extends StatelessWidget implements PreferredSizeWidget {
  const GlassTopBar({
    super.key,
    this.leading = TopBarLeading.menu,
    this.title,
    this.actions,
    this.onLeading,
  });

  final TopBarLeading leading;
  final Widget? title;
  final List<Widget>? actions;

  /// Overrides the leading tap; back/close default to `Navigator.maybePop`.
  final VoidCallback? onLeading;

  @override
  Size get preferredSize => const Size.fromHeight(80);

  VoidCallback _leadingAction(BuildContext context) =>
      onLeading ?? () => Navigator.of(context).maybePop();

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final desk = mq.size.width >= 900;
    final titleText = title == null
        ? null
        : Semantics(
            header: true,
            child: DefaultTextStyle.merge(
              style: hText(context, 16, weight: FontWeight.w700),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: desk ? TextAlign.start : TextAlign.center,
              child: title!,
            ),
          );
    return Material(
      type: MaterialType.transparency,
      child: desk
          // The desktop bar also holds the 280 px search pill, bell and Add:
          // at 2x text with long labels (German) they squeeze the pill's
          // label to a few pixels, so its text scale is capped at 1.25x.
          ? MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.25,
              child: Builder(
                builder: (context) => _desk(context, mq, titleText),
              ),
            )
          : _phone(context, mq, titleText),
    );
  }

  Widget _phone(BuildContext context, MediaQueryData mq, Widget? titleText) {
    final l10n = AppLocalizations.of(context)!;
    final Widget? lead = switch (leading) {
      TopBarLeading.menu => _menuButton(context),
      TopBarLeading.back => HIconButton(
        icon: Icons.arrow_back_rounded,
        label: l10n.commonBack,
        onPressed: _leadingAction(context),
      ),
      TopBarLeading.close => HIconButton(
        icon: Icons.close_rounded,
        label: l10n.commonClose,
        onPressed: _leadingAction(context),
      ),
      TopBarLeading.none => null,
    };
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16, mq.padding.top + 10, 16, 10),
      child: Row(
        children: [
          if (lead != null) ...[lead, const SizedBox(width: 10)],
          Expanded(
            child: Align(
              alignment: Alignment.center,
              child: titleText ?? const SizedBox(height: 44),
            ),
          ),
          const SizedBox(width: 10),
          _gap(actions ?? const [ShellSearchButton()]),
        ],
      ),
    );
  }

  Widget _desk(BuildContext context, MediaQueryData mq, Widget? titleText) {
    final l10n = AppLocalizations.of(context)!;
    final back = leading == TopBarLeading.back || leading == TopBarLeading.close
        ? HButton.glass(
            small: true,
            icon: leading == TopBarLeading.back
                ? Icons.arrow_back_rounded
                : Icons.close_rounded,
            label: leading == TopBarLeading.back
                ? l10n.commonBack
                : l10n.commonCancel,
            onPressed: _leadingAction(context),
          )
        : null;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(32, mq.padding.top + 22, 32, 14),
      child: Row(
        children: [
          if (back != null) ...[back, const SizedBox(width: 10)],
          // The empty Expanded keeps Back at the start and the trailing
          // group at the end when there is no title.
          Expanded(child: titleText ?? const SizedBox(height: 44)),
          if (actions != null && actions!.isNotEmpty) ...[
            _gap(actions!),
            const SizedBox(width: 10),
          ],
          // Shrinks below 280 in narrow desktop windows (900–1000 px).
          const Flexible(child: ShellSearchPill()),
          const SizedBox(width: 10),
          const NotificationBell(),
          Consumer(
            builder: (context, ref, _) => quickAddEntries(ref, l10n).isEmpty
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsetsDirectional.only(start: 10),
                    child: HButton(
                      icon: Icons.add_rounded,
                      label: l10n.shellAdd,
                      onPressed: () => showQuickAdd(context),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget? _menuButton(BuildContext context) {
    final scaffold = _drawerScaffold(context);
    if (scaffold == null) return null;
    return HIconButton(
      icon: Icons.menu_rounded,
      label: AppLocalizations.of(context)!.shellOpenMenu,
      onPressed: onLeading ?? scaffold.openDrawer,
    );
  }

  static Widget _gap(List<Widget> children) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final (i, c) in children.indexed) ...[
        if (i > 0) const SizedBox(width: 8),
        c,
      ],
    ],
  );
}

/// The nearest ancestor [Scaffold] that has a drawer, or null.
ScaffoldState? _drawerScaffold(BuildContext context) {
  var scaffold = Scaffold.maybeOf(context);
  while (scaffold != null && !scaffold.hasDrawer) {
    scaffold = scaffold.context.findAncestorStateOfType<ScaffoldState>();
  }
  return scaffold;
}

/// Menu button for an [AppBar] `leading` (see `shellLeading`), or null when
/// no drawer is reachable.
Widget? shellMenuButton(BuildContext context) {
  final scaffold = _drawerScaffold(context);
  if (scaffold == null) return null;
  return Center(
    child: HIconButton(
      icon: Icons.menu_rounded,
      label:
          AppLocalizations.of(context)?.shellOpenMenu ??
          MaterialLocalizations.of(context).openAppDrawerTooltip,
      onPressed: scaffold.openDrawer,
    ),
  );
}

/// [GlassTopBar] for screens that draw their own chrome inside the shell.
/// [leading] defaults to menu when nothing is below to pop back to (a branch
/// root), else back.
PreferredSizeWidget shellTopBar(
  BuildContext context, {
  String? title,
  List<Widget>? actions,
  TopBarLeading? leading,
}) => GlassTopBar(
  leading:
      leading ??
      ((ModalRoute.of(context)?.canPop ?? false)
          ? TopBarLeading.back
          : TopBarLeading.menu),
  title: title == null ? null : Text(title),
  actions: actions,
);

/// Round search button (phone top bar default action).
class ShellSearchButton extends StatelessWidget {
  const ShellSearchButton({super.key});

  @override
  Widget build(BuildContext context) => HIconButton(
    icon: Icons.search_rounded,
    label: AppLocalizations.of(context)!.globalSearchTooltip,
    onPressed: () => GlobalSearchOverlay.show(context),
  );
}

/// Accent add button on Home (`hoomi-home.jsx:75`) → Quick add. Hidden
/// when the user can add nothing.
class ShellAddButton extends ConsumerWidget {
  const ShellAddButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    if (quickAddEntries(ref, l10n).isEmpty) return const SizedBox.shrink();
    return HIconButton(
      icon: Icons.add_rounded,
      label: l10n.shellAddSomething,
      accent: true,
      onPressed: () => showQuickAdd(context),
    );
  }
}

/// Desktop search pill (`hoomi-core.jsx:325`): 280 × 44, "Search anything"
/// and the platform shortcut hint.
class ShellSearchPill extends StatelessWidget {
  const ShellSearchPill({super.key});

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final kbd = defaultTargetPlatform == TargetPlatform.macOS ? '⌘K' : 'Ctrl K';
    final pill = BorderRadius.circular(999);
    return Semantics(
      button: true,
      label: l10n.shellSearchAnything,
      hint: kbd,
      excludeSemantics: true,
      onTap: () => GlobalSearchOverlay.show(context),
      child: Pressable(
        onTap: () => GlobalSearchOverlay.show(context),
        borderRadius: pill,
        child: GlassSurface(
          decoration: g.bar.copyWith(borderRadius: pill),
          blur: g.barBlur,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: 44,
              maxHeight: 44,
              maxWidth: 280,
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 14, end: 8),
              child: Row(
                children: [
                  Icon(Icons.search_rounded, size: 20, color: g.inkMuted),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l10n.shellSearchAnything,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 14.5, color: g.inkMuted),
                    ),
                  ),
                  ShellKbd(kbd),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Keyboard hint chip (`kbd`, `hoomi-core.jsx:325`).
class ShellKbd extends StatelessWidget {
  const ShellKbd(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: g.hair),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: g.inkSoft,
        ),
      ),
    );
  }
}
