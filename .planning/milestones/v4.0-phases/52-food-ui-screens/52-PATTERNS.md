# Phase 52: Food UI Screens — Pattern Map

**Mapped:** 2026-05-21
**Files analyzed:** 22 (5 screens + 12 widgets + 3 support files + 2 infrastructure)
**Analogs found:** 21 / 22 (FoodBarcodeScanScreen has partial analog only)

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/food/ui/food_dashboard_screen.dart` | screen (ConsumerWidget) | request-response | `lib/features/dashboard/ui/dashboard_screen.dart` | exact |
| `lib/features/food/ui/food_items_list_screen.dart` | screen (ConsumerStatefulWidget) | CRUD + pagination | `lib/features/items/ui/items_list_screen.dart` | exact |
| `lib/features/food/ui/food_item_create_screen.dart` | screen (ConsumerStatefulWidget) | CRUD | `lib/features/items/ui/item_form_screen.dart` | role-match |
| `lib/features/food/ui/food_item_detail_screen.dart` | screen (ConsumerWidget) | request-response | `lib/features/items/ui/item_detail_screen.dart` | exact |
| `lib/features/food/ui/food_categories_screen.dart` | screen (ConsumerWidget) | CRUD | `lib/features/settings/ui/members_screen.dart` | role-match |
| `lib/features/food/ui/food_barcode_scan_screen.dart` | screen (ConsumerStatefulWidget) | event-driven | `lib/features/scanner/ui/scanner_screen.dart` | partial |
| `lib/features/food/ui/widgets/food_stats_grid.dart` | widget (ConsumerWidget) | transform | `lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart` | exact |
| `lib/features/food/ui/widgets/food_item_card.dart` | widget (ConsumerWidget) | transform | `lib/features/items/ui/widgets/item_card.dart` | exact |
| `lib/features/food/ui/widgets/food_expiry_alert_row.dart` | widget (StatelessWidget) | transform | `lib/features/dashboard/ui/widgets/recent_items_section.dart` (_RecentItemsList row) | role-match |
| `lib/features/food/ui/widgets/food_recent_items_section.dart` | widget (ConsumerWidget) | transform | `lib/features/dashboard/ui/widgets/recent_items_section.dart` | exact |
| `lib/features/food/ui/widgets/food_warning_banner.dart` | widget (StatelessWidget) | transform | `lib/features/dashboard/ui/widgets/dashboard_inline_error.dart` | role-match |
| `lib/features/food/ui/widgets/food_filter_sheet.dart` | widget (ConsumerStatefulWidget) | CRUD | `lib/features/items/ui/widgets/items_filter_sheet.dart` | exact |
| `lib/features/food/ui/widgets/food_batch_row.dart` | widget (StatelessWidget) | transform | `lib/features/dashboard/ui/widgets/recent_items_section.dart` (_RecentItemsList row) | role-match |
| `lib/features/food/ui/widgets/food_consume_sheet.dart` | widget (ConsumerStatefulWidget) | CRUD | `lib/features/items/ui/widgets/maintenance_form_sheet.dart` | role-match |
| `lib/features/food/ui/widgets/food_category_picker_sheet.dart` | widget (ConsumerWidget) | CRUD | `lib/features/items/ui/widgets/item_parent_picker.dart` | role-match |
| `lib/features/food/ui/widgets/food_price_history_section.dart` | widget (StatelessWidget) | transform | `lib/features/dashboard/ui/widgets/recent_items_section.dart` | role-match |
| `lib/features/food/ui/widgets/food_category_row.dart` | widget (StatelessWidget) | transform | `lib/features/settings/ui/widgets/member_list_tile.dart` | role-match |
| `lib/features/food/ui/widgets/food_barcode_field.dart` | widget (StatefulWidget) | event-driven | `lib/features/items/ui/widgets/items_search_field.dart` | role-match |
| `lib/core/routing/app_router.dart` (modify) | config | request-response | self — replace `_buildPlaceholderScreen` builders | n/a |
| `lib/l10n/app_en.arb` (modify) | config | n/a | existing ARB keys pattern | n/a |
| `lib/features/food/data/food_stats_provider.dart` (new) | provider | request-response | any `FutureProvider.autoDispose` in codebase | exact |

---

## Pattern Assignments

### `lib/features/food/ui/food_dashboard_screen.dart` (screen, ConsumerWidget)

**Analog:** `lib/features/dashboard/ui/dashboard_screen.dart`

**Imports pattern** (lines 1–25):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/data/appearance_notifier.dart';
import '../data/food_controller.dart';
import '../data/food_stats_provider.dart';
import 'widgets/food_expiry_alert_row.dart';
import 'widgets/food_item_card.dart';
import 'widgets/food_recent_items_section.dart';
import 'widgets/food_stats_grid.dart';
import 'widgets/food_warning_banner.dart';
```

