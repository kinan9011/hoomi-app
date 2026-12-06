// "Add to Home" (`HomeAddSheet`, `hoomi-home.jsx:162`): start from a preset,
// add what isn't on Home yet as an icon or widget, or add one of the old
// dashboard's sections.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/data/module_nav_tree.dart';
import '../../shell/data/shell_layout_controller.dart';
import '../../shell/models/shell_layout.dart';
import 'home_widget_registry.dart';

Future<void> showHomeAddSheet(BuildContext context) => showGlassSheet<void>(
  context,
  title: AppLocalizations.of(context)!.homeAddTitle,
  tall: true,
  builder: (_) => const _HomeAddSheet(),
);

class _HomeAddSheet extends ConsumerWidget {
  const _HomeAddSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final c = ref.read(shellLayoutControllerProvider.notifier);
    final on = {
      for (final b in ref.watch(shellLayoutControllerProvider).home) b.id,
    };
    final usable = ref.watch(shellModulesProvider);
    final registry = homeWidgetRegistry(l10n);
    final missing = [
      if (!on.contains(kTodayBlockId)) registry[kTodayBlockId]!,
      for (final m in HoomiModule.values)
        if (usable.contains(m.id) &&
            !on.contains(m.id) &&
            registry[m.id] != null)
          registry[m.id]!,
    ];
    final legacy = [
      for (final id in kHomeLegacyWidgetIds)
        if (!on.contains(id) && usable.contains(registry[id]!.module!.id))
          registry[id]!,
    ];
    final extras = [
      for (final id in kHomeExtraWidgetIds)
        if (!on.contains(id) &&
            (registry[id]!.module == null ||
                usable.contains(registry[id]!.module!.id)))
          registry[id]!,
    ];

    void preset(HomePreset p) {
      c.applyHomePreset(p);
      Navigator.of(context).pop();
    }

    void add(HomeWidgetSpec spec, HomeBlock block) {
      c.addHomeBlock(block);
      showHToast(context, l10n.homeAddedToast(spec.title(l10n)));
    }

    Widget leading(HomeWidgetSpec spec) => spec.id == kTodayBlockId
        ? Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: g.warn.bg,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(spec.icon, color: g.warn.fg),
          )
        : ModIcon(hue: spec.hue, icon: spec.icon, size: 42);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 8),
          child: Text(
            l10n.homeStartFromLayout,
            style: hText(
              context,
              14,
              weight: FontWeight.w800,
              color: g.inkSoft,
            ),
          ),
        ),
        OptionCardGrid(
          children: [
            for (final (p, icon, title, subtitle) in [
              (
                HomePreset.icons,
                Icons.apps_rounded,
                l10n.homePresetIcons,
                l10n.homePresetIconsDesc,
              ),
              (
                HomePreset.widgets,
                Icons.dashboard_rounded,
                l10n.homePresetWidgets,
                l10n.homePresetWidgetsDesc,
              ),
              (
                HomePreset.mix,
                Icons.view_quilt_rounded,
                l10n.homePresetMix,
                l10n.homePresetMixDesc,
              ),
            ])
              OptionCard(
                selected: null,
                icon: icon,
                title: title,
                subtitle: subtitle,
                onTap: () => preset(p),
              ),
          ],
        ),
        SecTitle(title: l10n.homeNotOnHomeYet),
        if (missing.isEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 4, 4, 10),
            child: Text(
              l10n.homeEverythingOnHome,
              style: hText(context, 15, color: g.inkSoft),
            ),
          ),
        for (final (i, spec) in missing.indexed)
          _AddRow(
            divider: i > 0,
            leading: leading(spec),
            title: spec.title(l10n),
            subtitle: spec.module?.description(l10n) ?? l10n.todayBlockDesc,
            buttons: [
              if (spec.allowIcon)
                (
                  HButtonKind.glass,
                  l10n.homeAddIcon,
                  () => add(spec, HomeBlock.icon(spec.id)),
                ),
              (
                HButtonKind.tonal,
                l10n.homeAddWidget,
                () => add(
                  spec,
                  HomeBlock.widget(
                    spec.id,
                    spec.module == null
                        ? HomeBlockSize.wide
                        : HomeBlockSize.small,
                  ),
                ),
              ),
            ],
          ),
        if (extras.isNotEmpty) ...[
          SecTitle(title: l10n.homeNewWidgets),
          for (final (i, spec) in extras.indexed)
            _AddRow(
              divider: i > 0,
              leading: leading(spec),
              title: spec.title(l10n),
              subtitle: spec.description?.call(l10n),
              buttons: [
                (
                  HButtonKind.tonal,
                  l10n.homeAdd,
                  () => add(
                    spec,
                    HomeBlock.widget(
                      spec.id,
                      spec.sizes.contains(HomeBlockSize.small)
                          ? HomeBlockSize.small
                          : HomeBlockSize.wide,
                    ),
                  ),
                ),
              ],
            ),
        ],
        if (legacy.isNotEmpty) ...[
          SecTitle(title: l10n.homeMoreWidgets),
          for (final (i, spec) in legacy.indexed)
            _AddRow(
              divider: i > 0,
              leading: leading(spec),
              title: spec.title(l10n),
              buttons: [
                (
                  HButtonKind.tonal,
                  l10n.homeAdd,
                  () =>
                      add(spec, HomeBlock.widget(spec.id, HomeBlockSize.wide)),
                ),
              ],
            ),
        ],
      ],
    );
  }
}

/// An add-sheet row: small buttons trailing, or on a second line under the
/// text when they'd leave the title too little room (narrow / large text).
class _AddRow extends StatelessWidget {
  const _AddRow({
    required this.divider,
    required this.leading,
    required this.title,
    this.subtitle,
    required this.buttons,
  });

  final bool divider;
  final Widget leading;
  final String title;
  final String? subtitle;
  final List<(HButtonKind, String, VoidCallback)> buttons;

  @override
  Widget build(BuildContext context) {
    final style = hText(context, 14, weight: FontWeight.w700);
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    // HButton(small): 14 px padding a side, at least 44 wide; 6 px gaps.
    var buttonsWidth = 6.0 * (buttons.length - 1);
    for (final (_, label, _) in buttons) {
      final text = TextPainter(
        text: TextSpan(text: label, style: style),
        textScaler: scaler,
        textDirection: direction,
        maxLines: 1,
      )..layout();
      buttonsWidth += math.max(44, text.width + 28);
      text.dispose();
    }
    final widgets = [
      for (final (kind, label, onPressed) in buttons)
        HButton(kind: kind, small: true, label: label, onPressed: onPressed),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        // Row padding 2×4, leading 42 + 14 gap, 14 gap before trailing.
        final titleRoom = constraints.maxWidth - 8 - 56 - 14 - buttonsWidth;
        final trailing = titleRoom >= 110;
        final wrap = Wrap(spacing: 6, runSpacing: 6, children: widgets);
        return HRow(
          divider: divider,
          leading: leading,
          title: Text(title),
          subtitle: trailing
              ? (subtitle == null ? null : Text(subtitle!))
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (subtitle != null) Text(subtitle!),
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: wrap,
                    ),
                  ],
                ),
          trailing: trailing
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final (i, w) in widgets.indexed) ...[
                      if (i > 0) const SizedBox(width: 6),
                      w,
                    ],
                  ],
                )
              : null,
        );
      },
    );
  }
}
