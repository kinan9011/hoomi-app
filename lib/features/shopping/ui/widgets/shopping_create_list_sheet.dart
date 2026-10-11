import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_lists_controller.dart';
import '../../data/shopping_repository.dart';
import '../../models/shopping_models.dart';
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
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _budgetController;
  late final FocusNode _descriptionFocus;
  late final FocusNode _budgetFocus;

  bool _fromTemplate = false;
  String? _selectedTemplateId;
  String? _selectedDefaultCategory;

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

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final budgetText = _budgetController.text.trim();
    final budget = budgetText.isEmpty
        ? 0
        : parseShoppingMajorAmountToMinorUnits(
            budgetText,
            Localizations.localeOf(context),
          )!;

    ref
        .read(shoppingListsControllerProvider.notifier)
        .createList(
          ShoppingListCreate(
            name: _nameController.text.trim(),
            description: _descriptionController.text.trim(),
            budget: budget,
            isTemplate: false,
            sourceTemplateId: _fromTemplate ? _selectedTemplateId : null,
            defaultCategory: _selectedDefaultCategory ?? '',
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final state = ref.watch(shoppingListsControllerProvider);
    final isSubmitting =
        state.createStatus == ShoppingMutationStatus.submitting;
    final templates = ref.watch(_shoppingTemplatesProvider);

    ref.listen<ShoppingListsState>(shoppingListsControllerProvider, (
      previous,
      next,
    ) {
      if (previous?.createStatus != ShoppingMutationStatus.submitting) return;
      if (!mounted) return;

      if (next.createStatus == ShoppingMutationStatus.success) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.shoppingListCreated)));
      } else if (next.createStatus == ShoppingMutationStatus.failure) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.shoppingListCreateFailure)));
      }
    });

    return SafeArea(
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
                    decoration: InputDecoration(
                      labelText: l10n.shoppingListNameLabel,
                      hintText: l10n.shoppingListNameHint,
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? l10n.shoppingListNameRequired
                        : null,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    controller: _descriptionController,
                    focusNode: _descriptionFocus,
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
                                  value == null || value.isEmpty ? null : value;
                            });
                          },
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    controller: _budgetController,
                    focusNode: _budgetFocus,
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
                      data: (list) => DropdownButtonFormField<String>(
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
                                setState(() => _selectedTemplateId = value);
                              },
                        validator: (value) => _fromTemplate && value == null
                            ? l10n.shoppingTemplateRequired
                            : null,
                      ),
                      loading: () => const LinearProgressIndicator(),
                      error: (_, __) => _TemplatesError(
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