**ConsumerWidget + state guards pattern** (dashboard_screen.dart lines 26–73):
```dart
class FoodDashboardScreen extends ConsumerWidget {
  const FoodDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);
    final statsAsync = ref.watch(foodStatsProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (state.status == FoodStatus.loading && state.items.isEmpty) {
      return Scaffold(
        body: LoadingView(message: l10n.foodDashboardLoading, semanticsLabel: l10n.foodDashboardLoading),
      );
    }
    if (state.status == FoodStatus.failure && state.items.isEmpty) {
      return Scaffold(
        body: ErrorView(message: l10n.foodDashboardError, retryLabel: l10n.retry, onRetry: controller.retry),
      );
    }
    // ... scaffold body below
  }
}
```

**Body scroll pattern** (dashboard_screen.dart lines 74–159):
```dart
return Scaffold(
  floatingActionButton: FloatingActionButton(
    tooltip: l10n.addFoodItemTooltip,
    onPressed: () => context.push(AppRoutes.pantryFoodNew),
    child: const Icon(Icons.add),
  ),
  body: SafeArea(
    child: RefreshIndicator(
      semanticsLabel: l10n.foodDashboardRefreshing,
      onRefresh: controller.refresh,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final breakpoint = constraints.breakpoint;
          final horizontalPadding = switch (breakpoint) {
            LayoutBreakpoint.compact => HoomiSpacing.md,
            LayoutBreakpoint.medium => HoomiSpacing.lg,
            LayoutBreakpoint.expanded => HoomiSpacing.xl,
          };
          return CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverAppBar(
                pinned: true,
                backgroundColor: colors.bgRaised,
                title: Text(l10n.foodDashboardTitle,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: colors.ink)),
                actions: [IconButton(icon: const Icon(Icons.list), tooltip: l10n.viewAllFoodItems,
                    onPressed: () => context.push(AppRoutes.pantryFood))],
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(horizontalPadding, HoomiSpacing.lg, horizontalPadding, HoomiSpacing.xl),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    FoodStatsGrid(statsAsync: statsAsync),
                    SizedBox(height: density.gap),
                    SectionHeader(label: l10n.foodExpiringSoon, actionLabel: l10n.seeAll,
                        onAction: () => context.push(AppRoutes.pantryFood)),
                    // FoodExpiryAlertRow × 5 max
                    SizedBox(height: density.gap),
                    // FoodWarningBanner (conditional)
                    SizedBox(height: density.gap),
                    SectionHeader(label: l10n.foodRecentItems, actionLabel: l10n.seeAll,
                        onAction: () => context.push(AppRoutes.pantryFood)),
                    // FoodItemCard × 5 max
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    ),
  ),
);
```

---

### `lib/features/food/ui/food_items_list_screen.dart` (screen, ConsumerStatefulWidget)

**Analog:** `lib/features/items/ui/items_list_screen.dart`

**ConsumerStatefulWidget + TextEditingController lifecycle pattern** (items_list_screen.dart lines 36–57):
```dart
class FoodItemsListScreen extends ConsumerStatefulWidget {
  const FoodItemsListScreen({super.key});

  @override
  ConsumerState<FoodItemsListScreen> createState() => _FoodItemsListScreenState();
}

class _FoodItemsListScreenState extends ConsumerState<FoodItemsListScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
```

**State guard + build pattern** (items_list_screen.dart lines 60–95):
```dart
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);

    // Sync search controller text with state (avoid cursor jump):
    if (_searchController.text != state.query.search) {
      _searchController.value = TextEditingValue(
        text: state.query.search,
        selection: TextSelection.collapsed(offset: state.query.search.length),
      );
    }

    if (state.status == FoodStatus.loading && state.items.isEmpty) {
      return Scaffold(body: LoadingView(message: l10n.foodItemsLoading, semanticsLabel: l10n.foodItemsLoading));
    }
    if (state.status == FoodStatus.failure && state.items.isEmpty) {
      return Scaffold(body: ErrorView(message: l10n.foodItemsError, retryLabel: l10n.retry, onRetry: controller.retry));
    }
```

**Bottom sheet invocation pattern** (items_list_screen.dart lines 342–380):
```dart
  Future<void> _showFilterSheet(BuildContext context) async {
    final state = ref.read(foodControllerProvider);
    final controller = ref.read(foodControllerProvider.notifier);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
      ),
      builder: (context) => FoodFilterSheet(
        initialQuery: state.query,
        onApply: ({required String? categoryId, bool? expired, bool? expiringSoon, bool? lowStock}) async {
          await controller.applyFilters(categoryId: categoryId, expired: expired,
              expiringSoon: expiringSoon, lowStock: lowStock);
        },
      ),
    );
  }
```

**Pagination footer integration** (items_list_screen.dart lines 267–273):
```dart
ItemsPaginationFooter(   // → clone as FoodPaginationFooter or use directly
  hasMore: state.hasMore,
  isLoadingMore: state.isLoadingMore,
  appendError: state.appendError,
  onLoadMore: controller.loadMore,
  onRetryLoadMore: controller.retryLoadMore,
),
```

---

### `lib/features/food/ui/food_item_create_screen.dart` (screen, ConsumerStatefulWidget)

**Analog:** `lib/features/items/ui/item_form_screen.dart`

