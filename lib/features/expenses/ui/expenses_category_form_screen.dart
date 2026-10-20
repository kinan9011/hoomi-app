import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/hoomi_color_picker_field.dart';
import 'package:hoomi_app/core/widgets/one_ui.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';

import '../data/category_form_controller.dart';
import '../data/category_list_controller.dart';
import '../models/expenses_models.dart';
import 'widgets/category_tile.dart';
import 'widgets/category_type_badge.dart';

const List<String> kCategoryColors = [
  '#F44336', // Red
  '#E91E63', // Pink
  '#9C27B0', // Purple
  '#673AB7', // Deep Purple
  '#3F51B5', // Indigo
  '#2196F3', // Blue
  '#03A9F4', // Light Blue
  '#00BCD4', // Cyan
  '#009688', // Teal
  '#4CAF50', // Green
  '#8BC34A', // Light Green
  '#CDDC39', // Lime
  '#FFC107', // Amber
  '#FF9800', // Orange
  '#FF5722', // Deep Orange
  '#795548', // Brown
];

/// Icon picker groups. Labels are resolved through l10n at build time.
enum _IconGroup {
  food,
  transport,
  home,
  health,
  shopping,
  entertainment,
  finance,
  general,
}

const List<({_IconGroup group, List<String> icons})> kIconCategories = [
  (
    group: _IconGroup.food,
    icons: [
      'restaurant_outlined',
      'local_cafe_outlined',
      'local_grocery_store_outlined',
      'fastfood_outlined',
      'liquor_outlined',
    ],
  ),
  (
    group: _IconGroup.transport,
    icons: [
      'directions_car_outlined',
      'directions_bus_outlined',
      'local_taxi_outlined',
      'flight_outlined',
      'train_outlined',
    ],
  ),
  (
    group: _IconGroup.home,
    icons: [
      'home_outlined',
      'electrical_services_outlined',
      'water_drop_outlined',
      'wifi_outlined',
      'weekend_outlined',
    ],
  ),
  (
    group: _IconGroup.health,
    icons: [
      'medical_services_outlined',
      'fitness_center_outlined',
      'local_pharmacy_outlined',
    ],
  ),
  (
    group: _IconGroup.shopping,
    icons: ['shopping_bag_outlined', 'checkroom_outlined', 'devices_outlined'],
  ),
  (
    group: _IconGroup.entertainment,
    icons: [
      'movie_outlined',
      'music_note_outlined',
      'sports_esports_outlined',
      'book_outlined',
    ],
  ),
  (
    group: _IconGroup.finance,
    icons: [
      'account_balance_outlined',
      'credit_card_outlined',
      'savings_outlined',
    ],
  ),
  (
    group: _IconGroup.general,
    icons: ['category_outlined', 'more_horiz_outlined'],
  ),
];

String _iconGroupLabel(AppLocalizations l10n, _IconGroup group) =>
    switch (group) {
      _IconGroup.food => l10n.expensesCategoryIconGroupFood,
      _IconGroup.transport => l10n.expensesCategoryIconGroupTransport,
      _IconGroup.home => l10n.expensesCategoryIconGroupHome,
      _IconGroup.health => l10n.expensesCategoryIconGroupHealth,
      _IconGroup.shopping => l10n.expensesCategoryIconGroupShopping,
      _IconGroup.entertainment => l10n.expensesCategoryIconGroupEntertainment,
      _IconGroup.finance => l10n.expensesCategoryIconGroupFinance,
      _IconGroup.general => l10n.expensesCategoryIconGroupGeneral,
    };

/// Category create / edit (Form pattern): close + title bar, live preview,
/// glass form sections, type segments, parent, colour and icon pickers.
class ExpensesCategoryFormScreen extends ConsumerStatefulWidget {
  const ExpensesCategoryFormScreen({
    super.key,
    this.categoryId,
    this.showAppBar = true,
  });

  final String? categoryId;
  final bool showAppBar;

  @override
  ConsumerState<ExpensesCategoryFormScreen> createState() =>
      _ExpensesCategoryFormScreenState();
}

