// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../_shared/module_definitions.dart';

part 'shell_layout.freezed.dart';
part 'shell_layout.g.dart';

/// User-customised shell: bottom-bar shortcuts, sidebar/drawer pins, order
/// and hidden apps, and Home blocks (D2–D5). Ids are [HoomiModule.id]s,
/// [kTodayBlockId] or a legacy widget id; unknown ids are kept so a newer
/// build's blocks survive a round-trip through an older one.

enum HomeBlockKind { icon, widget }

enum HomeBlockSize { small, wide }

/// The bar holds Home + this many shortcuts + More (`hoomi-core.jsx:352`).
const int kMaxBarSlots = 3;

@freezed
abstract class HomeBlock with _$HomeBlock {
  const HomeBlock._();

  const factory HomeBlock({
    required String id,
    required HomeBlockKind kind,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    HomeBlockSize? size,

    /// Widget span the user dragged it to, in grid cells; null = [size]'s
    /// default (4 or 8 columns, the widget's own rows).
    int? cols,
    int? rows,

    /// Cell resolution [cols] / [rows] were saved at. null = the original
    /// coarse grid (half as many cells); 2 = the current fine grid. Lets old
    /// layouts keep their look without rewriting them.
    int? grid,
  }) = _HomeBlock;

  factory HomeBlock.icon(String id) =>
      HomeBlock(id: id, kind: HomeBlockKind.icon);

  factory HomeBlock.widget(
    String id, [
    HomeBlockSize size = HomeBlockSize.small,
  ]) => HomeBlock(id: id, kind: HomeBlockKind.widget, size: size);

  factory HomeBlock.fromJson(Map<String, dynamic> json) =>
      _$HomeBlockFromJson(json);
}

@freezed
abstract class ShellLayout with _$ShellLayout {
  @JsonSerializable(explicitToJson: true)
  const factory ShellLayout({
    /// Bottom-bar shortcuts, at most [kMaxBarSlots] module ids.
    @Default(<String>[]) List<String> barSlots,
    @JsonKey(fromJson: _homeFromJson)
    @Default(<HomeBlock>[])
    List<HomeBlock> home,
    @Default(<String>[]) List<String> sidebarPins,

    /// Full "all apps" order; ids missing here follow in [HoomiModule] order.
    @Default(<String>[]) List<String> sidebarOrder,
    @Default(<String>[]) List<String> sidebarHidden,

    /// Module sub-page routes hidden from under their parent row.
    @Default(<String>[]) List<String> sidebarChildHidden,

    /// Module sub-page routes shown as their own top-level row. Their paths
    /// (always `/…`, so never a module id) also appear in [sidebarOrder],
    /// [sidebarPins] and [sidebarHidden].
    @Default(<String>[]) List<String> sidebarPromoted,

    /// The "Coming from another app?" import prompt was answered (either
    /// way) or the import hub opened. Per user and synced with the layout, so
    /// it shows once across devices.
    @Default(false) bool importPromptSeen,

    /// Last edit, ms since epoch. 0 = never edited (defaults); the newer of
    /// the local and server copies wins.
    @Default(0) int updatedAt,
  }) = _ShellLayout;

  factory ShellLayout.fromJson(Map<String, dynamic> json) =>
      _$ShellLayoutFromJson(json);
}

/// Blocks with an unknown kind (or otherwise malformed) are dropped; the
/// rest of the layout still loads.
List<HomeBlock> _homeFromJson(Object? raw) => [
  if (raw is List)
    for (final b in raw) ?_tryBlock(b),
];

HomeBlock? _tryBlock(Object? raw) {
  if (raw is! Map) return null;
  try {
    return HomeBlock.fromJson(Map<String, dynamic>.from(raw));
  } catch (_) {
    return null;
  }
}

enum HomePreset { icons, widgets, mix }

/// Design home presets (`hoomi-core.jsx:30-34`) with design ids mapped to
/// [HoomiModule] ids.
List<HomeBlock> homePresetBlocks(HomePreset p) {
  final today = HomeBlock.widget(kTodayBlockId, HomeBlockSize.wide);
  List<HomeBlock> icons(List<HoomiModule> ms) => [
    for (final m in ms) HomeBlock.icon(m.id),
  ];
  return switch (p) {
    HomePreset.icons => [
      today,
      ...icons(const [
        HoomiModule.inventory,
        HoomiModule.food,
        HoomiModule.shopping,
        HoomiModule.expenses,
        HoomiModule.maintenance,
        HoomiModule.calendar,
        HoomiModule.subscriptionTracker,
        HoomiModule.utilities,
        HoomiModule.recipes,
        HoomiModule.supplies,
        HoomiModule.wardrobe,
        HoomiModule.reports,
        HoomiModule.tags,
      ]),
    ],
    HomePreset.widgets => [
      for (final (m, size) in const [
        (HoomiModule.food, HomeBlockSize.wide),
        (HoomiModule.inventory, HomeBlockSize.small),
        (HoomiModule.shopping, HomeBlockSize.small),
        (HoomiModule.expenses, HomeBlockSize.wide),
        (HoomiModule.maintenance, HomeBlockSize.small),
        (HoomiModule.calendar, HomeBlockSize.small),
        (HoomiModule.subscriptionTracker, HomeBlockSize.small),
        (HoomiModule.utilities, HomeBlockSize.small),
      ])
        HomeBlock.widget(m.id, size),
      ...icons(const [
        HoomiModule.recipes,
        HoomiModule.supplies,
        HoomiModule.wardrobe,
        HoomiModule.reports,
      ]),
    ],
    HomePreset.mix => [
      today,
      HomeBlock.widget(HoomiModule.expenses.id),
      ...icons(const [
        HoomiModule.inventory,
        HoomiModule.food,
        HoomiModule.shopping,
        HoomiModule.maintenance,
        HoomiModule.calendar,
        HoomiModule.subscriptionTracker,
        HoomiModule.utilities,
        HoomiModule.recipes,
        HoomiModule.supplies,
        HoomiModule.wardrobe,
        HoomiModule.reports,
        HoomiModule.tags,
      ]),
    ],
  };
}

/// Frost bar preset (`hoomi-core.jsx:36`).
const List<String> kDefaultBarSlots = ['locations', 'food', 'shopping'];

/// Fresh layout: Frost bar, icons home, pins = bar. `updatedAt` 0 so any
/// saved server copy wins over it.
ShellLayout defaultShellLayout() => ShellLayout(
  barSlots: kDefaultBarSlots,
  home: homePresetBlocks(HomePreset.icons),
  sidebarPins: kDefaultBarSlots,
);
