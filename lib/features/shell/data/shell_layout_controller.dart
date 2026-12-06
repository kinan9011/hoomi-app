import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../_shared/enabled_modules_store.dart';
import '../../auth/auth_controller.dart';
import '../../_shared/module_definitions.dart';
import '../../preferences/data/preferences_controller.dart';
import '../models/shell_layout.dart';
import 'module_nav_tree.dart';
import 'shell_layout_store.dart';

/// Key of the layout inside server `preferences.dashboard_layout` (D5).
const String kShellLayoutServerKey = 'shell_v1';

/// Pushes a layout to the server (best effort; may throw).
typedef ShellLayoutMirror = Future<void> Function(ShellLayout layout);

/// Owns the user's [ShellLayout]. Every edit stamps `updatedAt`, saves to the
/// device and schedules a debounced server mirror. Rendering code never
/// filters the stored lists; it uses the pure selectors below, so a module
/// that is off in the current collection comes back when it is on again.
class ShellLayoutController extends StateNotifier<ShellLayout> {
  ShellLayoutController(
    this._store, {
    ShellLayoutMirror? mirror,
    int Function()? now,
    this.mirrorDelay = const Duration(seconds: 1),
  }) : _mirror = mirror,
       _now = now ?? (() => DateTime.now().millisecondsSinceEpoch),
       super(defaultShellLayout());

  final ShellLayoutStore _store;
  final ShellLayoutMirror? _mirror;
  final int Function() _now;
  final Duration mirrorDelay;

  /// True once [load] resolved.
  bool loaded = false;
  Future<void>? _loading;

  // True when [state] is the user's own layout (saved, migrated, edited or
  // adopted from the server) rather than the untouched defaults.
  bool _hasLocal = false;
  bool _serverKnown = false;
  ShellLayout? _server;
  Timer? _mirrorTimer;
  // updatedAt of the last copy the server accepted; never re-pushed, so a
  // server that doesn't echo `shell_v1` can't cause a PATCH loop.
  int? _pushedAt;
  // Edits made before [load] finished; replayed on top of the loaded layout.
  final _queued = <ShellLayout Function(ShellLayout)>[];

  /// Local store → migrated old dashboard → defaults. A server copy is
  /// applied by [onServerPrefs] (it arrives after auth).
  Future<void> load() => _loading ??= _load();

  Future<void> _load() async {
    final saved = await _store.read();
    final legacy = saved == null ? await _store.readLegacyDashboard() : null;
    if (!mounted) return;
    if (saved != null) {
      _hasLocal = true;
      state = saved;
    } else if (legacy != null) {
      // updatedAt stays 0: any layout already on the server (another device)
      // wins; with none, this one is pushed.
      _hasLocal = true;
      state = migrateFromDashboardSections(legacy.order, legacy.hidden);
      unawaited(_store.write(state));
    }
    loaded = true;
    for (final edit in _queued) {
      _commit(edit(state));
    }
    _queued.clear();
    if (_serverKnown) _reconcile();
  }

  /// Server `dashboard_layout` (from loaded preferences). Missing or garbage
  /// `shell_v1` is ignored. The newer copy wins; a local copy the server
  /// lacks or has older is pushed.
  void onServerPrefs(Map<String, dynamic> dashboardLayout) {
    _serverKnown = true;
    _server = _parse(dashboardLayout[kShellLayoutServerKey]);
    if (loaded) _reconcile();
  }

  static ShellLayout? _parse(Object? raw) {
    if (raw is! Map) return null;
    try {
      return ShellLayout.fromJson(Map<String, dynamic>.from(raw));
    } catch (e) {
      printLog('[ShellLayoutController] server layout ignored: $e');
      return null;
    }
  }

  void _reconcile() {
    if (!mounted) return;
    final server = _server;
    if (server != null && (!_hasLocal || server.updatedAt > state.updatedAt)) {
      _mirrorTimer?.cancel();
      _hasLocal = true;
      _pushedAt = server.updatedAt;
      state = server;
      unawaited(_store.write(server));
    } else if (_hasLocal &&
        _pushedAt != state.updatedAt &&
        (server == null || server.updatedAt < state.updatedAt)) {
      _scheduleMirror();
    }
  }

