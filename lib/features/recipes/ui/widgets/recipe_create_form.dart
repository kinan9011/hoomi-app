import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/quill_delta_codec.dart';
import '../../../../core/widgets/quill_editor.dart';
import '../../../../features/food/models/food_models.dart';
import '../../../../features/recipes/data/recipes_repository.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/recipe_models.dart';
import 'recipe_form_kit.dart';

/// Recipe fields shared by the create and edit screens.
///
/// The parent owns the save button and calls [RecipeCreateFormState.submit].
/// [onDirtyChanged] reports whether the form differs from its initial values
/// so the parent can guard navigation with a discard prompt.
class RecipeCreateForm extends ConsumerStatefulWidget {
  const RecipeCreateForm({
    super.key,
    required this.onSave,
    this.initial,
    this.onDirtyChanged,
  });

  final Future<void> Function(RecipeCreate create) onSave;
  final RecipeOut? initial;
  final ValueChanged<bool>? onDirtyChanged;

  @override
  RecipeCreateFormState createState() => RecipeCreateFormState();
}

class RecipeCreateFormState extends ConsumerState<RecipeCreateForm> {
  final _formKey = GlobalKey<FormState>();
  final _nutritionExpansion = ExpansibleController();
  final _notesExpansion = ExpansibleController();

  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _prepTimeCtrl = TextEditingController();
  final _cookTimeCtrl = TextEditingController();
  final _servingsCtrl = TextEditingController();
  final _cuisineCtrl = TextEditingController();
  final _caloriesCtrl = TextEditingController();
  final _proteinCtrl = TextEditingController();
  final _fatCtrl = TextEditingController();
  final _carbsCtrl = TextEditingController();
  final _fiberCtrl = TextEditingController();
  final _sugarCtrl = TextEditingController();
  final _sodiumCtrl = TextEditingController();

  /// Validated fields in visual order, used to scroll to the first error.
  final _nameField = GlobalKey<FormFieldState<String>>();
  final _servingsField = GlobalKey<FormFieldState<String>>();
  final _prepField = GlobalKey<FormFieldState<String>>();
  final _cookField = GlobalKey<FormFieldState<String>>();
  final _caloriesField = GlobalKey<FormFieldState<String>>();
  final _nutrientFields = List.generate(
    6,
    (_) => GlobalKey<FormFieldState<String>>(),
  );

  List<TextEditingController> get _textControllers => [
    _nameCtrl,
    _descCtrl,
    _prepTimeCtrl,
    _cookTimeCtrl,
    _servingsCtrl,
    _cuisineCtrl,
    _caloriesCtrl,
    _proteinCtrl,
    _fatCtrl,
    _carbsCtrl,
    _fiberCtrl,
    _sugarCtrl,
    _sodiumCtrl,
  ];

  List<dynamic> _instructionsDelta = const [];
  List<dynamic> _notesDelta = const [];
  bool _instructionsTouched = false;
  bool _notesTouched = false;

  String? _categoryId;
  String? _categoryName;
  List<FoodCategoryOut> _categories = const [];
  bool _categoriesLoading = true;
  bool _categoriesFailed = false;
  bool _submitting = false;

  bool _initialized = false;
  List<String> _initialTexts = const [];
  String? _initialCategoryId;
  bool _lastDirty = false;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _instructionsDelta = decodeQuillDelta(initial?.instructions);
    _notesDelta = decodeQuillDelta(initial?.notes);
    _categoryId = initial?.category?.id;
    _categoryName = initial?.category?.name;
    _initialCategoryId = _categoryId;
    for (final controller in _textControllers) {
      controller.addListener(_notifyDirty);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _loadCategories();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _prefill(widget.initial, Localizations.localeOf(context));
    _initialized = true;
  }

  void _prefill(RecipeOut? initial, Locale locale) {
    String positive(num? value) =>
        value != null && value > 0 ? formatRecipeNumber(value, locale) : '';
    String any(num? value) => formatRecipeNumber(value, locale);

    _nameCtrl.text = initial?.name ?? '';
    _descCtrl.text = initial?.description ?? '';
    _prepTimeCtrl.text = positive(initial?.prepTime);
    _cookTimeCtrl.text = positive(initial?.cookTime);
    _servingsCtrl.text = initial == null
        ? '${RecipesRepository.defaultServings}'
        : positive(initial.servings);
    _cuisineCtrl.text = initial?.cuisine ?? '';
    _caloriesCtrl.text = any(initial?.calories);
    final nutrition = initial?.nutrition;
    _proteinCtrl.text = any(nutrition?.protein);
    _fatCtrl.text = any(nutrition?.fat);
    _carbsCtrl.text = any(nutrition?.carbs);
    _fiberCtrl.text = any(nutrition?.fiber);
    _sugarCtrl.text = any(nutrition?.sugar);
    _sodiumCtrl.text = any(nutrition?.sodium);
    _initialTexts = [for (final c in _textControllers) c.text];
  }

