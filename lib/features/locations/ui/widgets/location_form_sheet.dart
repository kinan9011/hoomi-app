import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';
import 'catalog_chips.dart';
import 'location_parent_picker.dart';

/// Backend limits (ent DetailsMixin): name 1..255, description <= 1000.
const int _kNameMaxLength = 255;
const int _kDescriptionMaxLength = 1000;

/// Create / edit sheet for a location.
///
/// Pops with `true` after a successful save and shows a confirmation
/// snackbar; on failure the sheet stays open with an inline error.
class LocationFormSheet extends ConsumerStatefulWidget {
  const LocationFormSheet({
    super.key,
    this.initialName,
    this.initialDescription,
    this.initialParentId,
    this.editingLocationId,
    this.initialItemTypes = const <String>[],
    this.initialAssignedModules = const <String>[],
  });

  final String? initialName;

  /// Null when editing means "unknown" (the tree has no descriptions): the
  /// PUT then omits a blank description so the stored one is kept.
  final String? initialDescription;
  final String? initialParentId;
  final String? editingLocationId;
  final List<String> initialItemTypes;
  final List<String> initialAssignedModules;

  bool get isEditing => editingLocationId != null;

  /// Opens the sheet with the shared Hoomi sheet chrome. Resolves to `true`
  /// when the location was saved.
  static Future<bool> show(
    BuildContext context, {
    String? initialName,
    String? initialDescription,
    String? initialParentId,
    String? editingLocationId,
    List<String> initialItemTypes = const <String>[],
    List<String> initialAssignedModules = const <String>[],
  }) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => LocationFormSheet(
        initialName: initialName,
        initialDescription: initialDescription,
        initialParentId: initialParentId,
        editingLocationId: editingLocationId,
        initialItemTypes: initialItemTypes,
        initialAssignedModules: initialAssignedModules,
      ),
    );
    return saved ?? false;
  }

  @override
  ConsumerState<LocationFormSheet> createState() => _LocationFormSheetState();
}

class _LocationFormSheetState extends ConsumerState<LocationFormSheet> {
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  String? _parentId;
  late List<String> _itemTypes;
  late List<String> _assignedModules;
  String? _validationError;
  bool _submitting = false;
  bool _submitFailed = false;
  bool _invalidParent = false;

