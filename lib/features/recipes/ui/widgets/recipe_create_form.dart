import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/quill_delta_codec.dart';
import '../../../../core/widgets/quill_editor.dart';
import '../../../../features/food/models/food_models.dart';
import '../../../../features/recipes/data/recipes_repository.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/recipe_models.dart';

class RecipeCreateForm extends ConsumerStatefulWidget {
  const RecipeCreateForm({super.key, required this.onSave, this.initial});

  final Future<void> Function(RecipeCreate create) onSave;
  final RecipeOut? initial;

  @override
  RecipeCreateFormState createState() => RecipeCreateFormState();
}

class RecipeCreateFormState extends ConsumerState<RecipeCreateForm> {
  final _formKey = GlobalKey<FormState>();
  final _instructionsKey = GlobalKey();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _prepTimeCtrl;
  late final TextEditingController _cookTimeCtrl;
  late final TextEditingController _servingsCtrl;
  late final TextEditingController _cuisineCtrl;
  late final TextEditingController _caloriesCtrl;
  late final TextEditingController _proteinCtrl;
  late final TextEditingController _fatCtrl;
  late final TextEditingController _carbsCtrl;
  late final TextEditingController _fiberCtrl;
  late final TextEditingController _sugarCtrl;
  late final TextEditingController _sodiumCtrl;

  List<dynamic> _instructionsDelta = const [];
  List<dynamic> _notesDelta = const [];

  String? _categoryId;
  String? _categoryName;
  List<FoodCategoryOut> _categories = const [];
  bool _categoriesLoading = true;
  bool _categoriesFailed = false;
  bool _instructionsInvalid = false;
  bool _submitting = false;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _nameCtrl = TextEditingController(text: initial?.name ?? '');
    _descCtrl = TextEditingController(text: initial?.description ?? '');
    _prepTimeCtrl = TextEditingController(
      text: initial != null && initial.prepTime > 0
          ? initial.prepTime.toString()
          : '',
    );
    _cookTimeCtrl = TextEditingController(
      text: initial != null && initial.cookTime > 0
          ? initial.cookTime.toString()
          : '',
    );
    _servingsCtrl = TextEditingController(
      text: initial != null && initial.servings > 0
          ? initial.servings.toString()
          : '',
    );
    _cuisineCtrl = TextEditingController(text: initial?.cuisine ?? '');
    _caloriesCtrl = TextEditingController(
      text: initial?.calories?.toString() ?? '',
    );
    _proteinCtrl = TextEditingController(
      text: initial?.nutrition?.protein?.toString() ?? '',
    );
    _fatCtrl = TextEditingController(
      text: initial?.nutrition?.fat?.toString() ?? '',
    );
    _carbsCtrl = TextEditingController(
      text: initial?.nutrition?.carbs?.toString() ?? '',
    );
    _fiberCtrl = TextEditingController(
      text: initial?.nutrition?.fiber?.toString() ?? '',
    );
    _sugarCtrl = TextEditingController(
      text: initial?.nutrition?.sugar?.toString() ?? '',
    );
    _sodiumCtrl = TextEditingController(
      text: initial?.nutrition?.sodium?.toString() ?? '',
    );

    _instructionsDelta = decodeQuillDelta(initial?.instructions);
    _notesDelta = decodeQuillDelta(initial?.notes);
    _categoryId = initial?.category?.id;
    _categoryName = initial?.category?.name;
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    if (!_categoriesLoading && !_categoriesFailed) return;
    setState(() {
      _categoriesLoading = true;
      _categoriesFailed = false;
    });
    try {
      final categories = await ref
          .read(recipesRepositoryProvider)
          .fetchCategories();
      if (!mounted) return;
      setState(() {
        _categories = categories;
        _categoriesLoading = false;
        _categoriesFailed = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _categoriesLoading = false;
        _categoriesFailed = true;
      });
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _prepTimeCtrl.dispose();
    _cookTimeCtrl.dispose();
    _servingsCtrl.dispose();
    _cuisineCtrl.dispose();
    _caloriesCtrl.dispose();
    _proteinCtrl.dispose();
    _fatCtrl.dispose();
    _carbsCtrl.dispose();
    _fiberCtrl.dispose();
    _sugarCtrl.dispose();
    _sodiumCtrl.dispose();
    super.dispose();
  }

