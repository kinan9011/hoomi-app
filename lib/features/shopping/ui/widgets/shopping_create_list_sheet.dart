import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_lists_controller.dart';
import '../../data/shopping_repository.dart';
import '../../models/shopping_models.dart';
import 'shopping_list_store_color_fields.dart';
import 'shopping_ui_helpers.dart';

final _shoppingTemplatesProvider =
    FutureProvider.autoDispose<List<ShoppingListOut>>((ref) async {
      final lists = await ref
          .read(shoppingRepositoryProvider)
          .fetchLists(const ShoppingListQuery(isTemplate: true));
      return lists.where((list) => list.isTemplate).toList(growable: false);
    });

class ShoppingCreateListSheet extends ConsumerStatefulWidget {
  const ShoppingCreateListSheet({super.key, this.fromTemplate});

  final ShoppingListOut? fromTemplate;

  @override
  ConsumerState<ShoppingCreateListSheet> createState() =>
      _ShoppingCreateListSheetState();
}

class _ShoppingCreateListSheetState
    extends ConsumerState<ShoppingCreateListSheet> {
  // Backend caps name at 255 and description at 1000 UTF-8 bytes.
  static const _nameMaxLength = 100;
  static const _descriptionMaxLength = 400;

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _budgetController;
  late final FocusNode _descriptionFocus;
  late final FocusNode _budgetFocus;

  bool _fromTemplate = false;
  bool _submitting = false;
  String? _selectedTemplateId;
  String? _selectedDefaultCategory;
  String _storeId = '';
  String _color = '';

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _descriptionController = TextEditingController();
    _budgetController = TextEditingController();
    _descriptionFocus = FocusNode();
    _budgetFocus = FocusNode();
    _fromTemplate = widget.fromTemplate != null;
    _selectedTemplateId = widget.fromTemplate?.id;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _budgetController.dispose();
    _descriptionFocus.dispose();
    _budgetFocus.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    // The keyboard "done" action bypasses the disabled button, so guard here.
    if (_submitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    final name = _nameController.text.trim();
    final description = _descriptionController.text.trim();
    final budgetText = _budgetController.text.trim();
    final budget = budgetText.isEmpty
        ? 0
        : parseShoppingMajorAmountToMinorUnits(
            budgetText,
            Localizations.localeOf(context),
          )!;
    final templateId = _fromTemplate ? _selectedTemplateId : null;
    // No template to pick (none saved, still loading, or failed): the sheet
    // already explains why, so don't fall back to creating an empty list.
    if (_fromTemplate && templateId == null) return;

    setState(() => _submitting = true);
    // POST /lists with sourceTemplateId only links the template; the
    // from-template endpoint is the one that copies its items.
    final created = templateId == null
        ? await controller.createList(
            ShoppingListCreate(
              name: name,
              description: description,
              budget: budget,
              defaultCategory: _selectedDefaultCategory ?? '',
              storeId: _storeId.isEmpty ? null : _storeId,
              color: _color.isEmpty ? null : _color,
            ),
          )
        : await controller.createFromTemplate(
            templateId,
            name: name.isEmpty ? null : name,
            description: description.isEmpty ? null : description,
            defaultCategory: _selectedDefaultCategory,
            budget: budget > 0 ? budget : null,
            storeId: _storeId.isEmpty ? null : _storeId,
            color: _color.isEmpty ? null : _color,
          );

    // The messenger outlives the sheet, so report the outcome even if the
    // sheet was dismissed mid-request.
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            created == null
                ? l10n.shoppingListCreateFailure
                : l10n.shoppingListCreated,
          ),
        ),
      );
    if (!mounted) return;
    if (created == null) {
      setState(() => _submitting = false);
      return;
    }
    navigator.pop(created);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isSubmitting = _submitting;
    final templates = ref.watch(_shoppingTemplatesProvider);

    return PopScope(
      canPop: !isSubmitting,
      child: SafeArea(
        child: Align(
          alignment: AlignmentDirectional.bottomCenter,
          child: ConstrainedBox(
            constraints: shoppingModalConstraints(context),
            child: SingleChildScrollView(
              padding: EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.lg,
                HoomiSpacing.sm,
                HoomiSpacing.lg,
                MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.shoppingCreateListTitle,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      l10n.shoppingCreateListSubtitle,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.lg),
                    TextFormField(
                      controller: _nameController,
                      autofocus: true,
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (_) => _descriptionFocus.requestFocus(),
                      enabled: !isSubmitting,
                      maxLength: _nameMaxLength,
                      decoration: InputDecoration(
                        labelText: l10n.shoppingListNameLabel,
                        hintText: l10n.shoppingListNameHint,
                        helperText: _fromTemplate
                            ? l10n.shoppingListNameFromTemplateHelper
                            : null,
                        counterText: '',
                      ),
                      validator: (value) =>
                          !_fromTemplate &&
                              (value == null || value.trim().isEmpty)
                          ? l10n.shoppingListNameRequired
                          : null,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _descriptionController,
                      focusNode: _descriptionFocus,
                      enabled: !isSubmitting,
                      maxLength: _descriptionMaxLength,
                      minLines: 2,
                      maxLines: 4,
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (_) => _budgetFocus.requestFocus(),
                      decoration: InputDecoration(
                        labelText: l10n.shoppingDescriptionOptionalLabel,
                        hintText: l10n.shoppingDescriptionHint,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedDefaultCategory ?? '',
                      decoration: InputDecoration(
                        labelText: l10n.shoppingDefaultCategoryLabel,
                      ),
                      items: [
                        DropdownMenuItem<String>(
                          value: '',
                          child: Text(l10n.shoppingCategoryMixed),
                        ),
                        DropdownMenuItem<String>(
                          value: 'food',
                          child: Text(l10n.shoppingCategoryFood),
                        ),
                        DropdownMenuItem<String>(
                          value: 'supplies',
                          child: Text(l10n.shoppingCategorySupplies),
                        ),
                      ],
                      onChanged: isSubmitting
                          ? null
                          : (value) {
                              setState(() {
                                _selectedDefaultCategory =
                                    value == null || value.isEmpty
                                    ? null
                                    : value;
                              });
                            },
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    ShoppingListStoreColorFields(
                      storeId: _storeId,
                      color: _color,
                      enabled: !isSubmitting,
                      onStoreChanged: (v) => setState(() => _storeId = v),
                      onColorChanged: (v) => setState(() => _color = v),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _budgetController,
                      focusNode: _budgetFocus,
                      enabled: !isSubmitting,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _submit(),
                      decoration: InputDecoration(
                        labelText: l10n.shoppingBudgetOptionalLabel,
                        helperText: l10n.shoppingMoneyInputHelper,
                      ),
                      validator: (value) {
                        final raw = value?.trim() ?? '';
                        if (raw.isEmpty) return null;
                        final parsed = parseShoppingMajorAmountToMinorUnits(
                          raw,
                          Localizations.localeOf(context),
                        );
                        if (parsed == null) return l10n.shoppingBudgetInvalid;
                        if (parsed < 0) return l10n.shoppingBudgetNonNegative;
                        return null;
                      },
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    SwitchListTile.adaptive(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.shoppingStartFromTemplate),
                      subtitle: Text(l10n.shoppingStartFromTemplateSubtitle),
                      value: _fromTemplate,
                      onChanged: isSubmitting
                          ? null
                          : (value) {
                              setState(() {
                                _fromTemplate = value;
                                if (!value) _selectedTemplateId = null;
                              });
                            },
                    ),
                    if (_fromTemplate) ...[
                      const SizedBox(height: HoomiSpacing.sm),
                      templates.when(
                        data: (list) => list.isEmpty
                            ? _NoTemplatesHint(
                                message: l10n.shoppingTemplatesEmptyBody,
                              )
                            : DropdownButtonFormField<String>(
                                initialValue: _selectedTemplateId,
                                isExpanded: true,
                                decoration: InputDecoration(
                                  labelText: l10n.shoppingSelectTemplate,
                                ),
                                items: [
                                  for (final template in list)
                                    DropdownMenuItem(
                                      value: template.id,
                                      child: Text(
                                        template.name,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                ],
                                onChanged: isSubmitting
                                    ? null
                                    : (value) {
                                        setState(
                                          () => _selectedTemplateId = value,
                                        );
                                      },
                                validator: (value) =>
                                    _fromTemplate && value == null
                                    ? l10n.shoppingTemplateRequired
                                    : null,
                              ),
                        loading: () => const LinearProgressIndicator(),
                        error: (_, _) => _TemplatesError(
                          onRetry: () =>
                              ref.invalidate(_shoppingTemplatesProvider),
                        ),
                      ),
                    ],
                    const SizedBox(height: HoomiSpacing.lg),
                    OverflowBar(
                      alignment: MainAxisAlignment.end,
                      spacing: HoomiSpacing.sm,
                      overflowSpacing: HoomiSpacing.sm,
                      children: [
                        OutlinedButton(
                          onPressed: isSubmitting
                              ? null
                              : () => Navigator.of(context).pop(),
                          child: Text(l10n.shoppingDismiss),
                        ),
                        FilledButton.icon(
                          onPressed: isSubmitting ? null : _submit,
                          icon: isSubmitting
                              ? const SizedBox.square(
                                  dimension: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.add),
                          label: Text(l10n.shoppingCreateListTooltip),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NoTemplatesHint extends StatelessWidget {
  const _NoTemplatesHint({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, color: theme.colorScheme.onSurfaceVariant),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(
          child: Text(
            message,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _TemplatesError extends StatelessWidget {
  const _TemplatesError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        Expanded(child: Text(l10n.shoppingTemplatesLoadFailure)),
        TextButton(onPressed: onRetry, child: Text(l10n.shoppingRetry)),
      ],
    );
  }
}
