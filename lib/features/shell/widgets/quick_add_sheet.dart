import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../auth/auth_controller.dart';
import '../../auth/models/auth_models.dart';
import '../../utilities/ui/widgets/utilities_meter_picker_sheet.dart';
import '../../utilities/ui/widgets/utilities_reading_form_sheet.dart';

/// One quick add choice (`QuickAddSheet` opts, `hoomi-home.jsx:282-291`).
class QuickAddEntry {
  const QuickAddEntry({
    required this.module,
    required this.title,
    required this.subtitle,
    required this.open,
  });

  final HoomiModule module;
  final String title;
  final String subtitle;

  /// Opens the create flow. Gets a context that outlives the sheet (the
  /// navigator's), because the sheet is already closed when this runs.
  final void Function(BuildContext) open;
}

/// The quick add choices the signed-in user can use right now, in design
/// order (`hoomi-home.jsx:282-291`) then the remaining old quick-create
/// actions. Watches auth and usable modules, so call it from `build`.
List<QuickAddEntry> quickAddEntries(WidgetRef ref, AppLocalizations l10n) =>
    _entries(
      ref.watch(authControllerProvider).user,
      ref.watch(usableModulesProvider),
      l10n,
    );

/// Items, locations and tags have create permissions; the other modules
/// have none yet (the backend checks their create endpoints), so they are
/// gated on [usable] only.
List<QuickAddEntry> _entries(
  AuthUser? user,
  Set<String> usable,
  AppLocalizations l10n,
) {
  if (user == null) return const [];
  bool on(HoomiModule m) => usable.contains(m.id);
  QuickAddEntry push(HoomiModule m, String title, String sub, String path) =>
      QuickAddEntry(
        module: m,
        title: title,
        subtitle: sub,
        open: (c) => c.push(path),
      );
  return [
    if (user.can('items:create'))
      push(
        HoomiModule.inventory,
        l10n.quickAddItemTitle,
        l10n.quickAddItemSub,
        Routes.itemsNew_,
      ),
    if (on(HoomiModule.food))
      push(
        HoomiModule.food,
        l10n.quickAddFoodTitle,
        l10n.quickAddFoodSub,
        Routes.pantryFoodNew_,
      ),
    if (on(HoomiModule.shopping))
      push(
        HoomiModule.shopping,
        l10n.quickAddShoppingTitle,
        l10n.quickAddShoppingSub,
        Routes.shoppingNew_,
      ),
    // ponytail: Wave 9 swaps this for the expense quick sheet.
    if (on(HoomiModule.expenses))
      push(
        HoomiModule.expenses,
        l10n.quickAddExpenseTitle,
        l10n.quickAddExpenseSub,
        Routes.expensesTransactionCreate_,
      ),
    if (user.can('locations:create'))
      QuickAddEntry(
        module: HoomiModule.locations,
        title: l10n.quickAddLocationTitle,
        subtitle: l10n.quickAddLocationSub,
        open: (c) => c.go('${Routes.locations_}?create=1'),
      ),
    if (on(HoomiModule.maintenance))
      QuickAddEntry(
        module: HoomiModule.maintenance,
        title: l10n.quickAddReminderTitle,
        subtitle: l10n.quickAddReminderSub,
        open: (c) => c.go('${Routes.maintenance_}?create=1'),
      ),
    if (on(HoomiModule.utilities))
      QuickAddEntry(
        module: HoomiModule.utilities,
        title: l10n.quickAddMeterTitle,
        subtitle: l10n.quickAddMeterSub,
        open: _addMeterReading,
      ),
    if (on(HoomiModule.subscriptionTracker))
      push(
        HoomiModule.subscriptionTracker,
        l10n.quickAddSubscriptionTitle,
        l10n.quickAddSubscriptionSub,
        Routes.subscriptionTrackerCreate_,
      ),
    if (user.can('tags:create'))
      push(
        HoomiModule.tags,
        l10n.quickAddTagTitle,
        l10n.quickAddTagSub,
        '${Routes.tags_}?create=1',
      ),
    if (on(HoomiModule.supplies))
      push(
        HoomiModule.supplies,
        l10n.quickAddSupplyTitle,
        l10n.quickAddSupplySub,
        Routes.pantrySuppliesNew_,
      ),
    if (on(HoomiModule.recipes))
      push(
        HoomiModule.recipes,
        l10n.quickAddRecipeTitle,
        l10n.quickAddRecipeSub,
        Routes.recipesNew_,
      ),
    if (on(HoomiModule.wardrobe))
      push(
        HoomiModule.wardrobe,
        l10n.quickAddClothingTitle,
        l10n.quickAddClothingSub,
        Routes.wardrobeItemNew_,
      ),
    if (on(HoomiModule.printing))
      push(
        HoomiModule.printing,
        l10n.quickAddSpoolTitle,
        l10n.quickAddSpoolSub,
        Routes.printingCreate_,
      ),
  ];
}