  void prefill(RecipeOut detail) {
    _nameCtrl.text = detail.name;
    _descCtrl.text = detail.description;
    _prepTimeCtrl.text = detail.prepTime > 0 ? detail.prepTime.toString() : '';
    _cookTimeCtrl.text = detail.cookTime > 0 ? detail.cookTime.toString() : '';
    _servingsCtrl.text = detail.servings > 0 ? detail.servings.toString() : '';
    _cuisineCtrl.text = detail.cuisine ?? '';
    _caloriesCtrl.text = detail.calories?.toString() ?? '';
    _proteinCtrl.text = detail.nutrition?.protein?.toString() ?? '';
    _fatCtrl.text = detail.nutrition?.fat?.toString() ?? '';
    _carbsCtrl.text = detail.nutrition?.carbs?.toString() ?? '';
    _fiberCtrl.text = detail.nutrition?.fiber?.toString() ?? '';
    _sugarCtrl.text = detail.nutrition?.sugar?.toString() ?? '';
    _sodiumCtrl.text = detail.nutrition?.sodium?.toString() ?? '';
    _instructionsDelta = decodeQuillDelta(detail.instructions);
    _notesDelta = decodeQuillDelta(detail.notes);
    setState(() {
      _categoryId = detail.category?.id;
      _categoryName = detail.category?.name;
      _instructionsInvalid = false;
    });
  }

  num? _parseLocalizedNumber(String raw) {
    final value = raw.trim();
    if (value.isEmpty) return null;
    final localeName = Localizations.localeOf(context).toLanguageTag();
    try {
      return NumberFormat.decimalPattern(localeName).parse(value);
    } catch (_) {
      return num.tryParse(value.replaceAll(',', '.'));
    }
  }

  int? _parseLocalizedInteger(String raw) {
    final value = _parseLocalizedNumber(raw);
    if (value == null || value % 1 != 0) return null;
    return value.toInt();
  }

  String? _validateOptionalPositiveInteger(String? raw) {
    final value = raw?.trim() ?? '';
    if (value.isEmpty) return null;
    final parsed = _parseLocalizedInteger(value);
    if (parsed == null || parsed <= 0) {
      return AppLocalizations.of(
        context,
      )!.recipeCreateValidationPositiveWholeNumber;
    }
    return null;
  }

  String? _validateOptionalNonNegativeInteger(String? raw) {
    final value = raw?.trim() ?? '';
    if (value.isEmpty) return null;
    final parsed = _parseLocalizedInteger(value);
    if (parsed == null || parsed < 0) {
      return AppLocalizations.of(
        context,
      )!.recipeCreateValidationNonNegativeWholeNumber;
    }
    return null;
  }

  String? _validateOptionalNonNegativeNumber(String? raw) {
    final value = raw?.trim() ?? '';
    if (value.isEmpty) return null;
    final parsed = _parseLocalizedNumber(value);
    if (parsed == null || parsed < 0) {
      return AppLocalizations.of(
        context,
      )!.recipeCreateValidationNonNegativeNumber;
    }
    return null;
  }

