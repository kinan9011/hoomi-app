import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/section_header.dart';
import '../../data/shopping_lists_controller.dart';
import '../../data/shopping_repository.dart';
import '../../models/shopping_models.dart';

final _shoppingTemplatesProvider =
    FutureProvider.autoDispose<List<ShoppingTemplateOut>>((ref) {
  return ref.read(shoppingRepositoryProvider).fetchTemplates();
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
  late final TextEditingController _nameController;
  late final TextEditingController _budgetController;
  bool _fromTemplate = false;
  String? _selectedTemplateId;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _budgetController = TextEditingController();
    _fromTemplate = widget.fromTemplate != null;
    _selectedTemplateId = widget.fromTemplate?.id;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('List name is required.')),
      );
      return;
    }
    final budgetText = _budgetController.text.trim();
    final budget = budgetText.isEmpty ? null : num.tryParse(budgetText);
    ref.read(shoppingListsControllerProvider.notifier).createList(
          ShoppingListCreate(
            name: name,
            budget: budget,
            templateId: _fromTemplate ? _selectedTemplateId : null,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final createStatus =
        ref.watch(shoppingListsControllerProvider).createStatus;
    final isSubmitting = createStatus == ShoppingMutationStatus.submitting;

    ref.listen<ShoppingListsState>(shoppingListsControllerProvider,
        (prev, next) {
      if (prev?.createStatus == ShoppingMutationStatus.submitting) {
        if (next.createStatus == ShoppingMutationStatus.success) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('List created.')),
          );
        } else if (next.createStatus == ShoppingMutationStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Could not create list. Try again.')),
          );
        }
      }
    });

    final templates = ref.watch(_shoppingTemplatesProvider);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          HoomiSpacing.lg,
          HoomiSpacing.md,
          HoomiSpacing.lg,
          MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 32,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            const SectionHeader(label: 'New Shopping List'),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _nameController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'List name',
                hintText: 'e.g. Weekly groceries',
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _budgetController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
              ],
              decoration: const InputDecoration(
                labelText: 'Budget (optional)',
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            SwitchListTile(
              title: const Text('Start from template'),
              value: _fromTemplate,
              onChanged: (v) => setState(() => _fromTemplate = v),
              contentPadding: EdgeInsets.zero,
            ),
            if (_fromTemplate)
              templates.when(
                data: (list) => DropdownButton<String?>(
                  isExpanded: true,
                  value: _selectedTemplateId,
                  hint: const Text('Select template'),
                  items: list
                      .map(
                        (t) => DropdownMenuItem(
                          value: t.id,
                          child: Text(t.name),
                        ),
                      )
                      .toList(),
                  onChanged: (v) => setState(() => _selectedTemplateId = v),
                ),
                loading: () =>
                    const LinearProgressIndicator(),
                error: (_, __) =>
                    const Text('Could not load templates.'),
              ),
            const SizedBox(height: HoomiSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Dismiss'),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: isSubmitting ? null : _submit,
                    child: isSubmitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Create list'),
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