/// Meter picker, then the reading form. [context] must outlive the quick
/// add sheet: the picker resolves after the sheet is gone, and a sheet
/// context then reported unmounted, so the reading form never opened.
Future<void> _addMeterReading(BuildContext context) async {
  final meterId = await showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const UtilitiesMeterPickerSheet(),
  );
  if (meterId == null || !context.mounted) return;
  await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
      child: UtilitiesReadingFormSheet(meterId: meterId),
    ),
  );
}

/// Opens "What do you want to add?" (`QuickAddSheet`,
/// `hoomi-home.jsx:280-306`). Does nothing when the user can add nothing.
Future<void> showQuickAdd(BuildContext context) async {
  final container = ProviderScope.containerOf(context, listen: false);
  final l10n = AppLocalizations.of(context)!;
  final entries = _entries(
    container.read(authControllerProvider).user,
    container.read(usableModulesProvider),
    l10n,
  );
  if (entries.isEmpty) return;
  await showGlassSheet<void>(
    context,
    title: l10n.quickAddTitle,
    builder: (_) => const _QuickAddBody(),
  );
}

/// Closes the sheet, then runs [open] on the navigator's context, which
/// outlives the sheet.
void _closeThen(BuildContext context, void Function(BuildContext) open) {
  final navigator = Navigator.of(context);
  navigator.pop();
  open(navigator.context);
}

class _QuickAddBody extends ConsumerWidget {
  const _QuickAddBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final entries = quickAddEntries(ref, l10n);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _QuickAddGrid(entries: entries),
        const SizedBox(height: 12),
        HButton.glass(
          full: true,
          icon: Icons.qr_code_scanner_rounded,
          label: l10n.quickAddScanInstead,
          onPressed: () => _closeThen(context, (c) => c.push(Routes.scan_)),
        ),
      ],
    );
  }
}

/// Two equal columns with a 10 gap (`hoomi-home.jsx:294`); one column at
/// large text or on very narrow sheets so titles keep whole lines.
class _QuickAddGrid extends StatelessWidget {
  const _QuickAddGrid({required this.entries});

  final List<QuickAddEntry> entries;

  @override
  Widget build(BuildContext context) {
    const gap = 10.0;
    final scale =
        MediaQuery.textScalerOf(context).scale(1) * context.glass.textScale;
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = scale >= 1.6 || constraints.maxWidth < 270 ? 1 : 2;
        final rows = <Widget>[];
        for (var i = 0; i < entries.length; i += columns) {
          if (rows.isNotEmpty) rows.add(const SizedBox(height: gap));
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var j = 0; j < columns; j++) ...[
                    if (j > 0) const SizedBox(width: gap),
                    Expanded(
                      child: i + j < entries.length
                          ? _QuickAddCard(entry: entries[i + j])
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          );
        }
        return Column(mainAxisSize: MainAxisSize.min, children: rows);
      },
    );
  }
}

/// One choice: module tile, title, blurb (`hoomi-home.jsx:296-300`).
class _QuickAddCard extends StatelessWidget {
  const _QuickAddCard({required this.entry});

  final QuickAddEntry entry;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return GlassCard(
      padding: const EdgeInsets.all(14),
      onTap: () => _closeThen(context, entry.open),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ModIcon.module(entry.module, size: 44),
          const SizedBox(height: 12),
          Text(
            entry.title,
            style: hText(context, 15.5, weight: FontWeight.w800, height: 1.25),
          ),
          const SizedBox(height: 3),
          Text(
            entry.subtitle,
            style: hText(context, 13, color: g.inkSoft, height: 1.3),
          ),
        ],
      ),
    );
  }
}
