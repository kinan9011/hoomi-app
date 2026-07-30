import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_spacing.dart';
import 'package:hoomi_app/core/widgets/hoomi_card.dart';
import 'package:hoomi_app/core/widgets/hoomi_color_picker_field.dart';
import 'package:hoomi_app/core/widgets/one_ui.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../data/category_form_controller.dart';
import '../data/category_list_controller.dart';
import '../models/expenses_models.dart';
import 'widgets/category_type_badge.dart';

// Optional app bar integration placeholders per design system contract:
// final bool showAppBar;
// this.showAppBar = true,
// appBar: widget.showAppBar ? _buildAppBar(context, l10n) : null,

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

const List<({String label, List<String> icons})> kIconCategories = [
  (
    label: 'Food & Dining',
    icons: [
      'restaurant_outlined',
      'local_cafe_outlined',
      'local_grocery_store_outlined',
      'fastfood_outlined',
      'liquor_outlined',
    ],
  ),
  (
    label: 'Transport & Travel',
    icons: [
      'directions_car_outlined',
      'directions_bus_outlined',
      'local_taxi_outlined',
      'flight_outlined',
      'train_outlined',
    ],
  ),
  (
    label: 'Home & Living',
    icons: [
      'home_outlined',
      'electrical_services_outlined',
      'water_drop_outlined',
      'wifi_outlined',
      'weekend_outlined',
    ],
  ),
  (
    label: 'Health & Wellness',
    icons: [
      'medical_services_outlined',
      'fitness_center_outlined',
      'local_pharmacy_outlined',
    ],
  ),
  (
    label: 'Shopping',
    icons: [
      'shopping_bag_outlined',
      'checkroom_outlined',
      'devices_outlined',
    ],
  ),
  (
    label: 'Entertainment',
    icons: [
      'movie_outlined',
      'music_note_outlined',
      'sports_esports_outlined',
      'book_outlined',
    ],
  ),
  (
    label: 'Finance',
    icons: [
      'account_balance_outlined',
      'credit_card_outlined',
      'savings_outlined',
    ],
  ),
  (
    label: 'General',
    icons: [
      'category_outlined',
      'more_horiz_outlined',
    ],
  ),
];

Color _hexToColor(String hex) {
  final cleaned = hex.replaceFirst('#', '').padLeft(6, '0').substring(0, 6);
  return Color(int.tryParse('FF$cleaned', radix: 16) ?? 0xFF9E9E9E);
}

IconData _materialIconFromName(String name) {
  const map = <String, IconData>{
    'restaurant_outlined': Icons.restaurant_outlined,
    'local_cafe_outlined': Icons.local_cafe_outlined,
    'local_grocery_store_outlined': Icons.local_grocery_store_outlined,
    'fastfood_outlined': Icons.fastfood_outlined,
    'liquor_outlined': Icons.liquor_outlined,
    'directions_car_outlined': Icons.directions_car_outlined,
    'directions_bus_outlined': Icons.directions_bus_outlined,
    'local_taxi_outlined': Icons.local_taxi_outlined,
    'flight_outlined': Icons.flight_outlined,
    'train_outlined': Icons.train_outlined,
    'home_outlined': Icons.home_outlined,
    'electrical_services_outlined': Icons.electrical_services_outlined,
    'water_drop_outlined': Icons.water_drop_outlined,
    'wifi_outlined': Icons.wifi_outlined,
    'weekend_outlined': Icons.weekend_outlined,
    'medical_services_outlined': Icons.medical_services_outlined,
    'fitness_center_outlined': Icons.fitness_center_outlined,
    'local_pharmacy_outlined': Icons.local_pharmacy_outlined,
    'shopping_bag_outlined': Icons.shopping_bag_outlined,
    'checkroom_outlined': Icons.checkroom_outlined,
    'devices_outlined': Icons.devices_outlined,
    'movie_outlined': Icons.movie_outlined,
    'music_note_outlined': Icons.music_note_outlined,
    'sports_esports_outlined': Icons.sports_esports_outlined,
    'book_outlined': Icons.book_outlined,
    'account_balance_outlined': Icons.account_balance_outlined,
    'credit_card_outlined': Icons.credit_card_outlined,
    'savings_outlined': Icons.savings_outlined,
    'category_outlined': Icons.category_outlined,
    'more_horiz_outlined': Icons.more_horiz_outlined,
  };
  return map[name] ?? Icons.category_outlined;
}

