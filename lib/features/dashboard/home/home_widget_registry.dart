// Which blocks Home can show as widgets, keyed by block id: the Today list,
// one per module (scanner is the Scan button, not a block) and the old
// dashboard's sections (legacy, wide only) and the extra per-module widgets.

import 'package:flutter/material.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../payments/models/subscription_models.dart';
import '../../payments/ui/widgets/subscription_guard.dart';
import '../../shell/models/shell_layout.dart' show HomeBlockSize;
import 'widget_bodies.dart';

class HomeWidgetSpec {
  const HomeWidgetSpec({
    required this.id,
    required this.module,
    required this.sizes,
    required this.allowIcon,
    required this.title,
    required this.icon,
    required this.hue,
    required this.route,
    required this.body,
    this.rows = 2,
    this.description,
  });

  final String id;

  /// Owning module; null for Today.
  final HoomiModule? module;

  /// Widget shapes the block may take.
  final Set<HomeBlockSize> sizes;

  /// Whether the block may also be a 1×1 app icon.
  final bool allowIcon;
  final String Function(AppLocalizations l10n) title;
  final IconData icon;
  final double hue;

  /// Where tapping the block goes; null = nowhere (Today acts per row).
  final String? route;

  /// Content under the frame's header, sized to the block.
  final Widget Function(BuildContext context, HomeBlockSize size) body;

  /// Grid rows the widget spans (legacy sections may need 3).
  final int rows;

  /// One line for the Add sheet (extras); null = the module's own.
  final String Function(AppLocalizations l10n)? description;

  bool get isLegacy => kHomeLegacyWidgetIds.contains(id);
}

/// The old dashboard's sections, owner-prefixed so `visibleHome` hides one
/// with its module, in the Add sheet's order.
const List<String> kHomeLegacyWidgetIds = [
  'inventory.homePulse',
  'inventory.stats',
  'inventory.recentItems',
  'reports.overview',
  'expenses.lowBalance',
  'expenses.budgetProgress',
  'expenses.recentTransactions',
  'food.foodWarnings',
  'food.recentFood',
  'utilities.meterSummary',
  'utilities.consumptionTrend',
  'utilities.costBreakdown',
  'utilities.ingestionHealth',
];

/// Extra widgets beyond one per module, in the Add sheet's order. Owner-
/// prefixed like the legacy ids (so `visibleHome` hides one with its module);
/// [kQuickActionsWidgetId] has no owner and always shows.
const String kQuickActionsWidgetId = 'quickActions';
const List<String> kHomeExtraWidgetIds = [
  'subscriptionTracker.upcoming',
  'subscriptionTracker.byCategory',
  'shopping.checklist',
  'wardrobe.outfit',
  'calendar.agenda',
  'calendar.month',
  'maintenance.due',
  'food.expiring',
  'recipes.cookNow',
  'expenses.wallets',
  'utilities.meters',
  kQuickActionsWidgetId,
];

/// Every id [homeWidgetRegistry] has a spec for (for `visibleHome`).
final Set<String> kHomeRegisteredWidgetIds = {
  kTodayBlockId,
  for (final m in HoomiModule.values)
    if (m != HoomiModule.scanner) m.id,
  ...kHomeLegacyWidgetIds,
  ...kHomeExtraWidgetIds,
};

/// Legacy section → (owner, title, rows, tap route).
typedef _Legacy = (
  HoomiModule owner,
  String Function(AppLocalizations) title,
  int rows,
  String? route,
);