**Submit with post-success navigation pattern** (item_form_screen.dart lines 118–174):
```dart
Future<void> _doSubmit() async {
  if (!_formKey.currentState!.validate()) return;
  // Always construct firstBatch even when batch section is skipped (GAP-03):
  final firstBatch = _batchEnabled
      ? FoodItemBatchCreate(
          quantity: double.tryParse(_quantityCtrl.text) ?? 0,
          batchNumber: _batchNumberCtrl.text,
          lotNumber: _lotNumberCtrl.text,
          manufacturer: _manufacturerCtrl.text,
          notes: _batchNotesCtrl.text,
        )
      : const FoodItemBatchCreate(quantity: 0, batchNumber: '', lotNumber: '', manufacturer: '', notes: '');

  await ref.read(foodControllerProvider.notifier).createItem(
    FoodItemCreate(name: _nameCtrl.text, /* ... */ firstBatch: firstBatch),
  );
  if (!context.mounted) return;
  final postState = ref.read(foodControllerProvider);
  if (postState.createStatus == FoodMutationStatus.failure) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.foodCreateError)));
    return;
  }
  // Invalidate list so new item appears:
  ref.read(foodControllerProvider.notifier).refresh();
  if (context.mounted) {
    context.pop();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.foodCreateSuccess)));
  }
}
```

**ref.listen for snackbar on success/failure** (item_form_screen.dart lines 63–116):
```dart
// Pattern: use ref.listen with a select() on a specific status field, not full state
ref.listen(
  foodControllerProvider.select((s) => s.createStatus),
  (prev, next) {
    if (next == FoodMutationStatus.success) {
      // handled in _doSubmit()
    }
  },
);
```

**Persistent bottom button + submit loading state** (item_form_screen.dart lines 176+):
```dart
bottomNavigationBar: Padding(
  padding: EdgeInsets.all(HoomiSpacing.md),
  child: SizedBox(
    height: 64,
    child: FilledButton(
      onPressed: isSubmitting ? null : _doSubmit,
      child: isSubmitting
          ? const CircularProgressIndicator()
          : Text(l10n.foodCreateCta),
    ),
  ),
),
```

---

### `lib/features/food/ui/food_item_detail_screen.dart` (screen, ConsumerWidget)

**Analog:** `lib/features/items/ui/item_detail_screen.dart`

**Imports + ConsumerWidget + family provider pattern** (item_detail_screen.dart lines 1–32):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/food_detail_controller.dart';
import 'widgets/food_batch_row.dart';
import 'widgets/food_consume_sheet.dart';
import 'widgets/food_price_history_section.dart';
import 'widgets/food_warning_banner.dart';

class FoodItemDetailScreen extends ConsumerWidget {
  const FoodItemDetailScreen({super.key, required this.itemId});
  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodDetailControllerProvider(itemId));
    final controller = ref.read(foodDetailControllerProvider(itemId).notifier);
```

**State guard cascade — loading → notFound → failure → content** (item_detail_screen.dart lines 35–73):
```dart
    if (state.status == FoodDetailStatus.loading && state.item == null) {
      return Scaffold(body: LoadingView(message: l10n.foodDetailLoading, semanticsLabel: l10n.foodDetailLoading));
    }
    if (state.status == FoodDetailStatus.notFound) {
      return Scaffold(body: Center(child: EmptyStateView(
        icon: Icons.search_off_outlined,
        title: l10n.foodDetailNotFound,
        subtitle: l10n.foodDetailNotFoundBody,
        action: FilledButton(onPressed: () => Navigator.of(context).maybePop(), child: Text(l10n.foodDetailGoBack)),
      )));
    }
    if (state.status == FoodDetailStatus.failure && state.item == null) {
      return Scaffold(body: ErrorView(message: l10n.foodDetailError, retryLabel: l10n.retry, onRetry: controller.retry));
    }
    final item = state.item!;
```

**Delete flow with ConfirmDeleteSheet** (confirm_delete_sheet.dart lines 25–145 + item_detail_screen.dart actions):
```dart
void _showDeleteSheet(BuildContext context, WidgetRef ref) {
  showModalBottomSheet<void>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
    ),
    builder: (_) => ConfirmDeleteSheet(
      icon: Icons.delete_outline,
      title: l10n.foodDeleteItemTitle,
      description: l10n.foodDeleteItemDescription,
      destructiveLabel: l10n.delete,
      keepLabel: l10n.keep,
      onConfirm: () async {
        await ref.read(foodDetailControllerProvider(itemId).notifier).deleteItem();
        if (context.mounted) {
          context.pop();
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.foodDeleteSuccess)));
        }
      },
    ),
  );
}
```

---

### `lib/features/food/ui/food_categories_screen.dart` (screen, ConsumerWidget)

**Analog:** `lib/features/settings/ui/members_screen.dart`

**ConsumerWidget list-CRUD screen pattern** (members_screen.dart lines 33–90):
```dart
class FoodCategoriesScreen extends ConsumerWidget {
  const FoodCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(foodCategoriesControllerProvider);
    final controller = ref.read(foodCategoriesControllerProvider.notifier);