  /// Applies [edit] now, or after [load] when it is still running.
  void _edit(ShellLayout Function(ShellLayout s) edit) {
    if (loaded) {
      _commit(edit(state));
    } else {
      _queued.add(edit);
    }
  }

  void _commit(ShellLayout next) {
    if (next == state) return;
    _hasLocal = true;
    state = next.copyWith(updatedAt: _now());
    unawaited(_store.write(state));
    _scheduleMirror();
  }

  void _scheduleMirror() {
    if (_mirror == null) return;
    _mirrorTimer?.cancel();
    _mirrorTimer = Timer(mirrorDelay, () async {
      final pushing = state;
      try {
        await _mirror(pushing);
        _pushedAt = pushing.updatedAt;
      } catch (e) {
        // Retried on the next edit or the next preferences load.
        printLog('[ShellLayoutController] server mirror failed: $e');
      }
    });
  }

  @override
  void dispose() {
    _mirrorTimer?.cancel();
    super.dispose();
  }

  // ── bar ──

  /// Adds or removes a bar shortcut. Returns false (state unchanged) when
  /// adding to a full bar; the UI says "The bar holds 3 shortcuts. Remove
  /// one first." With [usable], stored shortcuts the user can't open here
  /// (module off in this collection) don't count and make way for the new
  /// one, since the user can neither see nor unpin them.
  bool toggleBarSlot(String moduleId, {Set<String>? usable}) {
    List<String> live(List<String> s) => usable == null
        ? s
        : [
            for (final x in s)
              if (usable.contains(x)) x,
          ];
    final slots = state.barSlots;
    if (loaded &&
        !slots.contains(moduleId) &&
        live(slots).length >= kMaxBarSlots) {
      return false;
    }
    _edit((s) {
      final slots = s.barSlots;
      if (slots.contains(moduleId)) {
        return s.copyWith(barSlots: [...slots]..remove(moduleId));
      }
      final kept = slots.length < kMaxBarSlots ? slots : live(slots);
      if (kept.length >= kMaxBarSlots) return s;
      return s.copyWith(barSlots: [...kept, moduleId]);
    });
    return true;
  }

  void setBarSlots(List<String> ids) => _edit(
    (s) => s.copyWith(barSlots: ids.toSet().take(kMaxBarSlots).toList()),
  );

  void moveBarSlot(int from, int to) => _edit((s) {
    final slots = [...s.barSlots];
    if (from < 0 || from >= slots.length) return s;
    final id = slots.removeAt(from);
    slots.insert(to.clamp(0, slots.length), id);
    return s.copyWith(barSlots: slots);
  });

  // ── sidebar ──

  void togglePin(String moduleId) => _edit(
    (s) => s.copyWith(
      sidebarPins: s.sidebarPins.contains(moduleId)
          ? ([...s.sidebarPins]..remove(moduleId))
          : [...s.sidebarPins, moduleId],
    ),
  );

  void reorderSidebar(List<String> orderedIds) =>
      _edit((s) => s.copyWith(sidebarOrder: orderedIds.toSet().toList()));

  void setHidden(String moduleId, bool hidden) => _edit(
    (s) => s.copyWith(
      sidebarHidden: [
        ...s.sidebarHidden.where((id) => id != moduleId),
        if (hidden) moduleId,
      ],
    ),
  );

  /// Hides/shows the sub-page [path] under its parent row.
  void setChildHidden(String path, bool hidden) => _edit(
    (s) => s.copyWith(
      sidebarChildHidden: [
        ...s.sidebarChildHidden.where((p) => p != path),
        if (hidden) path,
      ],
    ),
  );