  bool get _descriptionUnknown =>
      widget.isEditing && widget.initialDescription == null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName ?? '');
    _descriptionController = TextEditingController(
      text: widget.initialDescription ?? '',
    );
    _parentId = widget.initialParentId;
    _itemTypes = List<String>.from(widget.initialItemTypes);
    _assignedModules = List<String>.from(widget.initialAssignedModules);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  /// Names of the locations that would become siblings under [_parentId].
  Set<String> _siblingNames(List<LocationTreeNode> tree) {
    List<LocationTreeNode>? siblings;
    if (_parentId == null) {
      siblings = tree;
    } else {
      LocationTreeNode? find(List<LocationTreeNode> nodes) {
        for (final node in nodes) {
          if (node.id == _parentId) return node;
          final hit = find(node.children);
          if (hit != null) return hit;
        }
        return null;
      }

      siblings = find(tree)?.children;
    }
    return {
      for (final node in siblings ?? const <LocationTreeNode>[])
        if (node.id != widget.editingLocationId) node.name.trim().toLowerCase(),
    };
  }

  Future<void> _submit() async {
    if (_submitting) return;
    final l10n = AppLocalizations.of(context)!;
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _validationError = l10n.locationsUiFormNameRequired);
      return;
    }
    final tree = ref.read(taxonomyControllerProvider).locationTree;
    if (_siblingNames(tree).contains(name.toLowerCase())) {
      setState(() => _validationError = l10n.locationsUiFormNameDuplicate);
      return;
    }

    setState(() {
      _validationError = null;
      _submitFailed = false;
      _invalidParent = false;
      _submitting = true;
    });

    final messenger = ScaffoldMessenger.maybeOf(context);
    final navigator = Navigator.of(context);
    // Captured up front: the provider may be rebuilt (realtime echo of this
    // very mutation) before the await returns; the bool result stays valid.
    final controller = ref.read(taxonomyControllerProvider.notifier);
    final description = _descriptionController.text.trim();

    final ok = widget.isEditing
        ? await controller.updateLocation(
            widget.editingLocationId!,
            LocationUpdateInput(
              name: name,
              description: _descriptionUnknown && description.isEmpty
                  ? null
                  : description,
              parentId: _parentId,
              itemTypes: _itemTypes,
              assignedModules: _assignedModules,
            ),
          )
        : await controller.createLocation(
            LocationCreateInput(
              name: name,
              description: description,
              parentId: _parentId,
              itemTypes: _itemTypes,
              assignedModules: _assignedModules,
            ),
          );
    if (!ok) {
      if (mounted) {
        final error = ref.read(taxonomyControllerProvider).mutationError;
        setState(() {
          _submitting = false;
          _submitFailed = true;
          _invalidParent =
              error is AppException && error.code == 'invalid_location_parent';
        });
      }
      return;
    }

    if (mounted) navigator.pop(true);
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(
            widget.isEditing
                ? l10n.locationsUiUpdated
                : l10n.locationsUiCreated,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final busy = _submitting;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.lg,
          HoomiSpacing.md,
          HoomiSpacing.lg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              header: true,
              child: Text(
                widget.isEditing
                    ? l10n.locationsUiEdit
                    : l10n.locationsUiFormCreateTitle,
                style: theme.textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              key: const Key('locationNameField'),
              controller: _nameController,
              autofocus: !widget.isEditing,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              inputFormatters: [
                LengthLimitingTextInputFormatter(_kNameMaxLength),
              ],
              onChanged: (_) {
                if (_validationError != null) {
                  setState(() => _validationError = null);
                }
              },
              decoration: InputDecoration(
                labelText: l10n.locationsUiFormName,
                hintText: l10n.locationsUiFormNameHint,
                errorText: _validationError,
                errorMaxLines: 3,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              key: const Key('locationDescriptionField'),
              controller: _descriptionController,
              textCapitalization: TextCapitalization.sentences,
              inputFormatters: [
                LengthLimitingTextInputFormatter(_kDescriptionMaxLength),
              ],
              decoration: InputDecoration(
                labelText: l10n.locationsUiFormDescription,
                helperText: _descriptionUnknown
                    ? l10n.locationsFormDescriptionKeepHint
                    : null,
                helperMaxLines: 4,
              ),
              minLines: 2,
              maxLines: 4,
            ),
            const SizedBox(height: HoomiSpacing.md),
            LocationParentPicker(
              selectedParentId: _parentId,
              editingLocationId: widget.editingLocationId,
              onChanged: (value) => setState(() {
                _parentId = value;
                _validationError = null;
              }),
            ),
            const SizedBox(height: HoomiSpacing.md),
            CatalogChips(
              itemTypes: _itemTypes,
              assignedModules: _assignedModules,
              onItemTypesChanged: (v) => setState(() => _itemTypes = v),
              onAssignedModulesChanged: (v) =>
                  setState(() => _assignedModules = v),
            ),
            if (_submitFailed) ...[
              const SizedBox(height: HoomiSpacing.md),
              Semantics(
                liveRegion: true,
                child: Text(
                  _invalidParent
                      ? l10n.locationsInvalidParentError
                      : widget.isEditing
                      ? l10n.locationsUiFormUpdateError
                      : l10n.locationsUiFormCreateError,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            ],
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton(
              key: const Key('locationSubmitButton'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: busy ? null : _submit,
              child: _submitting
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      widget.isEditing
                          ? l10n.locationsUiFormSaveAction
                          : l10n.locationsUiFormCreateAction,
                      textAlign: TextAlign.center,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
