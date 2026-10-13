import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';
import '../../data/templates_providers.dart';
import '../../data/templates_repository.dart';
import 'template_picker_fields.dart';

/// Create (no [template]) or edit a template, including the defaults new
/// items start with. Saves, refreshes the template views and shows the
/// result snackbar itself; [show] resolves to whether something was saved.
class TemplateFormSheet extends ConsumerStatefulWidget {
  const TemplateFormSheet({super.key, this.template});

  /// The full template being edited. Needed in full because the backend PUT
  /// replaces every column — custom fields and flags not shown here are sent
  /// back unchanged.
  final ItemTemplateOut? template;

  static Future<bool> show(BuildContext context, {ItemTemplateOut? template}) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => TemplateFormSheet(template: template),
    ).then((saved) => saved ?? false);
  }

  @override
  ConsumerState<TemplateFormSheet> createState() => _TemplateFormSheetState();
}

class _TemplateFormSheetState extends ConsumerState<TemplateFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TemplateCreateBody _initial;
  late final _name = TextEditingController(text: _initial.name);
  late final _description = TextEditingController(text: _initial.description);
  late final _itemName = TextEditingController(text: _initial.defaultName);
  late final _itemDescription = TextEditingController(
    text: _initial.defaultDescription,
  );
  late final _quantity = TextEditingController(
    text: '${_initial.defaultQuantity}',
  );
  late final _manufacturer = TextEditingController(
    text: _initial.defaultManufacturer,
  );
  late final _modelNumber = TextEditingController(
    text: _initial.defaultModelNumber,
  );
  late final _warrantyDetails = TextEditingController(
    text: _initial.defaultWarrantyDetails,
  );
  late final _notes = TextEditingController(text: _initial.notes);
  late String? _locationId = _initial.defaultLocationId;
  late List<String> _tagIds = _initial.defaultTagIds;
  late bool _insured = _initial.defaultInsured;
  late bool _lifetimeWarranty = _initial.defaultLifetimeWarranty;
  late final Map<String, String> _knownNames;
  bool _submitting = false;
  String? _error;

  bool get _isEdit => widget.template != null;

  @override
  void initState() {
    super.initState();
    final t = widget.template;
    _initial = t == null
        ? const TemplateCreateBody(name: '')
        : TemplateCreateBody.fromTemplate(t);
    _knownNames = {
      if (t?.defaultLocation case final loc?) loc.id: loc.name,
      for (final tag in t?.defaultTags ?? const <TemplateRef>[])
        tag.id: tag.name,
    };
  }

  @override
  void dispose() {
    for (final c in [
      _name,
      _description,
      _itemName,
      _itemDescription,
      _quantity,
      _manufacturer,
      _modelNumber,
      _warrantyDetails,
      _notes,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (_submitting || !_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final container = ProviderScope.containerOf(context, listen: false);
    final repo = container.read(templatesRepositoryProvider);
    final body = _initial.copyWith(
      name: _name.text.trim(),
      description: _description.text.trim(),
      defaultName: _itemName.text.trim(),
      defaultDescription: _itemDescription.text.trim(),
      defaultQuantity: int.parse(_quantity.text.trim()),
      defaultManufacturer: _manufacturer.text.trim(),
      defaultModelNumber: _modelNumber.text.trim(),
      defaultWarrantyDetails: _warrantyDetails.text.trim(),
      notes: _notes.text.trim(),
      defaultLocationId: _locationId,
      defaultTagIds: _tagIds,
      defaultInsured: _insured,
      defaultLifetimeWarranty: _lifetimeWarranty,
    );

    setState(() {
      _submitting = true;
      _error = null;
    });
    String message;
    try {
      if (_isEdit) {
        await repo.updateTemplate(widget.template!.id, body);
        message = l10n.templatesUpdatedSnackbar;
      } else {
        await repo.createTemplate(body);
        message = l10n.templatesCreatedSnackbar;
      }
    } on QueuedOfflineException {
      message = l10n.savedOfflineWillSync;
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = isStaleTemplateReference(error)
            ? l10n.templatesStaleReference
            : _isEdit
            ? l10n.templatesUpdateError
            : l10n.templatesCreateError;
      });
      return;
    }
    refreshTemplateViews(container, widget.template?.id);
    messenger.showSnackBar(SnackBar(content: Text(message)));
    navigator.pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    const gap = SizedBox(height: HoomiSpacing.md);

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _isEdit ? l10n.templatesEditTitle : l10n.templatesCreateTitle,
                style: theme.textTheme.titleLarge,
              ),
              gap,
              TextFormField(
                controller: _name,
                autofocus: !_isEdit,
                maxLength: 255,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.templatesFieldName,
                  counterText: '',
                ),
                validator: (v) => (v ?? '').trim().isEmpty
                    ? l10n.templatesFieldNameRequired
                    : null,
              ),
              gap,
              TextFormField(
                controller: _description,
                maxLength: 1000,
                minLines: 1,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.templatesFieldDescription,
                  counterText: '',
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              Text(
                l10n.itemTemplatesDefaultsSection,
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                l10n.itemTemplatesDefaultsHint,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              gap,
              TextFormField(
                controller: _itemName,
                maxLength: 255,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.itemTemplatesItemName,
                  helperText: l10n.itemTemplatesItemNameHelper,
                  helperMaxLines: 2,
                  counterText: '',
                ),
              ),
              gap,
              TextFormField(
                controller: _quantity,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.itemTemplatesQuantity,
                ),
                validator: (v) => validTemplateQuantity(v)
                    ? null
                    : l10n.itemTemplatesQuantityInvalid,
              ),
              gap,
              TemplateLocationField(
                locationId: _locationId,
                knownNames: _knownNames,
                onChanged: (id) => setState(() => _locationId = id),
              ),
              gap,
              TemplateTagsField(
                tagIds: _tagIds,
                knownNames: _knownNames,
                onChanged: (ids) => setState(() => _tagIds = ids),
              ),
              gap,
              TextFormField(
                controller: _itemDescription,
                maxLength: 1000,
                minLines: 1,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.itemTemplatesItemDescription,
                  counterText: '',
                ),
              ),
              gap,
              TextFormField(
                controller: _manufacturer,
                maxLength: 255,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.itemTemplatesManufacturer,
                  counterText: '',
                ),
              ),
              gap,
              TextFormField(
                controller: _modelNumber,
                maxLength: 255,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.itemTemplatesModelNumber,
                  counterText: '',
                ),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.itemTemplatesInsured),
                value: _insured,
                onChanged: (v) => setState(() => _insured = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.itemTemplatesLifetimeWarranty),
                value: _lifetimeWarranty,
                onChanged: (v) => setState(() => _lifetimeWarranty = v),
              ),
              TextFormField(
                controller: _warrantyDetails,
                maxLength: 1000,
                minLines: 1,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: l10n.itemTemplatesWarrantyDetails,
                  counterText: '',
                ),
              ),
              gap,
              TextFormField(
                controller: _notes,
                maxLength: 1000,
                minLines: 1,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.itemTemplatesNotes,
                  counterText: '',
                ),
              ),
              if (_error != null) ...[
                gap,
                Text(
                  _error!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton.icon(
                onPressed: _submitting ? null : _save,
                icon: _submitting
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.save_outlined),
                label: Text(l10n.templatesSaveAction),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A quantity the backend accepts for new items: a whole number ≥ 1.
bool validTemplateQuantity(String? value) =>
    (int.tryParse((value ?? '').trim()) ?? 0) >= 1;