  /// Lifts the sub-page [path] to its own top-level row, or puts it back
  /// under its parent (dropping its place, pin and hidden flag).
  void setChildPromoted(String path, bool promoted) => _edit(
    (s) => promoted
        ? s.copyWith(
            sidebarPromoted: [
              ...s.sidebarPromoted.where((p) => p != path),
              path,
            ],
          )
        : s.copyWith(
            sidebarPromoted: [...s.sidebarPromoted.where((p) => p != path)],
            sidebarOrder: [...s.sidebarOrder.where((p) => p != path)],
            sidebarPins: [...s.sidebarPins.where((p) => p != path)],
            sidebarHidden: [...s.sidebarHidden.where((p) => p != path)],
          ),
  );

  /// Pins = bar shortcuts, default order, nothing hidden or promoted.
  void resetSidebar() => _edit(
    (s) => s.copyWith(
      sidebarPins: s.barSlots,
      sidebarOrder: const <String>[],
      sidebarHidden: const <String>[],
      sidebarChildHidden: const <String>[],
      sidebarPromoted: const <String>[],
    ),
  );

  // ── home ──

  /// Appends [b] unless a block with its id is already on Home.
  void addHomeBlock(HomeBlock b) => _edit(
    (s) =>
        s.home.any((x) => x.id == b.id) ? s : s.copyWith(home: [...s.home, b]),
  );

  void removeHomeBlock(String id) =>
      _edit((s) => s.copyWith(home: [...s.home.where((b) => b.id != id)]));

  /// Today can only be a widget, so `(today, icon)` is ignored.
  void setHomeBlockShape(String id, HomeBlockKind kind, [HomeBlockSize? size]) {
    if (id == kTodayBlockId && kind == HomeBlockKind.icon) return;
    final next = kind == HomeBlockKind.icon
        ? HomeBlock.icon(id)
        : HomeBlock.widget(id, size ?? HomeBlockSize.small);
    _edit(
      (s) => s.copyWith(home: [for (final b in s.home) b.id == id ? next : b]),
    );
  }

  /// Widget [id] dragged to [cols] x [rows] cells; [size] follows the width
  /// so the body picks its small or wide layout.
  void resizeHomeBlock(String id, int cols, int rows, HomeBlockSize size) =>
      _edit(
        (s) => s.copyWith(
          home: [
            for (final b in s.home)
              b.id == id && b.kind == HomeBlockKind.widget
                  ? b.copyWith(cols: cols, rows: rows, size: size, grid: 2)
                  : b,
          ],
        ),
      );

  /// Design `setOrder`: [visibleIdsInOrder] first, then the blocks the UI
  /// didn't show (module off, unknown widget) in their old order.
  void reorderHome(List<String> visibleIdsInOrder) => _edit((s) {
    final byId = {for (final b in s.home) b.id: b};
    final visible = [for (final id in visibleIdsInOrder.toSet()) ?byId[id]];
    final shown = {for (final b in visible) b.id};
    return s.copyWith(
      home: [...visible, ...s.home.where((b) => !shown.contains(b.id))],
    );
  });

  void applyHomePreset(HomePreset p) =>
      _edit((s) => s.copyWith(home: homePresetBlocks(p)));

  // ── modules (design `ModulesScreen.toggle`, `hoomi-screens2.jsx:195`) ──

  /// Turned on by the user: its Home block becomes an icon at the end (a
  /// stale block is replaced). Not added back to the bar.
  void onModuleEnabled(String id) => _edit(
    (s) => s.copyWith(
      home: [...s.home.where((b) => b.id != id), HomeBlock.icon(id)],
    ),
  );

  /// Turned off by the user: drop it from Home, the bar and the pins.
  void onModuleDisabled(String id) => _edit(
    (s) => s.copyWith(
      home: [...s.home.where((b) => b.id != id)],
      barSlots: [...s.barSlots.where((x) => x != id)],
      sidebarPins: [...s.sidebarPins.where((x) => x != id)],
    ),
  );

  /// The import prompt was answered or the import hub opened.
  void markImportPromptSeen() =>
      _edit((s) => s.importPromptSeen ? s : s.copyWith(importPromptSeen: true));

  /// Onboarding finish / reset. The import-prompt answer is not part of the
  /// look, so a reset or replay keeps it.
  void replaceAll(ShellLayout l) => _edit(
    (s) =>
        l.copyWith(importPromptSeen: s.importPromptSeen || l.importPromptSeen),
  );
}