final Map<String, _Legacy> _legacy = {
  'inventory.homePulse': (
    HoomiModule.inventory,
    (l) => l.dashboardHomePulse,
    2,
    Routes.items_,
  ),
  'inventory.stats': (
    HoomiModule.inventory,
    (l) => l.dashboardInventorySnapshot,
    3,
    Routes.items_,
  ),
  'inventory.recentItems': (
    HoomiModule.inventory,
    (l) => l.dashboardRecentItems,
    3,
    Routes.items_,
  ),
  // Item-value analytics live in Reports.
  'reports.overview': (
    HoomiModule.reports,
    (l) => l.homeLegacyAnalytics,
    3,
    Routes.reports_,
  ),
  'expenses.lowBalance': (
    HoomiModule.expenses,
    (l) => l.homeLegacyLowBalance,
    2,
    Routes.expensesWallets_,
  ),
  'expenses.budgetProgress': (
    HoomiModule.expenses,
    (l) => l.homeLegacyBudgetProgress,
    3,
    Routes.expensesBudgets_,
  ),
  'expenses.recentTransactions': (
    HoomiModule.expenses,
    (l) => l.homeLegacyRecentTransactions,
    3,
    Routes.expensesTransactionsList_,
  ),
  'food.foodWarnings': (
    HoomiModule.food,
    (l) => l.homeLegacyFoodWarnings,
    2,
    Routes.pantryFood_,
  ),
  'food.recentFood': (
    HoomiModule.food,
    (l) => l.homeLegacyRecentFood,
    3,
    Routes.pantryFood_,
  ),
  'utilities.meterSummary': (
    HoomiModule.utilities,
    (l) => l.homeLegacyUtilitiesMeters,
    3,
    Routes.utilitiesRoot_,
  ),
  'utilities.consumptionTrend': (
    HoomiModule.utilities,
    (l) => l.homeLegacyUtilitiesTrend,
    3,
    Routes.utilitiesRoot_,
  ),
  'utilities.costBreakdown': (
    HoomiModule.utilities,
    (l) => l.homeLegacyUtilitiesCost,
    3,
    Routes.utilitiesRoot_,
  ),
  'utilities.ingestionHealth': (
    HoomiModule.utilities,
    (l) => l.homeLegacyUtilitiesHealth,
    2,
    Routes.utilitiesRoot_,
  ),
};

/// Extra widget → (owner, title, description, icon, sizes, rows, tap route).
typedef _Extra = (
  HoomiModule? owner,
  String Function(AppLocalizations) title,
  String Function(AppLocalizations) description,
  IconData icon,
  Set<HomeBlockSize> sizes,
  int rows,
  String? route,
);

/// Hue of the Quick actions widget (no module owns it).
const double _kQuickActionsHue = 215;

const _wideOnly = {HomeBlockSize.wide};

final Map<String, _Extra> _extra = {
  'subscriptionTracker.upcoming': (
    HoomiModule.subscriptionTracker,
    (l) => l.homeExtraSubsUpcomingTitle,
    (l) => l.homeExtraSubsUpcomingDesc,
    Icons.event_repeat_rounded,
    _widgetSizes,
    2,
    Routes.subscriptionTrackerAll_,
  ),
  'subscriptionTracker.byCategory': (
    HoomiModule.subscriptionTracker,
    (l) => l.homeExtraSubsCategoryTitle,
    (l) => l.homeExtraSubsCategoryDesc,
    Icons.donut_small_rounded,
    _wideOnly,
    3,
    HoomiModule.subscriptionTracker.rootRoute,
  ),
  'shopping.checklist': (
    HoomiModule.shopping,
    (l) => l.homeExtraShoppingTitle,
    (l) => l.homeExtraShoppingDesc,
    Icons.checklist_rounded,
    _widgetSizes,
    3,
    HoomiModule.shopping.rootRoute,
  ),
  'wardrobe.outfit': (
    HoomiModule.wardrobe,
    (l) => l.wardrobeHomeTodaysOutfit,
    (l) => l.homeExtraOutfitDesc,
    Icons.checkroom_rounded,
    _widgetSizes,
    3,
    Routes.wardrobeToday_,
  ),
  'calendar.agenda': (
    HoomiModule.calendar,
    (l) => l.homeExtraAgendaTitle,
    (l) => l.homeExtraAgendaDesc,
    Icons.view_agenda_rounded,
    _widgetSizes,
    3,
    HoomiModule.calendar.rootRoute,
  ),
  'calendar.month': (
    HoomiModule.calendar,
    (l) => l.homeExtraMonthTitle,
    (l) => l.homeExtraMonthDesc,
    Icons.calendar_month_rounded,
    _widgetSizes,
    4,
    HoomiModule.calendar.rootRoute,
  ),
  'maintenance.due': (
    HoomiModule.maintenance,
    (l) => l.homeExtraDueTitle,
    (l) => l.homeExtraDueDesc,
    Icons.task_alt_rounded,
    _widgetSizes,
    3,
    HoomiModule.maintenance.rootRoute,
  ),
  'food.expiring': (
    HoomiModule.food,
    (l) => l.homeExtraUseSoonTitle,
    (l) => l.homeExtraUseSoonDesc,
    Icons.hourglass_bottom_rounded,
    _widgetSizes,
    3,
    HoomiModule.food.rootRoute,
  ),
  'recipes.cookNow': (
    HoomiModule.recipes,
    (l) => l.homeExtraCookNowTitle,
    (l) => l.homeExtraCookNowDesc,
    Icons.soup_kitchen_rounded,
    _widgetSizes,
    3,
    HoomiModule.recipes.rootRoute,
  ),
  'expenses.wallets': (
    HoomiModule.expenses,
    (l) => l.homeExtraWalletsTitle,
    (l) => l.homeExtraWalletsDesc,
    Icons.account_balance_wallet_rounded,
    _widgetSizes,
    3,
    Routes.expensesWallets_,
  ),
  'utilities.meters': (
    HoomiModule.utilities,
    (l) => l.homeExtraMetersTitle,
    (l) => l.homeExtraMetersDesc,
    Icons.speed_rounded,
    _widgetSizes,
    3,
    HoomiModule.utilities.rootRoute,
  ),
  kQuickActionsWidgetId: (
    null,
    (l) => l.homeExtraQuickTitle,
    (l) => l.homeExtraQuickDesc,
    Icons.bolt_rounded,
    _widgetSizes,
    2,
    null,
  ),
};

