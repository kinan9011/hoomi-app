import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';
import '../../data/templates_providers.dart';
import '../../data/templates_repository.dart';
import 'template_form_sheet.dart' show validTemplateQuantity;
import 'template_picker_fields.dart';

/// Creates an item from [template]. The backend requires a name and a
/// location, so both are asked for here, prefilled from the template's
/// defaults; on success the new item opens.
class TemplateCreateItemSheet extends ConsumerStatefulWidget {
  const TemplateCreateItemSheet({super.key, required this.template});

  final ItemTemplateOut template;

  static Future<void> show(BuildContext context, ItemTemplateOut template) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => TemplateCreateItemSheet(template: template),
    );
  }

  @override
  ConsumerState<TemplateCreateItemSheet> createState() =>
      _TemplateCreateItemSheetState();
}

class _TemplateCreateItemSheetState
    extends ConsumerState<TemplateCreateItemSheet> {
  final _formKey = GlobalKey<FormState>();
  late final ItemTemplateOut _t = widget.template;
  late final _name = TextEditingController(
    text: _t.defaultName.trim().isNotEmpty ? _t.defaultName : _t.name,
  );
  late final _description = TextEditingController(text: _t.defaultDescription);
  late final _quantity = TextEditingController(
    text: '${_t.defaultQuantity < 1 ? 1 : _t.defaultQuantity}',
  );
  late String? _locationId = _t.defaultLocation?.id;
  late List<String> _tagIds = [for (final tag in _t.defaultTags) tag.id];
  late final Map<String, String> _knownNames = {
    if (_t.defaultLocation case final loc?) loc.id: loc.name,
    for (final tag in _t.defaultTags) tag.id: tag.name,
  };
  bool _submitting = false;
  bool _locationMissing = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _quantity.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    if (_submitting) return;
    final formOk = _formKey.currentState!.validate();
    setState(() => _locationMissing = _locationId == null);
    if (!formOk || _locationId == null) return;

    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final router = GoRouter.of(context);
    final repo = ref.read(templatesRepositoryProvider);
    final container = ProviderScope.containerOf(context);

    setState(() {
      _submitting = true;
      _error = null;
    });
    final ItemSummary item;
    try {
      item = await repo.createItemFromTemplate(
        _t.id,
        name: _name.text.trim(),
        description: _description.text.trim(),
        locationId: _locationId!,
        tagIds: _tagIds,
        quantity: int.parse(_quantity.text.trim()),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _error = isStaleTemplateReference(error)
            ? l10n.templatesStaleReference
            : l10n.templatesCreateItemError;
      });
      return;
    }
    // The template's usage count changed; no template.mutation is sent.
    refreshTemplateViews(container, _t.id);
    navigator.pop();
    router.push(Routes.itemsDetail_(id: item.id));
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.templatesItemCreatedSnackbar)),
    );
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
                l10n.itemTemplatesCreateItemTitle,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                l10n.itemTemplatesCreateItemBody(_t.name),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              gap,
              TextFormField(
                controller: _name,
                maxLength: 255,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.itemTemplatesItemName,
                  counterText: '',
                ),
                validator: (v) => (v ?? '').trim().isEmpty
                    ? l10n.itemTemplatesItemNameRequired
                    : null,
              ),
              gap,
              TemplateLocationField(
                locationId: _locationId,
                knownNames: _knownNames,
                allowClear: false,
                errorText: _locationMissing
                    ? l10n.itemTemplatesLocationRequired
                    : null,
                onChanged: (id) => setState(() {
                  _locationId = id;
                  if (id != null) _locationMissing = false;
                }),
              ),
              gap,
              TextFormField(
                controller: _quantity,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: l10n.itemTemplatesQuantity,
                ),
                validator: (v) => validTemplateQuantity(v)
                    ? null
                    : l10n.itemTemplatesQuantityInvalid,
              ),
              gap,
              TemplateTagsField(
                tagIds: _tagIds,
                knownNames: _knownNames,
                onChanged: (ids) => setState(() => _tagIds = ids),
              ),
              gap,
              TextFormField(
                controller: _description,
                maxLength: 1000,
                minLines: 1,
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.itemTemplatesItemDescription,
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
                onPressed: _submitting ? null : _create,
                icon: _submitting
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.add_box_outlined),
                label: Text(l10n.templatesCreateItemAction),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
