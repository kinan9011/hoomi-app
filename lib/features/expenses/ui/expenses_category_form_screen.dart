import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/category_form_controller.dart';
import '../data/category_list_controller.dart';
import '../models/expenses_models.dart';

// ─── Constants ────────────────────────────────────────────────────────────────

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

const List<String> kCategoryIcons = [
  // Food & Dining
  'restaurant_outlined',
  'local_cafe_outlined',
  'local_grocery_store_outlined',
  'fastfood_outlined',
  'liquor_outlined',
  // Transport
  'directions_car_outlined',
  'directions_bus_outlined',
  'local_taxi_outlined',
  'flight_outlined',
  'train_outlined',
  // Home
  'home_outlined',
  'electrical_services_outlined',
  'water_drop_outlined',
  'wifi_outlined',
  'weekend_outlined',
  // Health
  'medical_services_outlined',
  'fitness_center_outlined',
  'local_pharmacy_outlined',
  // Shopping
  'shopping_bag_outlined',
  'checkroom_outlined',
  'devices_outlined',
  // Entertainment
  'movie_outlined',
  'music_note_outlined',
  'sports_esports_outlined',
  'book_outlined',
  // Finance
  'account_balance_outlined',
  'credit_card_outlined',
  'savings_outlined',
  // Other
  'category_outlined',
  'more_horiz_outlined',
];

// ─── Private Helpers ──────────────────────────────────────────────────────────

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

// ─── Screen ───────────────────────────────────────────────────────────────────

/// S5 — Category create/edit form with color swatch and icon picker.
class ExpensesCategoryFormScreen extends ConsumerStatefulWidget {
  const ExpensesCategoryFormScreen({super.key, this.categoryId});

  final String? categoryId;

  @override
  ConsumerState<ExpensesCategoryFormScreen> createState() =>
      _ExpensesCategoryFormScreenState();
}

class _ExpensesCategoryFormScreenState
    extends ConsumerState<ExpensesCategoryFormScreen> {
  late final TextEditingController _nameController;
  String? _parentId;
  String _color = kCategoryColors[0];
  String _icon = 'category_outlined';
  bool _submitting = false;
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

  bool _validate(AppLocalizations l10n) {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = l10n.expensesCategoryNameRequired);
      return false;
    }
    setState(() => _nameError = null);
    return true;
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

    // Parent candidates: root categories excluding self (and self's children)
    final parentCandidates = listState.categories
        .where(
          (c) =>
              c.parentId == null &&
              c.id != widget.categoryId,
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit ? l10n.expensesEditCategoryTitle : l10n.expensesAddCategoryTitle,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
          ).copyWith(top: HoomiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Name ──
              TextFormField(
                controller: _nameController,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.expensesCategoryNameLabel,
                  hintText: l10n.expensesCategoryNameHint,
                  errorText: _nameError,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              // ── Parent category ──
              DropdownButtonFormField<String?>(
                decoration: InputDecoration(
                  labelText: l10n.expensesCategoryParentLabel,
                ),
                value: _parentId,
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
              const SizedBox(height: HoomiSpacing.lg),
              // ── Color picker ──
              Text(
                l10n.expensesCategoryColorLabel,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: colors.inkSoft,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              _ColorSwatchGrid(
                selected: _color,
                onSelected: (c) => setState(() => _color = c),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              // ── Icon picker ──
              Text(
                l10n.expensesCategoryIconLabel,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: colors.inkSoft,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              _IconPickerGrid(
                selected: _icon,
                onSelected: (name) => setState(() => _icon = name),
              ),
              const SizedBox(height: HoomiSpacing.xl),
              // ── Save button ──
              FilledButton(
                onPressed: _submitting ? null : () => _submit(l10n),
                child: _submitting
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: colors.accentInk,
                        ),
                      )
                    : Text(
                        _isEdit
                            ? l10n.expensesCategorySaveChanges
                            : l10n.expensesCategorySave,
                      ),
              ),
              const SizedBox(height: HoomiSpacing.xl2),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── _ColorSwatchGrid ─────────────────────────────────────────────────────────

class _ColorSwatchGrid extends StatelessWidget {
  const _ColorSwatchGrid({
    required this.selected,
    required this.onSelected,
  });

  final String selected;
  final void Function(String) onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: HoomiSpacing.xs,
      mainAxisSpacing: HoomiSpacing.xs,
      children: kCategoryColors.map((hex) {
        final isSelected = hex == selected;
        return Semantics(
          label: hex,
          selected: isSelected,
          button: true,
          child: GestureDetector(
            onTap: () => onSelected(hex),
            child: Container(
              width: 44,
              height: 44,
              margin: const EdgeInsets.all(HoomiSpacing.xs),
              decoration: BoxDecoration(
                color: _hexToColor(hex),
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? colors.accent : Colors.transparent,
                  width: 2.5,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: colors.accent.withValues(alpha: 0.3),
                          blurRadius: 4,
                        ),
                      ]
                    : [],
              ),
              child: isSelected
                  ? const Icon(Icons.check, color: Colors.white, size: 20)
                  : null,
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ─── _IconPickerGrid ──────────────────────────────────────────────────────────

class _IconPickerGrid extends StatelessWidget {
  const _IconPickerGrid({
    required this.selected,
    required this.onSelected,
  });

  final String selected;
  final void Function(String) onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return GridView.count(
      crossAxisCount: 5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: HoomiSpacing.sm,
      mainAxisSpacing: HoomiSpacing.sm,
      children: kCategoryIcons.map((iconName) {
        final isSelected = iconName == selected;
        return Semantics(
          label: iconName,
          selected: isSelected,
          button: true,
          child: GestureDetector(
            onTap: () => onSelected(iconName),
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: isSelected ? colors.accentSoft : colors.surfaceAlt,
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                border: Border.all(
                  color: isSelected ? colors.accent : Colors.transparent,
                  width: 1.5,
                ),
              ),
              child: Icon(
                _materialIconFromName(iconName),
                color: isSelected ? colors.accent : colors.inkSoft,
                size: 24,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