/// Old dashboard section → Home blocks (Task 3.4). The old sections were
/// full width, so the ones whose one-tap links now live in a module widget's
/// wide body (Wave 12, D4 / R6) migrate as wide widgets: wardrobe, printing,
/// maintenance, subscriptions, and Upcoming as Today plus the Calendar
/// widget (its event links).
const Map<String, List<HomeBlock>> _legacySectionBlocks = {
  'upcoming': [
    HomeBlock(
      id: kTodayBlockId,
      kind: HomeBlockKind.widget,
      size: HomeBlockSize.wide,
    ),
    HomeBlock(
      id: 'calendar',
      kind: HomeBlockKind.widget,
      size: HomeBlockSize.wide,
    ),
  ],
  'inventory': [
    HomeBlock(
      id: 'inventory',
      kind: HomeBlockKind.widget,
      size: HomeBlockSize.small,
    ),
  ],
  'expenses': [
    HomeBlock(
      id: 'expenses',
      kind: HomeBlockKind.widget,
      size: HomeBlockSize.wide,
    ),
  ],
  'wardrobe': [
    HomeBlock(
      id: 'wardrobe',
      kind: HomeBlockKind.widget,
      size: HomeBlockSize.wide,
    ),
  ],
  'pantry': [
    HomeBlock(id: 'food', kind: HomeBlockKind.widget, size: HomeBlockSize.wide),
  ],
  'printing': [
    HomeBlock(
      id: 'printing',
      kind: HomeBlockKind.widget,
      size: HomeBlockSize.wide,
    ),
  ],
  'subscriptions': [
    HomeBlock(
      id: 'subscriptionTracker',
      kind: HomeBlockKind.widget,
      size: HomeBlockSize.wide,
    ),
  ],
  'utilities': [
    HomeBlock(
      id: 'utilities.meterSummary',
      kind: HomeBlockKind.widget,
      size: HomeBlockSize.wide,
    ),
  ],
  'maintenance': [
    HomeBlock(
      id: 'maintenance',
      kind: HomeBlockKind.widget,
      size: HomeBlockSize.wide,
    ),
  ],
};

/// Home from the old dashboard customisation: sections in saved order
/// (sections missing from it follow in the old default order) minus hidden
/// ones, then the icons preset's app icons not already on Home. Bar and pins
/// are the defaults; `updatedAt` stays 0 so a server copy wins over it.
ShellLayout migrateFromDashboardSections(
  List<String> order,
  Set<String> hidden,
) {
  final sections = {
    ...order.where(_legacySectionBlocks.containsKey),
    ..._legacySectionBlocks.keys,
  }.where((s) => !hidden.contains(s));
  final home = [for (final s in sections) ..._legacySectionBlocks[s]!];
  final onHome = {for (final b in home) b.id};
  for (final b in homePresetBlocks(HomePreset.icons)) {
    if (b.kind == HomeBlockKind.icon && onHome.add(b.id)) home.add(b);
  }
  return defaultShellLayout().copyWith(home: home);
}

// ── selectors (pure, used by the shell UI) ──

/// Bar shortcuts the user can open right now (at most [kMaxBarSlots], also
/// for an oversized server copy); storage keeps the rest.
List<String> visibleBarSlots(ShellLayout l, Set<String> usable) => [
  for (final id in l.barSlots)
    if (usable.contains(id)) id,
].take(kMaxBarSlots).toList();

/// Home blocks to render: Today, usable modules, and registered legacy
/// widgets (`module.widget`) whose module is usable. Unknown ids stay stored.
List<HomeBlock> visibleHome(
  ShellLayout l,
  Set<String> usable,
  Set<String> registeredWidgetIds,
) => [
  for (final b in l.home)
    if (_blockVisible(b.id, usable, registeredWidgetIds)) b,
];

bool _blockVisible(String id, Set<String> usable, Set<String> registered) {
  if (id == kTodayBlockId) return true;
  if (HoomiModule.fromId(id) != null) return usable.contains(id);
  if (!registered.contains(id)) return false;
  final owner = id.split('.').first;
  return HoomiModule.fromId(owner) == null || usable.contains(owner);
}

