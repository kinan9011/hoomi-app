// Dashboard section customisation (Wave 3): which module sections show, and
// in what order. Persisted device-locally — this is UI chrome, not server
// state, same reasoning as `Env.keyEnabledModules`.

import 'package:flutter/material.dart' show IconData, Icons;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';

/// One dashboard section. Order here is the default order shown to a user
/// who has never customised anything — append new sections at the end so
/// existing users' saved order isn't reshuffled by an app update.
enum DashboardSectionId {
  upcoming,
  inventory,
  expenses,
  wardrobe,
  pantry,
  printing,
  subscriptions,
  utilities,
  maintenance,
}

extension DashboardSectionIdX on DashboardSectionId {
  /// Whether this section's underlying module(s) are enabled. `upcoming`
  /// always shows (it renders nothing itself when every source is off).
  bool isEnabledFor(Set<String> enabledModules) {
    bool has(HoomiModule m) => enabledModules.contains(m.id);
    return switch (this) {
      DashboardSectionId.upcoming => true,
      DashboardSectionId.inventory => has(HoomiModule.inventory),
      DashboardSectionId.expenses => has(HoomiModule.expenses),
      DashboardSectionId.wardrobe => has(HoomiModule.wardrobe),
      DashboardSectionId.pantry =>
        has(HoomiModule.food) ||
            has(HoomiModule.supplies) ||
            has(HoomiModule.shopping) ||
            has(HoomiModule.recipes),
      DashboardSectionId.printing => has(HoomiModule.printing),
      DashboardSectionId.subscriptions => has(HoomiModule.subscriptionTracker),
      DashboardSectionId.utilities => has(HoomiModule.utilities),
      DashboardSectionId.maintenance => has(HoomiModule.maintenance),
    };
  }

  IconData get icon => switch (this) {
    DashboardSectionId.upcoming => Icons.event_note_outlined,
    DashboardSectionId.inventory => HoomiModule.inventory.icon,
    DashboardSectionId.expenses => HoomiModule.expenses.icon,
    DashboardSectionId.wardrobe => HoomiModule.wardrobe.icon,
    DashboardSectionId.pantry => Icons.kitchen_outlined,
    DashboardSectionId.printing => HoomiModule.printing.icon,
    DashboardSectionId.subscriptions => HoomiModule.subscriptionTracker.icon,
    DashboardSectionId.utilities => HoomiModule.utilities.icon,
    DashboardSectionId.maintenance => HoomiModule.maintenance.icon,
  };

  String label(AppLocalizations l10n) => switch (this) {
    DashboardSectionId.upcoming => l10n.dashboardUpcomingTitle,
    DashboardSectionId.inventory => l10n.dashboardInventorySnapshot,
    DashboardSectionId.expenses => HoomiModule.expenses.shortLabel(l10n),
    DashboardSectionId.wardrobe => HoomiModule.wardrobe.shortLabel(l10n),
    DashboardSectionId.pantry => l10n.dashboardPantrySnapshot,
    DashboardSectionId.printing => l10n.dashboard3dPrinting,
    DashboardSectionId.subscriptions =>
      HoomiModule.subscriptionTracker.shortLabel(l10n),
    DashboardSectionId.utilities => l10n.utilitiesWidgetSectionHeader,
    DashboardSectionId.maintenance => l10n.dashboardMaintenanceTitle,
  };
}

class DashboardLayoutState {
  const DashboardLayoutState({required this.order, required this.hidden});

  DashboardLayoutState.initial()
    : order = DashboardSectionId.values,
      hidden = const <DashboardSectionId>{};

  final List<DashboardSectionId> order;
  final Set<DashboardSectionId> hidden;

  DashboardLayoutState copyWith({
    List<DashboardSectionId>? order,
    Set<DashboardSectionId>? hidden,
  }) => DashboardLayoutState(
    order: order ?? this.order,
    hidden: hidden ?? this.hidden,
  );
}

class DashboardLayoutController extends StateNotifier<DashboardLayoutState> {
  DashboardLayoutController(this._prefs) : super(_load(_prefs));

  final SharedPreferences _prefs;

  static DashboardLayoutState _load(SharedPreferences prefs) {
    final savedOrder = prefs.getStringList(Env.keyDashboardSectionOrder);
    final savedHidden = prefs.getStringList(Env.keyDashboardHiddenSections);

    final known = {for (final s in DashboardSectionId.values) s.name: s};

    // Unknown saved ids (a removed section) are dropped, duplicates are
    // collapsed (a repeated id would render a section twice and give the
    // reorderable list duplicate keys), and any section introduced since
    // the save (a new enum value) is appended so it's still reachable.
    final order = _normalizeOrder([
      for (final name in savedOrder ?? const <String>[])
        if (known[name] != null) known[name]!,
    ]);

    final hidden = <DashboardSectionId>{
      for (final name in savedHidden ?? const <String>[])
        if (known[name] != null) known[name]!,
    };

    return DashboardLayoutState(order: order, hidden: hidden);
  }

  Future<void> _persist() async {
    try {
      await _prefs.setStringList(Env.keyDashboardSectionOrder, [
        for (final s in state.order) s.name,
      ]);
      await _prefs.setStringList(Env.keyDashboardHiddenSections, [
        for (final s in state.hidden) s.name,
      ]);
    } catch (e) {
      printLog('[DashboardLayoutController] persist failed: $e');
    }
  }

  /// Replaces the full section order. Duplicates are dropped and any
  /// [DashboardSectionId] missing from [order] is appended at the end (in
  /// enum order) so it stays reachable.
  void setOrder(List<DashboardSectionId> order) {
    state = state.copyWith(order: _normalizeOrder(order));
    _persist();
  }

  /// First occurrence of each id, in the given order, followed by every
  /// section not mentioned (enum order).
  static List<DashboardSectionId> _normalizeOrder(
    Iterable<DashboardSectionId> order,
  ) {
    final seen = <DashboardSectionId>{};
    final result = [
      for (final s in order)
        if (seen.add(s)) s,
    ];
    for (final s in DashboardSectionId.values) {
      if (seen.add(s)) result.add(s);
    }
    return List.unmodifiable(result);
  }

  void setHidden(DashboardSectionId id, {required bool hidden}) {
    final next = {...state.hidden};
    if (hidden) {
      next.add(id);
    } else {
      next.remove(id);
    }
    state = state.copyWith(hidden: next);
    _persist();
  }

  void reset() {
    state = DashboardLayoutState.initial();
    _persist();
  }
}

final dashboardLayoutControllerProvider =
    StateNotifierProvider<DashboardLayoutController, DashboardLayoutState>((
      ref,
    ) {
      return DashboardLayoutController(ref.watch(sharedPreferencesProvider));
    });

/// Whether the "discover disabled modules" card has been dismissed.
final dashboardDiscoverDismissedProvider =
    StateNotifierProvider<_DiscoverDismissedNotifier, bool>((ref) {
      return _DiscoverDismissedNotifier(ref.watch(sharedPreferencesProvider));
    });

class _DiscoverDismissedNotifier extends StateNotifier<bool> {
  _DiscoverDismissedNotifier(this._prefs)
    : super(_prefs.getBool(Env.keyDashboardDiscoverDismissed) ?? false);

  final SharedPreferences _prefs;

  Future<void> dismiss() async {
    state = true;
    try {
      await _prefs.setBool(Env.keyDashboardDiscoverDismissed, true);
    } catch (e) {
      printLog('[DiscoverDismissedNotifier] persist failed: $e');
    }
  }
}