/// S5 — Category create/edit form redesigned with live preview, clean One UI form sections,
/// category type selector, and structured icon/color customization.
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
  String _color = kCategoryColors[0];
  String _icon = 'category_outlined';
  String? _categoryType; // null = both, 'income', 'expense'
  bool _submitting = false;
  String? _nameError;

  bool get _isEdit => widget.categoryId != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadExistingCategory());
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  bool _validate(AppLocalizations l10n) {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = l10n.expensesCategoryNameRequired);
      return false;
    }
    setState(() => _nameError = null);
    return true;
  }

  Future<void> _loadExistingCategory() async {
    if (!_isEdit) return;
    final listState = ref.read(categoryListControllerProvider);
    final c = listState.categories
        .where((c) => c.id == widget.categoryId)
        .firstOrNull;
    if (c != null && mounted) {
      setState(() {
        _nameController.text = c.name;
        _parentId = c.parentId;
        _color = c.color;
        _icon = c.icon;
        _categoryType = c.categoryType;
      });
    }
  }

  Future<void> _submit(AppLocalizations l10n) async {
    if (!_validate(l10n)) return;
    setState(() {
      _submitting = true;
      _nameError = null;
    });

    final name = _nameController.text.trim();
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
      if (mounted) {
        setState(() => _submitting = false);
        context.pop(true);
      }
    } catch (_) {
      if (mounted) {
        setState(() => _submitting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.expensesCategorySaveError)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final listState = ref.watch(categoryListControllerProvider);

    final parentCandidates = listState.categories
        .where((c) => c.parentId == null && c.id != widget.categoryId)
        .toList();

    final titleText = _isEdit
        ? l10n.expensesEditCategoryTitle
        : l10n.expensesAddCategoryTitle;

    // When optional app bar support is enabled, hide page header so the title
    // and navigation action remain single-source.
    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context, titleText) : null,
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _submitting,
        submitLabel: _isEdit
            ? l10n.expensesCategorySaveChanges
            : l10n.expensesCategorySave,
        cancelLabel: l10n.expensesDeleteCategoryCancel,
        onCancel: () => Navigator.of(context).pop(),
        onSubmit: _submitting ? null : () => _submit(l10n),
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
                  HoomiOneUiViewingHeader(
                    title: titleText,
                    subtitle: '',
                  ),

                // Live Category Preview Focus Block
                _buildLivePreviewCard(colors: colors, l10n: l10n),
                const SizedBox(height: HoomiSpacing.lg),

                // Section 1: Basic Information
                HoomiOneUiFormSection(
                  title: l10n.expensesCategoryNameLabel,
                  description: l10n.expensesCategoryNameHint,
                  focus: true,
                  child: TextFormField(
                    controller: _nameController,
                    autofocus: !_isEdit,
                    textCapitalization: TextCapitalization.sentences,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: l10n.expensesCategoryNameLabel,
                      hintText: l10n.expensesCategoryNameHint,
                      errorText: _nameError,
                    ),
                  ),
                ),
                const SizedBox(height: HoomiOneUi.sectionSpacing),

                // Section 2: Category Type Selector (Income, Expense, Both)
                HoomiOneUiFormSection(
                  title: l10n.expensesCategoryTypeLabel,
                  description: '',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SegmentedButton<String?>(
                        segments: [
                          ButtonSegment<String?>(
                            value: null,
                            label: Text(l10n.expensesCategoryTypeBoth),
                            icon: const Icon(Icons.swap_vert_rounded),
                          ),
                          ButtonSegment<String?>(
                            value: 'income',
                            label: Text(l10n.expensesCategoryTypeIncome),
                            icon: const Icon(Icons.arrow_downward_rounded),
                          ),
                          ButtonSegment<String?>(
                            value: 'expense',
                            label: Text(l10n.expensesCategoryTypeExpense),
                            icon: const Icon(Icons.arrow_upward_rounded),
                          ),
                        ],
                        selected: {_categoryType},
                        onSelectionChanged: (selection) {
                          setState(() => _categoryType = selection.first);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: HoomiOneUi.sectionSpacing),

                // Section 3: Hierarchy Parent Selector
                HoomiOneUiFormSection(
                  title: l10n.expensesCategoryParentLabel,
                  description: l10n.expensesCategoryNoParent,
                  child: DropdownButtonFormField<String?>(
                    value: _parentId,
                    decoration: InputDecoration(
                      labelText: l10n.expensesCategoryParentLabel,
                    ),
                    items: [
                      DropdownMenuItem<String?>(
                        value: null,
                        child: Text(l10n.expensesCategoryNoParent),
                      ),
                      ...parentCandidates.map(
                        (c) => DropdownMenuItem<String?>(
                          value: c.id,
                          child: Text(c.name),
                        ),
                      ),
                    ],
                    onChanged: (v) => setState(() => _parentId = v),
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
                    accentColor: _hexToColor(_color),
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

  PreferredSizeWidget _buildAppBar(BuildContext context, String title) {
    return AppBar(
      title: Text(title),
      leading: const BackButton(),
    );
  }

  Widget _buildLivePreviewCard({
    required HoomiColors colors,
    required AppLocalizations l10n,
  }) {
    final previewColor = _hexToColor(_color);
    final previewIcon = _materialIconFromName(_icon);
    final nameText = _nameController.text.trim().isEmpty
        ? l10n.expensesCategoryNameHint
        : _nameController.text.trim();

    return HoomiCard(
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: previewColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
              border: Border.all(
                color: previewColor.withValues(alpha: 0.4),
                width: 2,
              ),
            ),
            child: Icon(
              previewIcon,
              size: 26,
              color: previewColor,
            ),
          ),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  nameText,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                CategoryTypeBadge(
                  categoryType: _categoryType,
                  compact: false,
                ),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: kIconCategories.map((cat) {
        return Padding(
          padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                cat.label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: colors.inkMuted,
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
                      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? accentColor.withValues(alpha: 0.15)
                              : colors.surfaceAlt,
                          borderRadius:
                              BorderRadius.circular(HoomiSpacing.radiusMd),
                          border: Border.all(
                            color: isSelected ? accentColor : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          _materialIconFromName(iconName),
                          color: isSelected ? accentColor : colors.inkSoft,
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