/// Top-level ids the sidebar/drawer can list below the fixed Items and Rooms
/// rows: module ids and, for the sub-pages in `sidebarPromoted`, their route
/// paths. Follows `sidebarOrder`; missing modules follow in [HoomiModule]
/// order, each followed by its promoted sub-pages not placed yet. Hidden ids
/// are included; the scanner is not.
List<String> sidebarCandidates(
  ShellLayout l,
  Set<String> usable, {
  List<ModuleNavNode> tree = const [],
}) {
  const fixed = {'inventory', 'locations'};
  final promoted = l.sidebarPromoted.toSet();
  final parentOf = {
    for (final n in tree)
      for (final c in n.children)
        if (promoted.contains(c.route)) c.route: n.module.id,
  };
  bool listable(String id) => id.startsWith('/')
      ? usable.contains(parentOf[id]) && !fixed.contains(parentOf[id])
      : usable.contains(id) &&
            !fixed.contains(id) &&
            HoomiModule.fromId(id)?.group != null;
  final order = {
    ...l.sidebarOrder,
    for (final m in HoomiModule.values) ...[
      m.id,
      for (final e in parentOf.entries)
        if (e.value == m.id) e.key,
    ],
  };
  return [
    for (final id in order)
      if (listable(id) && (!id.startsWith('/') || promoted.contains(id))) id,
  ];
}

/// Sidebar/drawer sections below the fixed Items and Rooms rows: the
/// [sidebarCandidates] minus hidden ones, split into pins and the rest.
({List<String> pins, List<String> rest}) sidebarSections(
  ShellLayout l,
  Set<String> usable, {
  List<ModuleNavNode> tree = const [],
}) {
  final shown = [
    for (final id in sidebarCandidates(l, usable, tree: tree))
      if (!l.sidebarHidden.contains(id)) id,
  ];
  final pins = [...l.sidebarPins.toSet().where(shown.contains)];
  return (pins: pins, rest: [...shown.where((id) => !pins.contains(id))]);
}

/// [n]'s sub-pages that stay under its row.
List<ModuleNavChild> visibleChildren(ModuleNavNode n, ShellLayout l) => [
  for (final c in n.children)
    if (!l.sidebarChildHidden.contains(c.route) &&
        !l.sidebarPromoted.contains(c.route))
      c,
];

final shellLayoutStoreProvider = Provider<ShellLayoutStore>(
  (ref) => const ShellLayoutStore(),
);

final shellLayoutControllerProvider =
    StateNotifierProvider<ShellLayoutController, ShellLayout>((ref) {
      // A new account gets a fresh controller (logout clears the device copy
      // in AuthController._clearSession), so nothing leaks between users.
      ref.watch(authControllerProvider.select((s) => s.user?.id));
      final c = ShellLayoutController(
        ref.watch(shellLayoutStoreProvider),
        mirror: (layout) async {
          final prefs = ref.read(preferencesControllerProvider.notifier);
          // Before the first load the cached layout map is a blank
          // placeholder; merging into it would drop the server's other keys.
          if (!prefs.loaded) throw StateError('preferences not loaded');
          await prefs.patchDashboardLayout({
            ...ref.read(preferencesControllerProvider).dashboardLayout,
            kShellLayoutServerKey: layout.toJson(),
          });
        },
      );
      ref.listen(preferencesControllerProvider, (_, next) {
        if (ref.read(preferencesControllerProvider.notifier).loaded) {
          c.onServerPrefs(next.dashboardLayout);
        }
      }, fireImmediately: true);
      // Only user toggles: a collection switch or tier change alters what is
      // usable, and rendering filters that; storage must not change.
      // Toggles made while no shell is watching this provider are not seen.
      final toggles = ref
          .watch(enabledModulesControllerProvider.notifier)
          .userToggles
          .listen(
            (t) =>
                t.enabled ? c.onModuleEnabled(t.id) : c.onModuleDisabled(t.id),
          );
      ref.onDispose(toggles.cancel);
      c.load();
      return c;
    });
