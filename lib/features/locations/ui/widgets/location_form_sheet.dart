import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/taxonomy_controller.dart';
import '../../models/location_models.dart';
import 'catalog_chips.dart';
import 'location_parent_picker.dart';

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
  final String? initialDescription;
  final String? initialParentId;
  final String? editingLocationId;
  final List<String> initialItemTypes;
  final List<String> initialAssignedModules;

  bool get isEditing => editingLocationId != null;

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

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(taxonomyControllerProvider);
    final controller = ref.read(taxonomyControllerProvider.notifier);
    final isSubmitting =
        state.mutationStatus == TaxonomyMutationStatus.submitting;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.isEditing ? 'Edit Location' : 'Create Location',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Location Name',
                errorText: _validationError,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Description'),
              minLines: 2,
              maxLines: 4,
            ),
            const SizedBox(height: HoomiSpacing.md),
            LocationParentPicker(
              selectedParentId: _parentId,
              editingLocationId: widget.editingLocationId,
              onChanged: (value) => setState(() => _parentId = value),
            ),
            const SizedBox(height: HoomiSpacing.md),
            CatalogChips(
              itemTypes: _itemTypes,
              assignedModules: _assignedModules,
              onItemTypesChanged: (v) => setState(() => _itemTypes = v),
              onAssignedModulesChanged: (v) =>
                  setState(() => _assignedModules = v),
            ),
            if (state.mutationError != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              Text(
                widget.isEditing
                    ? 'Hoomi could not update this location. Review the fields and try again.'
                    : 'Hoomi could not create this location. Review the fields and try again.',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: HoomiSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: isSubmitting
                    ? null
                    : () async {
                        final navigator = Navigator.of(context);
                        final name = _nameController.text.trim();
                        if (name.isEmpty) {
                          setState(
                            () =>
                                _validationError = 'Location name is required.',
                          );
                          return;
                        }
                        setState(() => _validationError = null);

                        if (widget.isEditing) {
                          await controller.updateLocation(
                            widget.editingLocationId!,
                            LocationUpdateInput(
                              name: name,
                              description: _descriptionController.text.trim(),
                              parentId: _parentId,
                              itemTypes: _itemTypes,
                              assignedModules: _assignedModules,
                            ),
                          );
                        } else {
                          await controller.createLocation(
                            LocationCreateInput(
                              name: name,
                              description: _descriptionController.text.trim(),
                              parentId: _parentId,
                              itemTypes: _itemTypes,
                              assignedModules: _assignedModules,
                            ),
                          );
                        }

                        if (mounted &&
                            ref
                                    .read(taxonomyControllerProvider)
                                    .mutationStatus ==
                                TaxonomyMutationStatus.success) {
                          navigator.pop();
                        }
                      },
                child: Text(
                  isSubmitting
                      ? 'Saving...'
                      : widget.isEditing
                      ? 'Update Location'
                      : 'Create Location',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
