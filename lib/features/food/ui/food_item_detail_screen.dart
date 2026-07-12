import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/empty_state_view.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/core/widgets/section_header.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import '../data/food_detail_controller.dart';
import '../models/food_models.dart';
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(foodDetailControllerProvider(itemId));
    final controller = ref.read(foodDetailControllerProvider(itemId).notifier);

    // ref.listen for delete success navigation
    ref.listen(
      foodDetailControllerProvider(itemId).select((s) => s.deleteStatus),
      (prev, next) {
        if (next == FoodMutationStatus.success) {
          controller.clearDeleteFeedback();
          if (context.mounted) {
            context.pop();
            ScaffoldMessenger.of(context)
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(l10n.foodDeleteSuccess)),
              );
          }
        }
      },
    );

    // State guard cascade
    if (state.status == FoodDetailStatus.loading && state.detail == null) {
      return Scaffold(
        body: LoadingView(
          message: l10n.foodDetailLoading,
          semanticsLabel: l10n.foodDetailLoading,
        ),
      );
    }

    if (state.status == FoodDetailStatus.notFound) {
      return Scaffold(
        body: Center(
          child: EmptyStateView(
            icon: Icons.search_off_outlined,
            title: l10n.foodDetailNotFound,
            subtitle: l10n.foodDetailNotFoundBody,
            action: FilledButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: Text(l10n.foodDetailGoBack),
            ),
          ),
        ),
      );
    }

    if (state.status == FoodDetailStatus.failure && state.detail == null) {
      return Scaffold(
        body: ErrorView(
          message: l10n.foodDetailError,
          retryLabel: l10n.retry,
          onRetry: controller.retry,
        ),
      );
    }

    final item = state.detail!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          item.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          PopupMenuButton<String>(
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'edit',
                child: const ListTile(
                  leading: Icon(Icons.edit_outlined),
                  title: Text('Edit Item'),
                  dense: true,
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  leading: Icon(Icons.delete_outline, color: colors.danger),
                  title: Text(
                    l10n.foodDeleteItemMenu,
                    style: TextStyle(color: colors.danger),
                  ),
                  dense: true,
                ),
              ),
            ],
            onSelected: (v) {
              if (v == 'edit') context.push(Routes.pantryFoodEdit_(id: itemId));
              if (v == 'delete') _showDeleteSheet(context, ref, l10n, colors);
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header card: category badge + quantity/unit + expiry + description + warnings
              _buildHeaderCard(context, item, colors),
              const SizedBox(height: HoomiSpacing.md),
              SectionHeader(
                label: l10n.foodDetailBatchesSection,
                actionLabel: l10n.foodDetailAddBatch,
                onAction: () => _showAddBatchSheet(context, ref, l10n),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              if (item.batches.isEmpty)
                Text(
                  l10n.foodDetailNoBatches,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: colors.inkMuted),
                )
              else
                ...item.batches.map(
                  (b) => Padding(
                    padding:
                        const EdgeInsets.only(bottom: HoomiSpacing.sm),
                    child: FoodBatchRow(
                      batch: b,
                      unitName: item.unit.name,
                      onConsume: () => _showConsumeSheet(
                        context,
                        ref,
                        b,
                        item.unit.name,
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: HoomiSpacing.md),
              FoodPriceHistorySection(batches: item.batches),
              const SizedBox(height: HoomiSpacing.xl2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard(
    BuildContext context,
    FoodItemOut item,
    HoomiColors colors,
  ) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (item.category != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.sm,
                      vertical: HoomiSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surfaceAlt,
                      borderRadius:
                          BorderRadius.circular(HoomiSpacing.radiusXs),
                    ),
                    child: Text(
                      item.category!.name,
                      style: textTheme.labelSmall
                          ?.copyWith(color: colors.inkSoft),
                    ),
                  ),
                const Spacer(),
                Text(
                  '${item.quantity} ${item.unit.name}',
                  style: textTheme.titleMedium,
                ),
              ],
            ),
            if (item.expiryDate != null) ...[
              const SizedBox(height: HoomiSpacing.xs),
              _buildExpiryChip(item.expiryDate!, colors),
            ],
            if (item.description.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(item.description, style: textTheme.bodyMedium),
            ],
            if (item.warnings.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              FoodWarningBanner(warnings: item.warnings),
            ],
            const SizedBox(height: HoomiSpacing.sm),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                icon: const Icon(Icons.history, size: 18),
                label: const Text('View history'),
                onPressed: () =>
                    context.push(Routes.pantryFoodItemAudit_(id: itemId)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpiryChip(DateTime expiryDate, HoomiColors colors) {
    final today = DateUtils.dateOnly(DateTime.now());
    final expiry = DateUtils.dateOnly(expiryDate);
    final daysUntilExpiry = expiry.difference(today).inDays;
    final (label, bg) = daysUntilExpiry < 0
        ? ('Expired', colors.danger)
        : daysUntilExpiry <= 7
            ? ('Expires in $daysUntilExpiry days', colors.warning)
            : ('Expires ${DateFormat('MMM d').format(expiryDate)}',
                colors.success);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: bg.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: bg,
        ),
      ),
    );
  }

  void _showDeleteSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.foodDeleteItemTitle,
        description: l10n.foodDeleteItemDescription,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.foodConsumeCancel,
        onConfirm: () {
          // ConfirmDeleteSheet pops internally before calling onConfirm.
          // Navigation after delete is handled by ref.listen above.
          ref
              .read(foodDetailControllerProvider(itemId).notifier)
              .deleteItem();
        },
      ),
    );
  }

  void _showAddBatchSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _AddBatchSheet(itemId: itemId),
    );
  }

  void _showConsumeSheet(
    BuildContext context,
    WidgetRef ref,
    FoodItemBatchOut batch,
    String unitName,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => FoodConsumeSheet(
        itemId: itemId,
        batchId: batch.id,
        availableQty: batch.quantity,
        unitName: unitName,
      ),
    );
  }
}