/// A premium [module]'s block body blurs behind a lock without the tier, as
/// the old dashboard's guarded sections did; the overlay keeps the block's
/// fixed size (the full upgrade card would not fit a 2×2 block). [premium] defaults to
/// [HoomiModule.isPremium] (false while payments are off); tests force it.
Widget homePremiumGate(
  BuildContext context,
  HoomiModule module,
  Widget child, {
  bool? premium,
}) {
  if (!(premium ?? module.isPremium)) return child;
  return SubscriptionGuard(
    requiredTier: SubscriptionTier.premium,
    featureName: module.shortLabel(AppLocalizations.of(context)!),
    useOverlay: true,
    child: child,
  );
}

const _widgetSizes = {HomeBlockSize.small, HomeBlockSize.wide};

/// Home widget specs keyed by block id.
Map<String, HomeWidgetSpec> homeWidgetRegistry(AppLocalizations l10n) => {
  kTodayBlockId: HomeWidgetSpec(
    id: kTodayBlockId,
    module: null,
    sizes: _widgetSizes,
    allowIcon: false,
    title: (l) => l.todayBlockTitle,
    icon: kTodayBlockGlyph,
    hue: kTodayBlockHue,
    route: null,
    body: (context, size) => TodayHomeBody(size: size),
  ),
  for (final m in HoomiModule.values)
    if (m != HoomiModule.scanner)
      m.id: HomeWidgetSpec(
        id: m.id,
        module: m,
        sizes: _widgetSizes,
        allowIcon: true,
        title: m.shortLabel,
        icon: m.glyph,
        hue: m.hue,
        route: m.rootRoute,
        body: (context, size) =>
            homePremiumGate(context, m, ModuleHomeBody(module: m, size: size)),
      ),
  for (final id in kHomeLegacyWidgetIds)
    id: HomeWidgetSpec(
      id: id,
      module: _legacy[id]!.$1,
      sizes: const {HomeBlockSize.wide},
      allowIcon: false,
      title: _legacy[id]!.$2,
      icon: _legacy[id]!.$1.glyph,
      hue: _legacy[id]!.$1.hue,
      route: _legacy[id]!.$4,
      rows: _legacy[id]!.$3,
      // LegacyHomeBody gates its premium sections itself.
      body: (context, size) => LegacyHomeBody(id: id, title: _legacy[id]!.$2),
    ),
  for (final id in kHomeExtraWidgetIds)
    id: HomeWidgetSpec(
      id: id,
      module: _extra[id]!.$1,
      sizes: _extra[id]!.$5,
      allowIcon: false,
      title: _extra[id]!.$2,
      description: _extra[id]!.$3,
      icon: _extra[id]!.$4,
      hue: _extra[id]!.$1?.hue ?? _kQuickActionsHue,
      route: _extra[id]!.$7,
      rows: _extra[id]!.$6,
      body: (context, size) {
        final body = ExtraHomeBody(id: id, size: size);
        final owner = _extra[id]!.$1;
        return owner == null ? body : homePremiumGate(context, owner, body);
      },
    ),
};