    if (state.status == FoodCategoriesStatus.loading && state.categories.isEmpty) {
      return Scaffold(body: LoadingView(message: l10n.foodCategoriesLoading));
    }
    if (state.status == FoodCategoriesStatus.failure && state.categories.isEmpty) {
      return Scaffold(body: ErrorView(message: l10n.foodCategoriesError, retryLabel: l10n.retry, onRetry: controller.load));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.foodCategoriesTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: l10n.addCategory,
            onPressed: () => _showCreateSheet(context, ref),
          ),
        ],
      ),
      body: state.status == FoodCategoriesStatus.empty
          ? EmptyStateView(
              icon: Icons.category_outlined,
              title: l10n.foodCategoriesEmpty,
              subtitle: l10n.foodCategoriesEmptyBody,
              action: FilledButton(onPressed: () => _showCreateSheet(context, ref), child: Text(l10n.addCategory)),
            )
          : ListView.separated(
              itemCount: state.categories.length,
              separatorBuilder: (_, __) => Divider(height: 1, color: colors.hairlineSoft),
              itemBuilder: (_, i) => FoodCategoryRow(
                category: state.categories[i],
                onEdit: () => _showEditSheet(context, ref, state.categories[i]),
                onDelete: () => _showDeleteSheet(context, ref, state.categories[i]),
              ),
            ),
    );
  }
}
```

---

### `lib/features/food/ui/food_barcode_scan_screen.dart` (screen, ConsumerStatefulWidget)

**Analog:** `lib/features/scanner/ui/scanner_screen.dart` (partial — lifecycle/MobileScannerController pattern reused; navigation pops with string instead of pushing to item detail)

**MobileScannerController lifecycle pattern** (scanner_screen.dart lines 27–73):
```dart
class FoodBarcodeScanScreen extends ConsumerStatefulWidget {
  const FoodBarcodeScanScreen({super.key});

  @override
  ConsumerState<FoodBarcodeScanScreen> createState() => _FoodBarcodeScanScreenState();
}