// ─── Add Batch Bottom Sheet ───────────────────────────────────────────────────

class _AddBatchSheet extends ConsumerStatefulWidget {
  const _AddBatchSheet({required this.itemId});

  final String itemId;

  @override
  ConsumerState<_AddBatchSheet> createState() => _AddBatchSheetState();
}

class _AddBatchSheetState extends ConsumerState<_AddBatchSheet> {
  late final TextEditingController _qtyCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _batchNumberCtrl;
  late final TextEditingController _lotCtrl;
  late final TextEditingController _manufacturerCtrl;
  late final TextEditingController _notesCtrl;
  DateTime? _expiryDate;
  DateTime? _purchaseDate;

  @override
  void initState() {
    super.initState();
    _qtyCtrl = TextEditingController();
    _priceCtrl = TextEditingController();
    _batchNumberCtrl = TextEditingController();
    _lotCtrl = TextEditingController();
    _manufacturerCtrl = TextEditingController();
    _notesCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _priceCtrl.dispose();
    _batchNumberCtrl.dispose();
    _lotCtrl.dispose();
    _manufacturerCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final qty = num.tryParse(_qtyCtrl.text);
    if (qty == null || qty <= 0) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.foodConsumeValidationError(0))));
      return;
    }
    final batch = FoodItemBatchCreate(
      quantity: qty,
      expiryDate: _expiryDate,
      price: num.tryParse(_priceCtrl.text),
      batchNumber: _batchNumberCtrl.text,
      lotNumber: _lotCtrl.text,
      manufacturer: _manufacturerCtrl.text,
      purchaseDate: _purchaseDate,
      notes: _notesCtrl.text,
    );

    final controller =
        ref.read(foodDetailControllerProvider(widget.itemId).notifier);
    await controller.addBatch(batch);
    if (!mounted) return;

    final state = ref.read(foodDetailControllerProvider(widget.itemId));
    if (state.batchStatus == FoodMutationStatus.success) {
      controller.clearBatchFeedback();
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.foodAddBatch)));
    } else {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.foodDetailError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final state = ref.watch(foodDetailControllerProvider(widget.itemId));
    final isSubmitting = state.batchStatus == FoodMutationStatus.submitting;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.foodDetailAddBatch,
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _qtyCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Quantity'),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _priceCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration:
                  InputDecoration(labelText: l10n.foodBatchPriceLabel),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _batchNumberCtrl,
              decoration:
                  InputDecoration(labelText: l10n.foodBatchNumberLabel),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _lotCtrl,
              decoration: InputDecoration(labelText: l10n.foodBatchLotLabel),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _manufacturerCtrl,
              decoration:
                  InputDecoration(labelText: l10n.foodBatchManufacturerLabel),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _notesCtrl,
              decoration:
                  InputDecoration(labelText: l10n.foodBatchNotesLabel),
              maxLines: 2,
            ),
            const SizedBox(height: HoomiSpacing.md),
            ListTile(
              title: Text(l10n.foodBatchExpiryLabel),
              subtitle: Text(
                _expiryDate == null
                    ? 'Not set'
                    : DateFormat('MMM d, y').format(_expiryDate!),
              ),
              trailing: const Icon(Icons.calendar_month_outlined),
              onTap: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2100),
                );
                if (d != null) setState(() => _expiryDate = d);
              },
            ),
            ListTile(
              title: Text(l10n.foodBatchPurchaseDateLabel),
              subtitle: Text(
                _purchaseDate == null
                    ? 'Not set'
                    : DateFormat('MMM d, y').format(_purchaseDate!),
              ),
              trailing: const Icon(Icons.calendar_month_outlined),
              onTap: () async {
                final d = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now(),
                );
                if (d != null) setState(() => _purchaseDate = d);
              },
            ),
            const SizedBox(height: HoomiSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: Text(l10n.cancel),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: isSubmitting ? null : _submit,
                    child: isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.save),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