  Future<void> _loadCategories() async {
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
    for (final controller in _textControllers) {
      controller.dispose();
    }
    _nutritionExpansion.dispose();
    _notesExpansion.dispose();
    super.dispose();
  }

  /// Whether any field differs from the values the form opened with.
  bool get isDirty {
    if (!_initialized) return false;
    final controllers = _textControllers;
    for (var i = 0; i < controllers.length; i++) {
      if (controllers[i].text.trim() != _initialTexts[i].trim()) return true;
    }
    return _categoryId != _initialCategoryId ||
        _instructionsTouched ||
        _notesTouched;
  }

  void _notifyDirty() {
    final dirty = isDirty;
    if (dirty == _lastDirty) return;
    _lastDirty = dirty;
    widget.onDirtyChanged?.call(dirty);
  }

  Locale get _locale => Localizations.localeOf(context);

  String? _validateName(String? raw) {
    final l10n = AppLocalizations.of(context)!;
    final value = raw?.trim() ?? '';
    if (value.isEmpty) return l10n.recipeCreateRequired;
    if (value.length > recipeNameMaxLength) {
      return l10n.recipeFormTooLong(recipeNameMaxLength);
    }
    return null;
  }

  String? _validateOptionalPositiveInteger(String? raw) {
    final value = raw?.trim() ?? '';
    if (value.isEmpty) return null;
    final parsed = parseRecipeInteger(value, _locale);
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
    final parsed = parseRecipeInteger(value, _locale);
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
    final parsed = parseRecipeNumber(value, _locale);
    if (parsed == null || parsed < 0) {
      return AppLocalizations.of(
        context,
      )!.recipeCreateValidationNonNegativeNumber;
    }
    return null;
  }