  Future<void> submit() async {
    if (_submitting) return;
    FocusScope.of(context).unfocus();

    final formValid = _formKey.currentState?.validate() ?? false;
    final instructionsValid = _isEdit || _instructionsDelta.isNotEmpty;
    if (_instructionsInvalid == instructionsValid) {
      setState(() => _instructionsInvalid = !instructionsValid);
    }

    if (!formValid || !instructionsValid) {
      if (!instructionsValid && _instructionsKey.currentContext != null) {
        await Scrollable.ensureVisible(
          _instructionsKey.currentContext!,
          alignment: 0.15,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
        );
      }
      return;
    }

    final nutrition = _buildNutrition(
      protein: _proteinCtrl.text,
      fat: _fatCtrl.text,
      carbs: _carbsCtrl.text,
      fiber: _fiberCtrl.text,
      sugar: _sugarCtrl.text,
      sodium: _sodiumCtrl.text,
    );

    final create = RecipeCreate(
      name: _nameCtrl.text.trim(),
      description: _nullableTrimmed(_descCtrl.text),
      servings: _parseLocalizedInteger(_servingsCtrl.text),
      prepTime: _parseLocalizedInteger(_prepTimeCtrl.text),
      cookTime: _parseLocalizedInteger(_cookTimeCtrl.text),
      categoryId: _categoryId,
      cuisine: _nullableTrimmed(_cuisineCtrl.text),
      calories: _parseLocalizedInteger(_caloriesCtrl.text),
      nutrition: nutrition,
      instructions: _instructionsDelta.isEmpty
          ? null
          : jsonEncode(_instructionsDelta),
      notes: _notesDelta.isEmpty ? null : jsonEncode(_notesDelta),
    );

    setState(() => _submitting = true);
    try {
      await widget.onSave(create);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  String? _nullableTrimmed(String raw) {
    final value = raw.trim();
    return value.isEmpty ? null : value;
  }

  NutritionInfo? _buildNutrition({
    required String protein,
    required String fat,
    required String carbs,
    required String fiber,
    required String sugar,
    required String sodium,
  }) {
    final proteinValue = _parseLocalizedNumber(protein);
    final fatValue = _parseLocalizedNumber(fat);
    final carbsValue = _parseLocalizedNumber(carbs);
    final fiberValue = _parseLocalizedNumber(fiber);
    final sugarValue = _parseLocalizedNumber(sugar);
    final sodiumValue = _parseLocalizedNumber(sodium);
    if (proteinValue == null &&
        fatValue == null &&
        carbsValue == null &&
        fiberValue == null &&
        sugarValue == null &&
        sodiumValue == null) {
      return null;
    }
    return NutritionInfo(
      protein: proteinValue,
      fat: fatValue,
      carbs: carbsValue,
      fiber: fiberValue,
      sugar: sugarValue,
      sodium: sodiumValue,
    );
  }

  List<DropdownMenuItem<String?>> _categoryItems(AppLocalizations l10n) {
    final items = <DropdownMenuItem<String?>>[
      DropdownMenuItem<String?>(
        value: null,
        child: Text(l10n.recipeCreateCategoryNone),
      ),
    ];
    final hasCurrent =
        _categoryId == null ||
        _categories.any((item) => item.id == _categoryId);
    if (!hasCurrent) {
      items.add(
        DropdownMenuItem<String?>(
          value: _categoryId,
          child: Text(
            _categoryName ?? l10n.recipeCreateCategoryUnavailable,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      );
    }
    items.addAll(
      _categories.map(
        (category) => DropdownMenuItem<String?>(
          value: category.id,
          child: Text(category.name, overflow: TextOverflow.ellipsis),
        ),
      ),
    );
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final fieldDecoration = InputDecoration(
      filled: true,
      fillColor: colors.surfaceAlt,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        borderSide: BorderSide.none,
      ),
    );

    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: IgnorePointer(
        ignoring: _submitting,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _FormSection(
              title: l10n.recipeCreateSectionBasics,
              description: l10n.recipeCreateSectionBasicsBody,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameCtrl,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeCreateFieldName,
                    ),
                    validator: (value) => value?.trim().isEmpty ?? true
                        ? l10n.recipeCreateRequired
                        : null,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    controller: _descCtrl,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeCreateFieldDescription,
                      alignLabelWithHint: true,
                    ),
                    maxLines: 4,
                    textInputAction: TextInputAction.newline,
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  Column(
                    key: _instructionsKey,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _FieldLabel(
                        text: l10n.recipeCreateFieldInstructions,
                        requiredField: !_isEdit,
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      HoomiQuillEditor(
                        initialDelta: _instructionsDelta,
                        onChanged: (delta) {
                          _instructionsDelta = delta;
                          if (_instructionsInvalid && delta.isNotEmpty) {
                            setState(() => _instructionsInvalid = false);
                          }
                        },
                        placeholder: l10n.recipeCreateFieldInstructionsHint,
                        minHeight: 180,
                      ),
                      if (_instructionsInvalid)
                        Padding(
                          padding: const EdgeInsetsDirectional.only(
                            start: HoomiSpacing.sm,
                            top: HoomiSpacing.xs,
                          ),
                          child: Text(
                            l10n.recipeCreateInstructionsRequired,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.danger,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            _FormSection(
              title: l10n.recipeCreateSectionTiming,
              description: l10n.recipeCreateSectionTimingBody,
              child: _ResponsiveFieldGrid(
                maxColumns: 3,
                children: [
                  TextFormField(
                    controller: _servingsCtrl,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeCreateFieldServings,
                    ),
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    validator: _validateOptionalPositiveInteger,
                  ),
                  TextFormField(
                    controller: _prepTimeCtrl,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeCreateFieldPrep,
                    ),
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    validator: _validateOptionalNonNegativeInteger,
                  ),
                  TextFormField(
                    controller: _cookTimeCtrl,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeCreateFieldCook,
                    ),
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    validator: _validateOptionalNonNegativeInteger,
                  ),
                ],
              ),
            ),
            _FormSection(
              title: l10n.recipeCreateSectionClassification,
              description: l10n.recipeCreateSectionClassificationBody,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DropdownButtonFormField<String?>(
                    key: ValueKey('recipe-category-$_categoryId'),
                    initialValue: _categoryId,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeCreateFieldCategory,
                      suffixIcon: _categoriesLoading
                          ? const Padding(
                              padding: EdgeInsets.all(HoomiSpacing.sm),
                              child: SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                          : null,
                    ),
                    items: _categoryItems(l10n),
                    onChanged: _categoriesLoading
                        ? null
                        : (value) {
                            setState(() {
                              _categoryId = value;
                              _categoryName = null;
                              for (final item in _categories) {
                                if (item.id == value) {
                                  _categoryName = item.name;
                                  break;
                                }
                              }
                            });
                          },
                  ),
                  if (_categoriesFailed)
                    Padding(
                      padding: const EdgeInsets.only(top: HoomiSpacing.xs),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Text(
                              l10n.recipeCreateCategoryLoadFailed,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.danger,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: _loadCategories,
                            child: Text(l10n.recipeDetailRetry),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: HoomiSpacing.md),
                  _ResponsiveFieldGrid(
                    maxColumns: 2,
                    children: [
                      TextFormField(
                        controller: _cuisineCtrl,
                        decoration: fieldDecoration.copyWith(
                          labelText: l10n.recipeCreateFieldCuisine,
                          hintText: l10n.recipeCreateFieldCuisineHint,
                        ),
                        textInputAction: TextInputAction.next,
                      ),
                      TextFormField(
                        controller: _caloriesCtrl,
                        decoration: fieldDecoration.copyWith(
                          labelText: l10n.recipeCreateFieldCalories,
                          hintText: l10n.recipeCreateFieldCaloriesHint,
                        ),
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        validator: _validateOptionalNonNegativeInteger,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _FormSection(
              title: l10n.recipeCreateFieldNutrition,
              description: l10n.recipeCreateSectionNutritionBody,
              child: _ResponsiveFieldGrid(
                maxColumns: 3,
                minFieldWidth: 180,
                children: [
                  TextFormField(
                    controller: _proteinCtrl,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeDetailProtein,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.next,
                    validator: _validateOptionalNonNegativeNumber,
                  ),
                  TextFormField(
                    controller: _fatCtrl,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeDetailFat,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.next,
                    validator: _validateOptionalNonNegativeNumber,
                  ),
                  TextFormField(
                    controller: _carbsCtrl,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeDetailCarbs,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.next,
                    validator: _validateOptionalNonNegativeNumber,
                  ),
                  TextFormField(
                    controller: _fiberCtrl,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeDetailFiber,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.next,
                    validator: _validateOptionalNonNegativeNumber,
                  ),
                  TextFormField(
                    controller: _sugarCtrl,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeDetailSugar,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.next,
                    validator: _validateOptionalNonNegativeNumber,
                  ),
                  TextFormField(
                    controller: _sodiumCtrl,
                    decoration: fieldDecoration.copyWith(
                      labelText: l10n.recipeDetailSodium,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    textInputAction: TextInputAction.done,
                    validator: _validateOptionalNonNegativeNumber,
                  ),
                ],
              ),
            ),
            _FormSection(
              title: l10n.recipeCreateFieldNotes,
              description: l10n.recipeCreateSectionNotesBody,
              showDivider: false,
              child: HoomiQuillEditor(
                initialDelta: _notesDelta,
                onChanged: (delta) => _notesDelta = delta,
                placeholder: l10n.recipeCreateFieldNotesHint,
                minHeight: 120,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormSection extends StatelessWidget {
  const _FormSection({
    required this.title,
    required this.description,
    required this.child,
    this.showDivider = true,
  });

  final String title;
  final String description;
  final Widget child;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            description,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          child,
          if (showDivider) ...[
            const SizedBox(height: HoomiSpacing.xl),
            Divider(color: colors.hairlineSoft, height: 1),
          ],
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.text, this.requiredField = false});

  final String text;
  final bool requiredField;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return Row(
      children: [
        Flexible(
          child: Text(
            text,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (requiredField) ...[
          const SizedBox(width: HoomiSpacing.xs),
          Text(
            '*',
            semanticsLabel: AppLocalizations.of(
              context,
            )!.recipeCreateRequiredFieldSemantics,
            style: theme.textTheme.titleSmall?.copyWith(color: colors.danger),
          ),
        ],
      ],
    );
  }
}

class _ResponsiveFieldGrid extends StatelessWidget {
  const _ResponsiveFieldGrid({
    required this.children,
    required this.maxColumns,
    this.minFieldWidth = 200,
  });

  final List<Widget> children;
  final int maxColumns;
  final double minFieldWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textScale = MediaQuery.textScalerOf(context).scale(1);
        final scaledMinimum =
            minFieldWidth * textScale.clamp(1.0, 1.5).toDouble();
        final possibleColumns =
            ((constraints.maxWidth + HoomiSpacing.sm) /
                    (scaledMinimum + HoomiSpacing.sm))
                .floor();
        final columns = possibleColumns.clamp(1, maxColumns).toInt();
        final itemWidth =
            (constraints.maxWidth - HoomiSpacing.sm * (columns - 1)) / columns;
        return Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.md,
          children: [
            for (final child in children)
              SizedBox(width: itemWidth, child: child),
          ],
        );
      },
    );
  }
}
