import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/adaptive_shell.dart' show openModuleRoute;
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../auth/auth_controller.dart';
import '../data/module_nav_tree.dart';
import '../data/shell_layout_controller.dart';

/// Opens the All apps sheet (`AllAppsSheet`, `hoomi-home.jsx:188-229`): a
/// grid of the apps the user can open (tap opens; in pin mode tap adds or
/// removes a bottom-bar shortcut), the apps that are off with "Turn on", and
/// "Manage apps". [pinMode] opens it already choosing bar shortcuts (Look &
/// feel "Add a shortcut").
Future<void> showAllApps(BuildContext context, {bool pinMode = false}) {
  // The sheet's own context is gone once it closes; navigate from the root
  // navigator's (it sits below the router, so `go`/`push` still work).
  final navContext = Navigator.of(context, rootNavigator: true).context;
  return showGlassSheet<void>(
    context,
    title: AppLocalizations.of(context)!.shellAllApps,
    tall: true,
    builder: (_) =>
        _AllAppsBody(navigatorContext: navContext, pinMode: pinMode),
  );
}

/// Content of [showAllApps].
class _AllAppsBody extends ConsumerStatefulWidget {
  const _AllAppsBody({required this.navigatorContext, this.pinMode = false});

  /// Context that outlives the sheet, used to open a module after closing.
  final BuildContext navigatorContext;

  /// Start in pin mode.
  final bool pinMode;

  @override
  ConsumerState<_AllAppsBody> createState() => _AllAppsBodyState();
}

class _AllAppsBodyState extends ConsumerState<_AllAppsBody> {
  late bool _pinMode = widget.pinMode;

  void _tap(HoomiModule m) {
    final l10n = AppLocalizations.of(context)!;
    if (_pinMode) {
      final ok = ref
          .read(shellLayoutControllerProvider.notifier)
          .toggleBarSlot(m.id, usable: ref.read(shellModulesProvider));
      if (!ok) showHToast(context, l10n.shellBarFull);
      return;
    }
    Navigator.of(context).pop();
    openModuleRoute(widget.navigatorContext, m.rootRoute);
  }

  Future<void> _turnOn(HoomiModule m) async {
    final l10n = AppLocalizations.of(context)!;
    // A second tap before the toggle lands would turn it straight off.
    if (ref.read(enabledModulesProvider).contains(m.id)) return;
    // The shell layout controller hears the toggle and adds the Home icon.
    await ref.read(enabledModulesControllerProvider.notifier).toggle(m.id);
    if (mounted) showHToast(context, l10n.shellTurnedOn(m.shortLabel(l10n)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final layout = ref.watch(shellLayoutControllerProvider);
    final openable = ref.watch(shellModulesProvider);
    final enabled = ref.watch(enabledModulesProvider);
    final user = ref.watch(authControllerProvider.select((s) => s.user));
    bool roleAllows(HoomiModule m) {
      final p = m.requiredPermission;
      return p == null ||
          user == null ||
          user.isSuperuser ||
          user.permissions.contains(p);
    }

    final on = [
      for (final m in HoomiModule.values)
        if (m.group != null && openable.contains(m.id)) m,
    ];
    final off = [
      for (final m in HoomiModule.values)
        if (m.group != null && !enabled.contains(m.id)) m,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // hoomi-home.jsx:203-207
        GlassCard(
          flat: true,
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(Icons.push_pin_rounded, color: g.accentText),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _pinMode
                      ? l10n.shellPinBarActive(
                          visibleBarSlots(layout, openable).length,
                        )
                      : l10n.shellPinBarIdle,
                  style: hText(context, 14, color: g.inkSoft, height: 1.35),
                ),
              ),
              const SizedBox(width: 12),
              _pinMode
                  ? HButton(
                      small: true,
                      label: l10n.shellDone,
                      onPressed: () => setState(() => _pinMode = false),
                    )
                  : HButton.tonal(
                      small: true,
                      label: l10n.shellChoose,
                      onPressed: () => setState(() => _pinMode = true),
                    ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        // hoomi-home.jsx:208-221: 4 columns, gap 18px 6px.
        LayoutBuilder(
          builder: (context, c) {
            final w = (c.maxWidth - 3 * 6) / 4;
            return Wrap(
              spacing: 6,
              runSpacing: 18,
              children: [
                for (final m in on)
                  SizedBox(
                    width: w,
                    child: _AppTile(
                      module: m,
                      pinned: layout.barSlots.contains(m.id),
                      pinMode: _pinMode,
                      onTap: () => _tap(m),
                    ),
                  ),
              ],
            );
          },
        ),
        if (off.isNotEmpty) ...[
          // hoomi-home.jsx:222-225
          SecTitle(title: l10n.shellNotTurnedOn),
          for (var i = 0; i < off.length; i++)
            HRow(
              divider: i > 0,
              leading: _Greyed(child: ModIcon.module(off[i], size: 42)),
              title: Text(off[i].shortLabel(l10n)),
              subtitle: Text(off[i].description(l10n)),
              trailing: roleAllows(off[i])
                  ? HButton.tonal(
                      small: true,
                      label: l10n.moduleOffTurnOn,
                      onPressed: () => _turnOn(off[i]),
                    )
                  : null,
            ),
        ],
        const SizedBox(height: 18),
        // hoomi-home.jsx:226
        HButton.glass(
          full: true,
          icon: Icons.tune_rounded,
          label: l10n.shellManageApps,
          onPressed: () {
            Navigator.of(context).pop();
            widget.navigatorContext.push(Routes.settingsModules_);
          },
        ),
      ],
    );
  }
}

/// One grid tile: 60 px icon, accent pin badge when it is a bar shortcut,
/// name 12.5/700 on one line (`hoomi-home.jsx:211-219`).
class _AppTile extends StatelessWidget {
  const _AppTile({
    required this.module,
    required this.pinned,
    required this.pinMode,
    required this.onTap,
  });

  final HoomiModule module;
  final bool pinned;
  final bool pinMode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final name = module.shortLabel(l10n);
    return Semantics(
      button: true,
      label: pinned ? '$name, ${l10n.shellPinnedToBar}' : name,
      toggled: pinMode ? pinned : null,
      onTap: onTap,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Opacity(
                opacity: pinMode && !pinned ? 0.55 : 1,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    ModIcon.module(module, size: 60),
                    if (pinned)
                      PositionedDirectional(
                        top: -6,
                        end: -6,
                        child: Container(
                          width: 24,
                          height: 24,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: g.accent,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.push_pin_rounded,
                            size: 15,
                            color: g.accentInk,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 7),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: hText(
                  context,
                  12.5,
                  weight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Design `filter: grayscale(0.6); opacity: 0.8` (`hoomi-home.jsx:225`).
class _Greyed extends StatelessWidget {
  const _Greyed({required this.child});

  final Widget child;

  // Saturation 0.4 (= 60 % grayscale), Rec. 709 luma.
  static const double _s = 0.4;
  static const double _r = 0.2126 * (1 - _s);
  static const double _g = 0.7152 * (1 - _s);
  static const double _b = 0.0722 * (1 - _s);

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.8,
      child: ColorFiltered(
        colorFilter: const ColorFilter.matrix(<double>[
          _r + _s, _g, _b, 0, 0, //
          _r, _g + _s, _b, 0, 0, //
          _r, _g, _b + _s, 0, 0, //
          0, 0, 0, 1, 0, //
        ]),
        child: child,
      ),
    );
  }
}
