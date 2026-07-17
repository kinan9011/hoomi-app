import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/quill_editor.dart';
import '../../../../features/food/models/food_models.dart';
import '../../../../features/recipes/data/recipes_repository.dart';
import '../../models/recipe_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class RecipeCreateForm extends ConsumerStatefulWidget {
  const RecipeCreateForm({super.key, required this.onSave, this.initial});

  final Future<void> Function(RecipeCreate create) onSave;
  final RecipeOut? initial;

  @override
  RecipeCreateFormState createState() => RecipeCreateFormState();
}

class RecipeCreateFormState extends ConsumerState<RecipeCreateForm> {
  final _formKey = GlobalKey<FormState>();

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

  // Quill delta JSON for instructions (required) and notes (optional).
  List<dynamic> _instructionsDelta = const [];
  List<dynamic> _notesDelta = const [];

  String? _categoryId;
  List<FoodCategoryOut> _categories = const [];
  bool _categoriesLoading = true;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final init = widget.initial;
    _nameCtrl = TextEditingController(text: init?.name ?? '');
    _descCtrl = TextEditingController(text: init?.description ?? '');
    _prepTimeCtrl = TextEditingController(
      text: init != null && init.prepTime > 0 ? '${init.prepTime}' : '',
    );
    _cookTimeCtrl = TextEditingController(
      text: init != null && init.cookTime > 0 ? '${init.cookTime}' : '',
    );
    _servingsCtrl = TextEditingController(
      text: init != null && init.servings > 0 ? '${init.servings}' : '',
    );
    _cuisineCtrl = TextEditingController(text: init?.cuisine ?? '');
    _caloriesCtrl = TextEditingController(
      text: init?.calories?.toString() ?? '',
    );
    _proteinCtrl = TextEditingController(
      text: init?.nutrition?.protein?.toString() ?? '',
    );
    _fatCtrl = TextEditingController(
      text: init?.nutrition?.fat?.toString() ?? '',
    );
    _carbsCtrl = TextEditingController(
      text: init?.nutrition?.carbs?.toString() ?? '',
    );
    _fiberCtrl = TextEditingController(
      text: init?.nutrition?.fiber?.toString() ?? '',
    );
    _sugarCtrl = TextEditingController(
      text: init?.nutrition?.sugar?.toString() ?? '',
    );
    _sodiumCtrl = TextEditingController(
      text: init?.nutrition?.sodium?.toString() ?? '',
    );