class _FoodBarcodeScanScreenState extends ConsumerState<FoodBarcodeScanScreen>
    with WidgetsBindingObserver {
  late final MobileScannerController _mobileController;
  StreamSubscription<BarcodeCapture>? _subscription;
  bool _processing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _mobileController = MobileScannerController(autoStart: false);
    _subscription = _mobileController.barcodes.listen(_handleBarcode);
    unawaited(_mobileController.start());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Copy verbatim from scanner_screen.dart lines 48–65
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_subscription?.cancel());
    unawaited(_mobileController.dispose());
    super.dispose();
  }

  void _handleBarcode(BarcodeCapture capture) {
    if (_processing) return;
    final rawValue = capture.barcodes.firstOrNull?.rawValue;
    if (rawValue == null || rawValue.isEmpty) return;
    setState(() => _processing = true);
    // KEY DIFFERENCE from ScannerScreen: pop with the raw barcode string
    if (context.mounted) context.pop<String>(rawValue);
  }
}
```

**Invocation from FoodBarcodeField:**
```dart
// In FoodBarcodeField's scan button onPressed:
final result = await context.push<String>(AppRoutes.foodBarcodeScan);
if (result != null) widget.onScanned(result);
```

---

## Widget Pattern Assignments

### `lib/features/food/ui/widgets/food_stats_grid.dart` (ConsumerWidget)

**Analog:** `lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart`

**2×2 grid with density.gap + loading skeleton pattern** (dashboard_stats_grid.dart lines 12–103):
```dart
class FoodStatsGrid extends ConsumerWidget {
  const FoodStatsGrid({super.key, required this.statsAsync});
  final AsyncValue<FoodStats> statsAsync;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final density = ref.watch(appearanceNotifierProvider).density;
    final stats = statsAsync.valueOrNull;
    final isLoading = statsAsync.isLoading;

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: StatCard(
              icon: Icons.inventory_2_outlined,
              label: l10n.foodStatsTotalItems,
              value: isLoading ? null : NumberFormat.decimalPattern().format(stats?.totalItems ?? 0),
            )),
            SizedBox(width: density.gap),
            Expanded(child: StatCard(
              icon: Icons.schedule_outlined,
              label: l10n.foodStatsExpiringSoon,
              value: isLoading ? null : '${stats?.expiringSoon ?? 0}',
            )),
          ],
        ),
        SizedBox(height: density.gap),
        Row(
          children: [
            Expanded(child: StatCard(
              icon: Icons.attach_money_outlined,
              label: l10n.foodStatsStockValue,
              value: isLoading ? null : NumberFormat.compactCurrency(name: 'USD').format(stats?.totalValue ?? 0),
            )),
            SizedBox(width: density.gap),
            Expanded(child: StatCard(
              icon: Icons.favorite_outline,
              label: l10n.foodStatsHealthScore,
              value: isLoading ? null : '${stats?.healthScore ?? 0}%',
            )),
          ],
        ),
      ],
    );
  }
}
```

**StatCard is already built** — import from `lib/features/dashboard/ui/widgets/stat_card.dart`. StatCard accepts `value: null` to show loading skeleton automatically (stat_card.dart lines 58–75).

---

### `lib/features/food/ui/widgets/food_item_card.dart` (ConsumerWidget)

**Analog:** `lib/features/items/ui/widgets/item_card.dart`

**HoomiCard > Row layout pattern** (item_card.dart lines 59–80):
```dart
class FoodItemCard extends ConsumerWidget {
  const FoodItemCard({super.key, required this.item, required this.onTap});
  final FoodItemOut item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Semantics(
      label: '${item.name}, ${item.totalQuantity} ${item.unit.name}',
      child: HoomiCard(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 48dp icon placeholder with surfaceAlt bg + radiusMd
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                color: colors.surfaceAlt,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: Center(child: Text(
                item.name.isNotEmpty ? item.name[0].toUpperCase() : '?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: colors.inkSoft),
              )),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name, style: Theme.of(context).textTheme.titleLarge,
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: HoomiSpacing.xs),
                  Row(children: [
                    _CategoryBadge(item.category?.name),
                    const Spacer(),
                    Text('${item.totalQuantity} ${item.unit.name}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.inkSoft)),
                  ]),
                  _ExpiryChip(item.expiryDate, colors),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

**Expiry chip color logic** (from RESEARCH.md code examples):
```dart
Widget _ExpiryChip(DateTime? expiryDate, HoomiColors colors) {
  if (expiryDate == null) return const SizedBox.shrink();
  final daysUntilExpiry = expiryDate.difference(DateTime.now()).inDays;
  final (label, bg) = daysUntilExpiry < 0
      ? ('Expired', colors.danger)
      : daysUntilExpiry <= 7
          ? ('Expires in $daysUntilExpiry days', colors.warning)
          : ('Expires ${DateFormat('MMM d').format(expiryDate)}', colors.success);
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm, vertical: HoomiSpacing.xs),
    decoration: BoxDecoration(
      color: bg.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
    ),
    child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600,
        color: bg)),
  );
}
```

---

### `lib/features/food/ui/widgets/food_recent_items_section.dart` (ConsumerWidget)

**Analog:** `lib/features/dashboard/ui/widgets/recent_items_section.dart`

**HoomiCard + SectionHeader + items column pattern** (recent_items_section.dart lines 13–70):
```dart
class FoodRecentItemsSection extends StatelessWidget {
  const FoodRecentItemsSection({super.key, required this.items, required this.onSeeAll, required this.onOpenItem});
  final List<FoodItemOut> items;
  final VoidCallback onSeeAll;
  final ValueChanged<String> onOpenItem;

  @override
  Widget build(BuildContext context) {
    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(label: l10n.foodRecentItems, actionLabel: l10n.seeAll, onAction: onSeeAll),
          if (items.isEmpty)
            EmptyStateView(icon: Icons.set_meal_outlined, title: l10n.foodDashboardEmpty)
          else
            Column(children: [
              for (var i = 0; i < items.take(5).length; i++) ...[
                if (i > 0) const Divider(height: HoomiSpacing.lg),
                FoodItemCard(item: items[i], onTap: () => onOpenItem(items[i].id)),
              ],
            ]),
        ],
      ),
    );
  }
}
```

---

### `lib/features/food/ui/widgets/food_warning_banner.dart` (StatelessWidget)

**Analog:** inline error banner style — see UI-SPEC widget contract + `lib/core/widgets/confirm_delete_sheet.dart` (danger color pattern)

**Left-border danger banner pattern** (from UI-SPEC lines 393–406):
```dart
class FoodWarningBanner extends StatelessWidget {
  const FoodWarningBanner({super.key, required this.warnings});
  final List<FoodWarningOut> warnings;

  @override
  Widget build(BuildContext context) {
    if (warnings.isEmpty) return const SizedBox.shrink();
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final first = warnings.first;

    return Container(
      decoration: BoxDecoration(
        color: colors.danger.withValues(alpha: 0.08),
        border: Border(left: BorderSide(color: colors.danger, width: 3)),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_outlined, color: colors.danger),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Safety Warning',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: colors.danger)),
              Text(first.title, style: Theme.of(context).textTheme.bodySmall),
              if (warnings.length > 1)
                GestureDetector(
                  onTap: () { /* show all warnings */ },
                  child: Text('View all (${warnings.length})',
                      style: TextStyle(fontSize: 13, color: colors.accent)),
                ),
            ],
          )),
        ],
      ),
    );
  }
}
```

---

### `lib/features/food/ui/widgets/food_filter_sheet.dart` (ConsumerStatefulWidget)

**Analog:** `lib/features/items/ui/widgets/items_filter_sheet.dart`

**ConsumerStatefulWidget sheet + initState field copy + onApply callback pattern** (items_filter_sheet.dart lines 14–237):
```dart
class FoodFilterSheet extends ConsumerStatefulWidget {
  const FoodFilterSheet({super.key, required this.initialQuery, required this.onApply});
  final FoodItemQuery initialQuery;
  final Future<void> Function({
    required String? categoryId,
    bool? expired,
    bool? expiringSoon,
    bool? lowStock,
  }) onApply;

  @override
  ConsumerState<FoodFilterSheet> createState() => _FoodFilterSheetState();
}

class _FoodFilterSheetState extends ConsumerState<FoodFilterSheet> {
  String? _categoryId;
  bool? _expired;
  bool? _expiringSoon;
  bool? _lowStock;

  @override
  void initState() {
    super.initState();
    _categoryId = widget.initialQuery.categoryId;
    _expired = widget.initialQuery.expired;
    _expiringSoon = widget.initialQuery.expiringSoon;
    _lowStock = widget.initialQuery.lowStock;
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.viewInsetsOf(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(HoomiSpacing.md, HoomiSpacing.lg, HoomiSpacing.md, viewInsets.bottom + HoomiSpacing.lg),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.foodFilterTitle, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),
            // drag handle (32×4dp, surfaceAlt)
            // Category chips using ref.watch(foodCategoriesControllerProvider).categories
            // Status FilterChips: expiringSoon / expired / lowStock
            const SizedBox(height: HoomiSpacing.lg),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: _reset, child: Text(l10n.foodFilterReset))),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(child: FilledButton(onPressed: _apply, child: Text(l10n.foodFilterApply))),
            ]),
          ],
        ),
      ),
    );
  }

  Future<void> _apply() async {
    await widget.onApply(categoryId: _categoryId, expired: _expired, expiringSoon: _expiringSoon, lowStock: _lowStock);
    if (context.mounted) Navigator.of(context).pop();
  }

  void _reset() => setState(() {
    _categoryId = null; _expired = null; _expiringSoon = null; _lowStock = null;
  });
}
```

---

### `lib/features/food/ui/widgets/food_batch_row.dart` (StatelessWidget)

**Analog:** `lib/features/dashboard/ui/widgets/recent_items_section.dart` (_RecentItemsList item row) + UI-SPEC widget contract

**HoomiCard data row + action button pattern** (from UI-SPEC lines 369–375 + hoomi_card.dart):
```dart
class FoodBatchRow extends StatelessWidget {
  const FoodBatchRow({super.key, required this.batch, required this.onConsume});
  final FoodItemBatchOut batch;
  final VoidCallback onConsume;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isConsumed = batch.consumedAt != null;

    return Opacity(
      opacity: isConsumed ? 0.6 : 1.0,
      child: HoomiCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Text(batch.batchNumber, style: Theme.of(context).textTheme.titleMedium),
              const Spacer(),
              Text('${batch.quantity} ${/* unit from parent */ ""}',
                  style: Theme.of(context).textTheme.bodyMedium),
            ]),
            const SizedBox(height: HoomiSpacing.xs),
            Row(children: [
              if (batch.expiryDate != null) _ExpiryChip(batch.expiryDate!, colors),
              const Spacer(),
              if (batch.price != null)
                Text(NumberFormat.simpleCurrency().format(batch.price),
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: colors.ink)),
            ]),
            if (!isConsumed) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Row(children: [
                const Spacer(),
                TextButton(
                  onPressed: onConsume,
                  child: Text('Consume', style: TextStyle(color: colors.accent)),
                ),
              ]),
            ] else
              Text('Consumed', style: TextStyle(fontSize: 13, color: colors.inkMuted)),
          ],
        ),
      ),
    );
  }
}
```

---

### `lib/features/food/ui/widgets/food_consume_sheet.dart` (ConsumerStatefulWidget)

**Analog:** `lib/features/items/ui/widgets/maintenance_form_sheet.dart` (ConsumerStatefulWidget sheet with mutation + status listen)

**Mutation sheet with validation + status check pattern:**
```dart
class FoodConsumeSheet extends ConsumerStatefulWidget {
  const FoodConsumeSheet({super.key, required this.itemId, required this.batchId, required this.availableQty});
  final String itemId;
  final String batchId;
  final double availableQty;

  @override
  ConsumerState<FoodConsumeSheet> createState() => _FoodConsumeSheetState();
}

class _FoodConsumeSheetState extends ConsumerState<FoodConsumeSheet> {
  late final TextEditingController _qtyCtrl;
  String? _error;

  @override
  void initState() {
    super.initState();
    _qtyCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    super.dispose();
  }

  bool _validate() {
    final qty = double.tryParse(_qtyCtrl.text);
    if (qty == null || qty <= 0 || qty > widget.availableQty) {
      setState(() => _error = l10n.foodConsumeValidationError(widget.availableQty));
      return false;
    }
    setState(() => _error = null);
    return true;
  }

  Future<void> _submit() async {
    if (!_validate()) return;
    final controller = ref.read(foodDetailControllerProvider(widget.itemId).notifier);
    await controller.consumeItem(ConsumeRequest(quantity: double.parse(_qtyCtrl.text)));
    final state = ref.read(foodDetailControllerProvider(widget.itemId));
    if (!context.mounted) return;
    if (state.consumeStatus == FoodMutationStatus.success) {
      // PITFALL-02: clear feedback before closing
      controller.clearConsumeFeedback();
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.foodConsumeSuccess)));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.foodConsumeError)));
    }
  }
}
```

---

### `lib/features/food/ui/widgets/food_barcode_field.dart` (StatefulWidget)

**Analog:** `lib/features/items/ui/widgets/items_search_field.dart`

**TextField + suffix icon → action pattern** (items_search_field.dart lines 1–133):
```dart
class FoodBarcodeField extends StatefulWidget {
  const FoodBarcodeField({super.key, required this.controller, required this.onScanned});
  final TextEditingController controller;
  final ValueChanged<String> onScanned;

  @override
  State<FoodBarcodeField> createState() => _FoodBarcodeFieldState();
}

class _FoodBarcodeFieldState extends State<FoodBarcodeField> {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return TextField(
      controller: widget.controller,
      decoration: InputDecoration(
        hintText: l10n.foodBarcodeHint,
        hintStyle: TextStyle(color: colors.inkMuted),
        prefixIcon: const Icon(Icons.qr_code_outlined),
        filled: true,
        fillColor: colors.surfaceAlt,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          borderSide: BorderSide(color: colors.hairlineSoft, width: 1),
        ),
        // Copy enabled/focused border styles from items_search_field.dart lines 61–74
        suffixIcon: IconButton(
          icon: const Icon(Icons.camera_alt_outlined),
          tooltip: l10n.scanBarcode,
          onPressed: () async {
            final result = await context.push<String>(AppRoutes.foodBarcodeScan);
            if (result != null) widget.onScanned(result);
          },
        ),
      ),
    );
  }
}
```

---

### `lib/features/food/ui/widgets/food_category_row.dart` (StatelessWidget)

**Analog:** `lib/features/settings/ui/widgets/member_list_tile.dart`

**ListTile + PopupMenuButton trailing actions pattern:**
```dart
class FoodCategoryRow extends StatelessWidget {
  const FoodCategoryRow({super.key, required this.category, required this.onEdit, required this.onDelete});
  final FoodCategoryOut category;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ListTile(
      title: Text(category.name, style: Theme.of(context).textTheme.titleMedium),
      subtitle: category.description?.isNotEmpty == true ? Text(category.description!) : null,
      trailing: PopupMenuButton<_CategoryAction>(
        onSelected: (action) {
          switch (action) {
            case _CategoryAction.edit: onEdit();
            case _CategoryAction.delete: onDelete();
          }
        },
        itemBuilder: (_) => [
          PopupMenuItem(value: _CategoryAction.edit, child: Text(l10n.foodCategoryEdit)),
          PopupMenuItem(value: _CategoryAction.delete, child: Text(l10n.foodCategoryDelete)),
        ],
      ),
    );
  }
}

enum _CategoryAction { edit, delete }
```

---

### `lib/features/food/ui/widgets/food_price_history_section.dart` (StatelessWidget)

**Analog:** `lib/features/dashboard/ui/widgets/recent_items_section.dart` (inline section with SectionHeader + column of rows)

**Pattern:** Wrap in `HoomiCard` with `SectionHeader("Price History")` + `Column` of 5 rows max. Each row: `Row(date | Spacer | price)` using `bodySmall` + `labelStrong` styles. If empty: `Text("No price history", style: mutedText)`.

---

### `lib/features/food/ui/widgets/food_category_picker_sheet.dart` (ConsumerWidget)

**Analog:** `lib/features/items/ui/widgets/item_parent_picker.dart`

**Pattern:** ConsumerWidget bottom sheet that watches `foodCategoriesControllerProvider`. Shows `ListView` of category chips/tiles. Selected category indicated by checkmark. "Add new" option at bottom opens `FoodCategoryCreateSheet`. Calls `onSelected(categoryId)` callback. Invoked via `showModalBottomSheet(isScrollControlled: true, ...)`.

---

## Shared Patterns

### HoomiColors Access (ALL widget/screen files)
**Source:** `lib/core/theme/hoomi_colors.dart`
**Apply to:** Every `build()` method that uses color
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

### Density Tokens (ALL files with layout spacing)
**Source:** `lib/features/settings/data/appearance_notifier.dart`
**Apply to:** All ConsumerWidget/ConsumerStatefulWidget files
```dart
final density = ref.watch(appearanceNotifierProvider).density;
// Use density.gap between sections/cards
// Use density.cardPad inside HoomiCard (automatic via HoomiCard widget)
// Use HoomiSpacing.md/lg for fixed structural padding
```

### L10n Access (ALL files)
**Source:** `lib/l10n/app_localizations.dart`
**Apply to:** Every `build()` method
```dart
final l10n = AppLocalizations.of(context)!;
```

### ref.read vs ref.watch Rule (ALL ConsumerWidget files)
**Source:** `lib/features/items/ui/items_list_screen.dart` (consistent throughout codebase)
```dart
// In build():
final state = ref.watch(foodControllerProvider);       // watch for rebuilds
final controller = ref.read(foodControllerProvider.notifier);  // read for callbacks
// In callbacks/event handlers: ALWAYS ref.read, NEVER ref.watch
```

### SnackBar Error/Success Pattern (all mutation screens)
**Source:** `lib/features/items/ui/item_form_screen.dart` lines 109–116
```dart
ScaffoldMessenger.of(context)
  ..clearSnackBars()
  ..showSnackBar(SnackBar(content: Text(l10n.foodXxxError)));
```

### showModalBottomSheet Shape (all bottom sheets)
**Source:** `lib/features/items/ui/items_list_screen.dart` lines 347–352
```dart
showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
  ),
  builder: (context) => /* Sheet widget with callbacks as constructor params, NOT capturing ref */,
);
```

### ConfirmDeleteSheet (all delete actions)
**Source:** `lib/core/widgets/confirm_delete_sheet.dart` lines 25–145
Pass `onConfirm` as a named callback. The sheet calls `Navigator.of(context).pop()` internally before invoking `onConfirm`. Post-confirm navigation (`context.pop()`) must guard with `context.mounted`.

### Empty/Loading/Error State Widgets
**Source:**
- `lib/core/widgets/loading_view.dart` — `LoadingView(message: l10n.xxx, semanticsLabel: l10n.xxx)`
- `lib/core/widgets/error_view.dart` — `ErrorView(message: l10n.xxx, retryLabel: l10n.retry, onRetry: callback)`
- `lib/core/widgets/empty_state_view.dart` — `EmptyStateView(icon: Icons.xxx, title: l10n.xxx, subtitle: l10n.xxx, action: FilledButton(...))`

**Apply to:** All 5 screens — wrap in bare `Scaffold(body: ...)` before the main content scaffold.

---

## Infrastructure File Patterns

### `lib/core/routing/app_router.dart` (modify)

**Change:** Replace `_buildPlaceholderScreen` builders with real screen constructors.
**Location:** Lines 264–283 (verified via codebase read).
**Pattern** (from RESEARCH.md lines 228–246):
```dart
// Replace 5 builders:
GoRoute(
  path: AppRoutes.pantry,
  builder: (context, state) => const FoodDashboardScreen(),
  routes: [
    GoRoute(
      path: 'food',
      builder: (c, s) => const FoodItemsListScreen(),
      routes: [
        GoRoute(path: 'new', builder: (c, s) => const FoodItemCreateScreen()),
        GoRoute(path: 'categories', builder: (c, s) => const FoodCategoriesScreen()),
        GoRoute(
          path: ':id',
          builder: (c, s) => FoodItemDetailScreen(id: s.pathParameters['id']!),
          // PITFALL-01: the `!` is safe here — route only matches when :id is present
        ),
      ],
    ),
  ],
),
// Also add: GoRoute for food barcode scan screen
GoRoute(
  path: AppRoutes.foodBarcodeScan,   // add AppRoutes constant
  builder: (c, s) => const FoodBarcodeScanScreen(),
),
```
Add new imports for all 6 food screens at the top of app_router.dart.

### `lib/features/food/data/food_stats_provider.dart` (new)

**Pattern:** FutureProvider.autoDispose wrapping single repository call (common in codebase)
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/food_models.dart';
import 'food_repository.dart';

final foodStatsProvider = FutureProvider.autoDispose<FoodStats>((ref) {
  return ref.read(foodRepositoryProvider).fetchStats();
});
```

### `lib/l10n/app_en.arb` (modify)

**Pattern:** Follow existing ARB key naming — `"foodXxx"` prefix, camelCase, interpolation via `{param}` syntax. Add all keys from the copywriting contract in UI-SPEC lines 432–490. Regenerate with `flutter gen-l10n` after edits.

---

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| `food_barcode_scan_screen.dart` | screen | event-driven | ScannerScreen exists but navigates differently (pushes to item detail rather than popping with barcode string). The lifecycle/scanner widget pattern is reusable; only the `_handleBarcode` callback behavior differs. |

---

## Critical Patterns to NOT Violate

| Anti-Pattern | Rule | Source |
|--------------|------|--------|
| Raw hex colors | Use `colors.xxx` tokens only | hoomi_colors.dart |
| Literal spacing doubles | Use `HoomiSpacing.*` or `density.gap/cardPad/rowPad` | hoomi_spacing.dart |
| `ref.read` in `build()` (for watching state) | Only `ref.watch` in build | items_list_screen.dart |
| `TextEditingController` in `build()` | Always in `initState`, dispose in `dispose()` | items_list_screen.dart lines 48–56 |
| `ref` captured in `showModalBottomSheet` builder | Pass data + callbacks as constructor params | RESEARCH.md Pitfall 3 |
| `firstBatch: null` in FoodItemCreate | Always construct with safe defaults | RESEARCH.md GAP-03 |
| Calling repository directly from widget | Widgets call controllers; controllers call repository | RESEARCH.md anti-patterns |
| Optimistic updates on mutations | Wait for re-fetch (`_loadDetail(refreshing: true)`) | RESEARCH.md D-02 |

---

## Metadata

**Analog search scope:** `lib/features/dashboard/ui/`, `lib/features/items/ui/`, `lib/features/scanner/ui/`, `lib/features/settings/ui/`, `lib/core/widgets/`, `lib/core/routing/`
**Files scanned:** 21 source files read directly
**Pattern extraction date:** 2026-05-21
