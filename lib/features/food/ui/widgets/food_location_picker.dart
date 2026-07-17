import 'package:flutter/material.dart';

import '../../../locations/models/location_models.dart';

class FoodLocationPicker extends StatelessWidget {
  const FoodLocationPicker({
    super.key,
    required this.locations,
    required this.selectedLocationId,
    required this.onSelected,
  });

  final List<LocationSummary> locations;
  final String? selectedLocationId;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    final selected = selectedLocationId == null
        ? null
        : locations.where((l) => l.id == selectedLocationId).firstOrNull;
    final name = selected?.name ?? 'None';
    return Semantics(
      button: true,
      child: InkWell(
        onTap: () => _show(context),
        child: InputDecorator(
          decoration: const InputDecoration(labelText: 'Location'),
          child: Text(name, style: Theme.of(context).textTheme.bodyLarge),
        ),
      ),
    );
  }

  Future<void> _show(BuildContext context) async {
    final picked = await showModalBottomSheet<String?>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => _LocationSheet(
        locations: locations,
        selectedLocationId: selectedLocationId,
      ),
    );
    if (picked != null || (selectedLocationId != null)) {
      onSelected(picked);
    }
  }
}

class _LocationSheet extends StatelessWidget {
  const _LocationSheet({
    required this.locations,
    required this.selectedLocationId,
  });

  final List<LocationSummary> locations;
  final String? selectedLocationId;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, controller) => ListView(
        controller: controller,
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          ListTile(
            leading: const Icon(Icons.block),
            title: const Text('None'),
            trailing: selectedLocationId == null
                ? const Icon(Icons.check)
                : null,
            onTap: () => Navigator.of(context).pop(null),
          ),
          const Divider(),
          ...locations.map(
            (l) => ListTile(
              leading: const Icon(Icons.place_outlined),
              title: Text(l.name),
              subtitle: l.description == null || l.description!.isEmpty
                  ? null
                  : Text(l.description!),
              trailing: l.id == selectedLocationId
                  ? const Icon(Icons.check)
                  : null,
              onTap: () => Navigator.of(context).pop(l.id),
            ),
          ),
        ],
      ),
    );
  }
}