    _instructionsDelta = _decodeDelta(init?.instructions);
    _notesDelta = _decodeDelta(init?.notes);
    _categoryId = init?.category?.id;
    _loadCategories();
  }

  static List<dynamic> _decodeDelta(String? raw) {
    if (raw == null || raw.trim().isEmpty) return const [];
    try {
      final v = jsonDecode(raw);
      if (v is List) return v;
    } catch (_) {}
    return const [];
  }

  Future<void> _loadCategories() async {
    try {
      final repo = ref.read(recipesRepositoryProvider);
      final cats = await repo.fetchCategories();
      if (!mounted) return;
      setState(() {
        _categories = cats;
        _categoriesLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _categoriesLoading = false);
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
    _prepTimeCtrl.text = detail.prepTime > 0 ? '${detail.prepTime}' : '';
    _cookTimeCtrl.text = detail.cookTime > 0 ? '${detail.cookTime}' : '';
    _servingsCtrl.text = detail.servings > 0 ? '${detail.servings}' : '';
    _cuisineCtrl.text = detail.cuisine ?? '';
    _caloriesCtrl.text = detail.calories?.toString() ?? '';
    _proteinCtrl.text = detail.nutrition?.protein?.toString() ?? '';
    _fatCtrl.text = detail.nutrition?.fat?.toString() ?? '';
    _carbsCtrl.text = detail.nutrition?.carbs?.toString() ?? '';
    _fiberCtrl.text = detail.nutrition?.fiber?.toString() ?? '';
    _sugarCtrl.text = detail.nutrition?.sugar?.toString() ?? '';
    _sodiumCtrl.text = detail.nutrition?.sodium?.toString() ?? '';
    _instructionsDelta = _decodeDelta(detail.instructions);
    _notesDelta = _decodeDelta(detail.notes);
    setState(() => _categoryId = detail.category?.id);
  }

  Future<void> submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_isEdit && _instructionsDelta.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Instructions are required')),
      );
      return;
    }

    final servings = int.tryParse(_servingsCtrl.text);
    final prep = int.tryParse(_prepTimeCtrl.text);
    final cook = int.tryParse(_cookTimeCtrl.text);
    final calories = int.tryParse(_caloriesCtrl.text);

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
      description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      servings: servings,
      prepTime: prep,
      cookTime: cook,
      categoryId: _categoryId,
      cuisine: _cuisineCtrl.text.trim().isEmpty
          ? null
          : _cuisineCtrl.text.trim(),
      calories: calories,
      nutrition: nutrition,
      // ponytail: backend stores Quill delta JSON in what looks like a plain
      // text field. Vue stores Tiptap HTML here; Flutter stores Quill JSON.
      // Both are valid opaque strings from the backend's perspective.
      instructions: _instructionsDelta.isEmpty
          ? null
          : jsonEncode(_instructionsDelta),
      notes: _notesDelta.isEmpty ? null : jsonEncode(_notesDelta),
    );

    await widget.onSave(create);
  }

  NutritionInfo? _buildNutrition({
    required String protein,
    required String fat,
    required String carbs,
    required String fiber,
    required String sugar,
    required String sodium,
  }) {
    final p = num.tryParse(protein);
    final f = num.tryParse(fat);
    final c = num.tryParse(carbs);
    final fi = num.tryParse(fiber);
    final su = num.tryParse(sugar);
    final so = num.tryParse(sodium);
    if (p == null &&
        f == null &&
        c == null &&
        fi == null &&
        su == null &&
        so == null) {
      return null;
    }
    return NutritionInfo(
      protein: p,
      fat: f,
      carbs: c,
      fiber: fi,
      sugar: su,
      sodium: so,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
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
      child: ListView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        children: [
          TextFormField(
            controller: _nameCtrl,
            decoration: fieldDecoration.copyWith(
              labelText: l10n.recipeCreateFieldName,
            ),
            validator: (v) =>
                (v?.trim().isEmpty ?? true) ? l10n.recipeCreateRequired : null,
          ),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _descCtrl,
            decoration: fieldDecoration.copyWith(
              labelText: l10n.recipeCreateFieldDescription,
            ),
            maxLines: 3,
          ),
          const SizedBox(height: HoomiSpacing.md),
          _SectionTitle(text: l10n.recipeCreateFieldInstructions),
          const SizedBox(height: HoomiSpacing.xs),
          HoomiQuillEditor(
            initialDelta: _instructionsDelta,
            onChanged: (delta) => _instructionsDelta = delta,
            placeholder: l10n.recipeCreateFieldInstructionsHint,
            minHeight: 200,
          ),
          const SizedBox(height: HoomiSpacing.md),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _servingsCtrl,
                  decoration: fieldDecoration.copyWith(
                    labelText: l10n.recipeCreateFieldServings,
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextFormField(
                  controller: _prepTimeCtrl,
                  decoration: fieldDecoration.copyWith(
                    labelText: l10n.recipeCreateFieldPrep,
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextFormField(
                  controller: _cookTimeCtrl,
                  decoration: fieldDecoration.copyWith(
                    labelText: l10n.recipeCreateFieldCook,
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.md),
          _SectionTitle(text: 'Category'),
          const SizedBox(height: HoomiSpacing.xs),
          DropdownButtonFormField<String?>(
            initialValue: _categoryId,
            decoration: fieldDecoration,
            hint: Text(
              _categoriesLoading ? '…' : l10n.recipeListFilterCategoryAll,
            ),
            items: [
              DropdownMenuItem<String?>(value: null, child: Text('—')),
              for (final c in _categories)
                DropdownMenuItem<String?>(value: c.id, child: Text(c.name)),
            ],
            onChanged: (v) => setState(() => _categoryId = v),
          ),
          const SizedBox(height: HoomiSpacing.md),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _cuisineCtrl,
                  decoration: fieldDecoration.copyWith(
                    labelText: l10n.recipeCreateFieldCuisine,
                    hintText: l10n.recipeCreateFieldCuisineHint,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextFormField(
                  controller: _caloriesCtrl,
                  decoration: fieldDecoration.copyWith(
                    labelText: l10n.recipeCreateFieldCalories,
                    hintText: l10n.recipeCreateFieldCaloriesHint,
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.md),
          _SectionTitle(text: l10n.recipeCreateFieldNutrition),
          const SizedBox(height: HoomiSpacing.xs),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _proteinCtrl,
                  decoration: fieldDecoration.copyWith(
                    labelText: 'Protein (g)',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextFormField(
                  controller: _fatCtrl,
                  decoration: fieldDecoration.copyWith(labelText: 'Fat (g)'),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextFormField(
                  controller: _carbsCtrl,
                  decoration: fieldDecoration.copyWith(labelText: 'Carbs (g)'),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _fiberCtrl,
                  decoration: fieldDecoration.copyWith(labelText: 'Fiber (g)'),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextFormField(
                  controller: _sugarCtrl,
                  decoration: fieldDecoration.copyWith(labelText: 'Sugar (g)'),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextFormField(
                  controller: _sodiumCtrl,
                  decoration: fieldDecoration.copyWith(
                    labelText: 'Sodium (mg)',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.md),
          _SectionTitle(text: l10n.recipeCreateFieldNotes),
          const SizedBox(height: HoomiSpacing.xs),
          HoomiQuillEditor(
            initialDelta: _notesDelta,
            onChanged: (delta) => _notesDelta = delta,
            placeholder: l10n.recipeCreateFieldNotesHint,
            minHeight: 120,
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Text(
      text,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: colors.ink,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