  /// Validates and, when valid, hands the payload to [RecipeCreateForm.onSave].
  /// Returns `false` when validation failed (the first error is scrolled
  /// into view).
  Future<bool> submit() async {
    if (_submitting) return false;
    FocusScope.of(context).unfocus();

    if (!(_formKey.currentState?.validate() ?? false)) {
      await _revealFirstError();
      return false;
    }

    final create = buildPayload();
    setState(() => _submitting = true);
    try {
      await widget.onSave(create);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
    return true;
  }

  Future<void> _revealFirstError() async {
    final nutrientKeys = [_caloriesField, ..._nutrientFields];
    final ordered = [
      _nameField,
      _servingsField,
      _prepField,
      _cookField,
      ...nutrientKeys,
    ];
    for (final key in ordered) {
      final state = key.currentState;
      if (state == null || !state.hasError) continue;
      if (nutrientKeys.contains(key) && !_nutritionExpansion.isExpanded) {
        _nutritionExpansion.expand();
        await Future<void>.delayed(const Duration(milliseconds: 220));
      }
      final fieldContext = key.currentContext;
      if (fieldContext != null && fieldContext.mounted) {
        await Scrollable.ensureVisible(
          fieldContext,
          alignment: 0.2,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
        );
      }
      return;
    }
  }

  /// The payload for the current field values. Visible for tests.
  @visibleForTesting
  RecipeCreate buildPayload() {
    final initial = widget.initial;
    return RecipeCreate(
      name: _nameCtrl.text.trim(),
      description: _nullableTrimmed(_descCtrl.text),
      servings: parseRecipeInteger(_servingsCtrl.text, _locale),
      prepTime: parseRecipeInteger(_prepTimeCtrl.text, _locale),
      cookTime: parseRecipeInteger(_cookTimeCtrl.text, _locale),
      categoryId: _categoryId,
      cuisine: _nullableTrimmed(_cuisineCtrl.text),
      calories: parseRecipeInteger(_caloriesCtrl.text, _locale),
      nutrition: _buildNutrition(),
      // Untouched rich text goes back exactly as loaded: re-encoding web
      // (Tiptap HTML) content as Quill JSON would change its format.
      instructions: !_instructionsTouched && initial != null
          ? _nullableTrimmed(initial.instructions)
          : _encodeDelta(_instructionsDelta),
      notes: !_notesTouched && initial != null
          ? _nullableTrimmed(initial.notes ?? '')
          : _encodeDelta(_notesDelta),
    );
  }

  String? _encodeDelta(List<dynamic> delta) =>
      isQuillDeltaBlank(delta) ? null : jsonEncode(delta);

  String? _nullableTrimmed(String raw) {
    final value = raw.trim();
    return value.isEmpty ? null : value;
  }

  NutritionInfo? _buildNutrition() {
    num? parse(TextEditingController c) => parseRecipeNumber(c.text, _locale);
    final protein = parse(_proteinCtrl);
    final fat = parse(_fatCtrl);
    final carbs = parse(_carbsCtrl);
    final fiber = parse(_fiberCtrl);
    final sugar = parse(_sugarCtrl);
    final sodium = parse(_sodiumCtrl);
    if ([protein, fat, carbs, fiber, sugar, sodium].every((v) => v == null)) {
      return null;
    }
    return NutritionInfo(
      protein: protein,
      fat: fat,
      carbs: carbs,
      fiber: fiber,
      sugar: sugar,
      sodium: sodium,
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

  Widget _numberField({
    required GlobalKey<FormFieldState<String>> fieldKey,
    required TextEditingController controller,
    required String label,
    required FormFieldValidator<String> validator,
    bool decimal = false,
    String? suffix,
    String? hint,
    TextInputAction action = TextInputAction.next,
  }) {
    return TextFormField(
      key: fieldKey,
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        suffixText: suffix,
      ),
      keyboardType: decimal
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.number,
      inputFormatters: decimal
          ? recipeQuantityFormatters()
          : recipeIntegerFormatters(),
      textInputAction: action,
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final hasNutrition =
        _caloriesCtrl.text.isNotEmpty ||
        [
          _proteinCtrl,
          _fatCtrl,
          _carbsCtrl,
          _fiberCtrl,
          _sugarCtrl,
          _sodiumCtrl,
        ].any((c) => c.text.isNotEmpty);
    final hasNotes = !isQuillDeltaBlank(_notesDelta);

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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    key: _nameField,
                    controller: _nameCtrl,
                    autofocus: !_isEdit,
                    decoration: InputDecoration(
                      label: Text.rich(
                        TextSpan(
                          text: l10n.recipeCreateFieldName,
                          children: [
                            TextSpan(
                              text: ' *',
                              semanticsLabel:
                                  ', ${l10n.recipeCreateRequiredFieldSemantics}',
                              style: TextStyle(color: colors.danger),
                            ),
                          ],
                        ),
                      ),
                      hintText: l10n.recipeFormNameHint,
                    ),
                    textCapitalization: TextCapitalization.sentences,
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(recipeNameMaxLength),
                    ],
                    validator: _validateName,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    controller: _descCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.recipeCreateFieldDescription,
                      alignLabelWithHint: true,
                    ),
                    minLines: 2,
                    maxLines: 5,
                    maxLength: recipeDescriptionMaxLength,
                    buildCounter:
                        (
                          context, {
                          required currentLength,
                          required isFocused,
                          required maxLength,
                        }) => currentLength > recipeDescriptionMaxLength - 100
                        ? Text('$currentLength/$maxLength')
                        : null,
                    keyboardType: TextInputType.multiline,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.newline,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  _ResponsiveFieldGrid(
                    maxColumns: 2,
                    children: [
                      DropdownButtonFormField<String?>(
                        key: ValueKey('recipe-category-$_categoryId'),
                        initialValue: _categoryId,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: l10n.recipeCreateFieldCategory,
                          suffixIcon: _categoriesLoading
                              ? Padding(
                                  padding: const EdgeInsets.all(
                                    HoomiSpacing.sm,
                                  ),
                                  child: SizedBox.square(
                                    dimension: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      semanticsLabel:
                                          l10n.recipeCreateCategoryLoading,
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
                                _notifyDirty();
                              },
                      ),
                      TextFormField(
                        controller: _cuisineCtrl,
                        decoration: InputDecoration(
                          labelText: l10n.recipeCreateFieldCuisine,
                          hintText: l10n.recipeCreateFieldCuisineHint,
                        ),
                        textCapitalization: TextCapitalization.words,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(recipeNameMaxLength),
                        ],
                        textInputAction: TextInputAction.next,
                      ),
                    ],
                  ),
                  if (_categoriesFailed)
                    Padding(
                      padding: const EdgeInsets.only(top: HoomiSpacing.xs),
                      child: Row(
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
                ],
              ),
            ),
            _FormSection(
              title: l10n.recipeCreateSectionTiming,
              child: _ResponsiveFieldGrid(
                maxColumns: 3,
                minFieldWidth: 160,
                children: [
                  _numberField(
                    fieldKey: _servingsField,
                    controller: _servingsCtrl,
                    label: l10n.recipeCreateFieldServings,
                    validator: _validateOptionalPositiveInteger,
                  ),
                  _numberField(
                    fieldKey: _prepField,
                    controller: _prepTimeCtrl,
                    label: l10n.recipeCreateFieldPrep,
                    validator: _validateOptionalNonNegativeInteger,
                  ),
                  _numberField(
                    fieldKey: _cookField,
                    controller: _cookTimeCtrl,
                    label: l10n.recipeCreateFieldCook,
                    validator: _validateOptionalNonNegativeInteger,
                    action: TextInputAction.done,
                  ),
                ],
              ),
            ),
            _FormSection(
              title: l10n.recipeCreateFieldInstructions,
              description: l10n.recipeFormInstructionsHelp,
              child: HoomiQuillEditor(
                initialDelta: _instructionsDelta,
                onChanged: (delta) {
                  _instructionsDelta = delta;
                  _instructionsTouched = true;
                  _notifyDirty();
                },
                placeholder: l10n.recipeCreateFieldInstructionsHint,
                minHeight: 160,
              ),
            ),
            _CollapsibleSection(
              controller: _nutritionExpansion,
              title: l10n.recipeCreateFieldNutrition,
              subtitle: l10n.recipeCreateSectionNutritionBody,
              initiallyExpanded: hasNutrition,
              child: _ResponsiveFieldGrid(
                maxColumns: 3,
                minFieldWidth: 150,
                children: [
                  _numberField(
                    fieldKey: _caloriesField,
                    controller: _caloriesCtrl,
                    label: l10n.recipeCreateFieldCalories,
                    hint: l10n.recipeCreateFieldCaloriesHint,
                    validator: _validateOptionalNonNegativeInteger,
                  ),
                  for (final (index, controller, label) in [
                    (0, _proteinCtrl, l10n.recipeCreateFieldProtein),
                    (1, _fatCtrl, l10n.recipeCreateFieldFat),
                    (2, _carbsCtrl, l10n.recipeCreateFieldCarbs),
                    (3, _fiberCtrl, l10n.recipeCreateFieldFiber),
                    (4, _sugarCtrl, l10n.recipeCreateFieldSugar),
                    (5, _sodiumCtrl, l10n.recipeCreateFieldSodium),
                  ])
                    _numberField(
                      fieldKey: _nutrientFields[index],
                      controller: controller,
                      label: label,
                      decimal: true,
                      validator: _validateOptionalNonNegativeNumber,
                      action: index == 5
                          ? TextInputAction.done
                          : TextInputAction.next,
                    ),
                ],
              ),
            ),
            _CollapsibleSection(
              controller: _notesExpansion,
              title: l10n.recipeCreateFieldNotes,
              subtitle: l10n.recipeCreateSectionNotesBody,
              initiallyExpanded: hasNotes,
              showDivider: false,
              child: HoomiQuillEditor(
                initialDelta: _notesDelta,
                onChanged: (delta) {
                  _notesDelta = delta;
                  _notesTouched = true;
                  _notifyDirty();
                },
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
    required this.child,
    this.description,
  });

  final String title;
  final String? description;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (description != null) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              description!,
              style: theme.textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            ),
          ],
          const SizedBox(height: HoomiSpacing.md),
          child,
          const SizedBox(height: HoomiSpacing.lg),
          Divider(color: colors.hairlineSoft, height: 1),
        ],
      ),
    );
  }
}

class _CollapsibleSection extends StatelessWidget {
  const _CollapsibleSection({
    required this.controller,
    required this.title,
    required this.subtitle,
    required this.child,
    required this.initiallyExpanded,
    this.showDivider = true,
  });

  final ExpansibleController controller;
  final String title;
  final String subtitle;
  final Widget child;
  final bool initiallyExpanded;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
      child: Column(
        children: [
          Theme(
            data: theme.copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              controller: controller,
              initiallyExpanded: initiallyExpanded,
              // Keep the fields alive while collapsed so typed values are
              // still validated on save.
              maintainState: true,
              tilePadding: EdgeInsets.zero,
              childrenPadding: const EdgeInsets.only(
                top: HoomiSpacing.xs,
                bottom: HoomiSpacing.md,
              ),
              expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
              title: Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.inkSoft,
                ),
              ),
              children: [child],
            ),
          ),
          if (showDivider) Divider(color: colors.hairlineSoft, height: 1),
        ],
      ),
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
            minFieldWidth * textScale.clamp(1.0, 2.0).toDouble();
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