class _ExpensesCategoryFormScreenState
    extends ConsumerState<ExpensesCategoryFormScreen> {
  static const double _contentMaxWidth = 800;

  late final TextEditingController _nameController;
  String? _parentId;
  String? _originalParentId;
  String _color = kCategoryColors[0];
  String _icon = 'category_outlined';
  // Backend `category_type` enum: expense | income | transfer (required).
  String _categoryType = 'expense';
  bool _submitting = false;
  bool _prefillScheduled = false;
  bool _prefilled = false;
  String? _nameError;

  bool get _isEdit => widget.categoryId != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  bool _validate(AppLocalizations l10n, List<CategoryOut> all) {
    final name = _nameController.text.trim();
    String? error;
    if (name.isEmpty) {
      error = l10n.expensesCategoryNameRequired;
    } else if (all.any(
      (c) =>
          c.id != widget.categoryId &&
          c.parentId == _parentId &&
          c.categoryType == _categoryType &&
          c.name.trim().toLowerCase() == name.toLowerCase(),
    )) {
      error = l10n.expensesCategoryNameDuplicate;
    }
    setState(() => _nameError = error);
    return error == null;
  }

  /// Edit mode: fill the form once the category list has the record. Runs
  /// from build so a deep link (list still loading) is prefilled as soon as
  /// the list arrives instead of leaving an empty form.
  void _maybePrefill(List<CategoryOut> categories) {
    if (!_isEdit || _prefillScheduled) return;
    final c = categories.where((c) => c.id == widget.categoryId).firstOrNull;
    if (c == null) return;
    _prefillScheduled = true;
    // Mutating the text controller during build would notify listeners
    // mid-build, so apply on the next frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        _prefilled = true;
        _nameController.text = c.name;
        _parentId = c.parentId;
        _originalParentId = c.parentId;
        _color = c.color;
        _icon = c.icon;
        _categoryType = c.categoryType ?? 'expense';
      });
    });
  }

  Future<void> _submit(AppLocalizations l10n, List<CategoryOut> all) async {
    if (_submitting || !_validate(l10n, all)) return;
    setState(() => _submitting = true);

    final name = _nameController.text.trim();
    final messenger = ScaffoldMessenger.of(context);
    try {
      if (_isEdit) {
        await ref
            .read(categoryFormControllerProvider(widget.categoryId).notifier)
            .saveEdit(
              widget.categoryId!,
              CategoryUpdate(
                name: name,
                parentId: _parentId,
                color: _color,
                icon: _icon,
                categoryType: _categoryType,
              ),
            );
      } else {
        await ref
            .read(categoryFormControllerProvider(null).notifier)
            .saveCreate(
              CategoryCreate(
                name: name,
                parentId: _parentId,
                color: _color,
                icon: _icon,
                categoryType: _categoryType,
              ),
            );
      }
      // Refresh the list the user returns to.
      unawaited(ref.read(categoryListControllerProvider.notifier).load());
      if (!mounted) return;
      setState(() => _submitting = false);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            _isEdit
                ? l10n.expensesCategoryUpdatedSuccess
                : l10n.expensesCategorySavedSuccess,
          ),
        ),
      );
      context.pop(true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesCategorySaveError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final listState = ref.watch(categoryListControllerProvider);
    final all = listState.categories;
    _maybePrefill(all);

    // Backend rules: max depth 2 (parent must be top-level) and a child must
    // share its parent's type. A category that has subcategories cannot
    // become a child itself.
    final hasChildren =
        _isEdit && all.any((c) => c.parentId == widget.categoryId);
    final parentCandidates = all
        .where(
          (c) =>
              c.parentId == null &&
              c.id != widget.categoryId &&
              c.categoryType == _categoryType,
        )
        .toList();
    final parentValue = parentCandidates.any((c) => c.id == _parentId)
        ? _parentId
        : null;

    final titleText = _isEdit
        ? l10n.expensesEditCategoryTitle
        : l10n.expensesAddCategoryTitle;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: widget.showAppBar
          ? shellTopBar(
              context,
              title: titleText,
              leading: TopBarLeading.close,
              actions: const [],
            )
          : null,
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _submitting,
        submitLabel: _isEdit
            ? l10n.expensesCategorySaveChanges
            : l10n.expensesCategorySave,
        cancelLabel: l10n.commonCancel,
        onCancel: () => Navigator.of(context).pop(),
        onSubmit: _submitting ? null : () => _submit(l10n, all),
      ),
      body: SafeArea(
        top: !widget.showAppBar,
        child: HoomiOneUiResponsiveContent(
          maxWidth: _contentMaxWidth,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiOneUi.minimumSideMargin,
            ).copyWith(top: HoomiSpacing.md, bottom: HoomiSpacing.xl3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!widget.showAppBar)
                  BigTitle(title: titleText, module: HoomiModule.expenses),

                // Live Category Preview Focus Block
                _buildLivePreviewCard(g: g, l10n: l10n),
                const SizedBox(height: HoomiSpacing.lg),

                // Section 1: Basic Information
                HoomiOneUiFormSection(
                  title: l10n.expensesCategoryNameLabel,
                  description: l10n.expensesCategoryNameHint,
                  focus: true,
                  child: TextFormField(
                    controller: _nameController,
                    autofocus: !_isEdit,
                    maxLength: 64,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.done,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: l10n.expensesCategoryNameLabel,
                      hintText: l10n.expensesCategoryNameHint,
                      errorText: _nameError,
                      counterText: '',
                    ),
                  ),
                ),
                const SizedBox(height: HoomiOneUi.sectionSpacing),

                // Section 2: Category Type Selector (Expense, Income, Transfer)
                HoomiOneUiFormSection(
                  title: l10n.expensesCategoryTypeLabel,
                  description: '',
                  child: HSeg<String>(
                    options: [
                      HSegOption(
                        value: 'expense',
                        label: l10n.expensesCategoryTypeExpense,
                        icon: Icons.arrow_upward_rounded,
                      ),
                      HSegOption(
                        value: 'income',
                        label: l10n.expensesCategoryTypeIncome,
                        icon: Icons.arrow_downward_rounded,
                      ),
                      HSegOption(
                        value: 'transfer',
                        label: l10n.expensesTransactionTypeTransfer,
                        icon: Icons.swap_horiz_rounded,
                      ),
                    ],
                    value: _categoryType,
                    onChanged: (type) {
                      setState(() {
                        _categoryType = type;
                        // A child must share its parent's type.
                        final parent = all
                            .where((c) => c.id == _parentId)
                            .firstOrNull;
                        if (parent != null &&
                            parent.categoryType != _categoryType) {
                          _parentId = null;
                        }
                      });
                    },
                  ),
                ),
                const SizedBox(height: HoomiOneUi.sectionSpacing),

                // Section 3: Hierarchy Parent Selector
                HoomiOneUiFormSection(
                  title: l10n.expensesCategoryParentLabel,
                  description: l10n.expensesCategoryNoParent,
                  child: DropdownButtonFormField<String?>(
                    key: ValueKey('parent-$_categoryType-$_prefilled'),
                    initialValue: parentValue,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: l10n.expensesCategoryParentLabel,
                      helperText: hasChildren
                          ? l10n.expensesCategoryParentLockedHasChildren
                          : null,
                      helperMaxLines: 2,
                    ),
                    items: [
                      DropdownMenuItem<String?>(
                        value: null,
                        // The backend cannot clear a parent once set (a null
                        // parentCategoryId means "unchanged"), so moving a
                        // subcategory back to the top level is not offered.
                        enabled: _originalParentId == null,
                        child: Text(l10n.expensesCategoryNoParent),
                      ),
                      ...parentCandidates.map(
                        (c) => DropdownMenuItem<String?>(
                          value: c.id,
                          child: Text(c.name, overflow: TextOverflow.ellipsis),
                        ),
                      ),
                    ],
                    onChanged: hasChildren
                        ? null
                        : (v) => setState(() => _parentId = v),
                  ),
                ),
                const SizedBox(height: HoomiOneUi.sectionSpacing),

                // Section 4: Color Customization
                HoomiOneUiFormSection(
                  title: l10n.expensesCategoryColorLabel,
                  description: '',
                  child: HoomiColorPickerField(
                    value: _color,
                    onChanged: (c) => setState(() => _color = c),
                  ),
                ),
                const SizedBox(height: HoomiOneUi.sectionSpacing),

                // Section 5: Icon Selection Grid
                HoomiOneUiFormSection(
                  title: l10n.expensesCategoryIconLabel,
                  description: '',
                  child: _CategorizedIconPicker(
                    selected: _icon,
                    accentColor: categoryColorFromHex(_color, g.inkMuted),
                    onSelected: (name) => setState(() => _icon = name),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLivePreviewCard({
    required HoomiGlass g,
    required AppLocalizations l10n,
  }) {
    final previewColor = categoryColorFromHex(_color, g.inkMuted);
    final nameText = _nameController.text.trim().isEmpty
        ? l10n.expensesCategoryNameHint
        : _nameController.text.trim();

    return GlassCard(
      child: Row(
        children: [
          CategoryIconTile(
            color: previewColor,
            icon: categoryIconFromName(_icon),
            size: 52,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  nameText,
                  style: hText(context, 18, weight: FontWeight.w800),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                CategoryTypeBadge(categoryType: _categoryType, compact: false),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── _CategorizedIconPicker ───────────────────────────────────────────────────

class _CategorizedIconPicker extends StatelessWidget {
  const _CategorizedIconPicker({
    required this.selected,
    required this.accentColor,
    required this.onSelected,
  });

  final String selected;
  final Color accentColor;
  final void Function(String) onSelected;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 150);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: kIconCategories.map((cat) {
        return Padding(
          padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _iconGroupLabel(l10n, cat.group),
                style: hText(
                  context,
                  13,
                  weight: FontWeight.w700,
                  color: g.inkMuted,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: cat.icons.map((iconName) {
                  final isSelected = iconName == selected;
                  return Semantics(
                    label: iconName,
                    selected: isSelected,
                    button: true,
                    child: InkWell(
                      onTap: () => onSelected(iconName),
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                      child: AnimatedContainer(
                        duration: duration,
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? accentColor.withValues(alpha: 0.15)
                              : g.field,
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusMd,
                          ),
                          border: Border.all(
                            color: isSelected
                                ? accentColor
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          categoryIconFromName(iconName),
                          color: isSelected ? accentColor : g.inkSoft,
                          size: 24,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
