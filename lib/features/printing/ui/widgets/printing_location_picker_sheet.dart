import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/models/location_models.dart';
import '../../data/printing_locations_controller.dart';

/// Modal bottom sheet that lets the user pick a host location for a spool.
/// Mirrors `PrintingFilamentPickerSheet` in structure: header + scrollable
/// list of rows + an explicit "Clear" entry at the top of the list.
///
/// The sheet returns the picked `String?` via `Navigator.pop(value)` — a
/// non-null id when the user picked a row, `null` when the user picked
/// Clear. Callers convert that to a `setState(() => _selectedLocationId = id)`.
class PrintingLocationPickerSheet extends ConsumerWidget {
  const PrintingLocationPickerSheet({
    super.key,
    required this.selectedLocationId,
  });

  final String? selectedLocationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingLocationsControllerProvider);

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Text(
              l10n.printingLocationPickerTitle,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const Divider(height: 1),
          Flexible(
            child: _buildList(context, l10n, state),
          ),
        ],
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    AppLocalizations l10n,
    PrintingLocationsState state,
  ) {
    if (state.status == PrintingLocationsStatus.loading) {
      return const Padding(
        padding: EdgeInsets.all(HoomiSpacing.lg),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (state.status == PrintingLocationsStatus.failure) {
      return Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Text(
          l10n.printingLocationPickerEmpty,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }
    if (state.locations.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Text(
          l10n.printingLocationPickerEmpty,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      );
    }

    return ListView(
      shrinkWrap: true,
      children: [
        _ClearTile(
          label: l10n.printingLocationPickerClear,
          selected: selectedLocationId == null,
          onTap: () => Navigator.of(context).pop(null),
        ),
        for (final loc in state.locations)
          _LocationRow(
            location: loc,
            selected: loc.id == selectedLocationId,
            onTap: () => Navigator.of(context).pop(loc.id),
          ),
      ],
    );
  }
}

class _ClearTile extends StatelessWidget {
  const _ClearTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        selected ? Icons.radio_button_checked : Icons.radio_button_off,
      ),
      title: Text(label),
      onTap: onTap,
    );
  }
}

class _LocationRow extends StatelessWidget {
  const _LocationRow({
    required this.location,
    required this.selected,
    required this.onTap,
  });

  final LocationSummary location;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        selected ? Icons.radio_button_checked : Icons.radio_button_off,
      ),
      title: Text(location.name),
      subtitle: location.parent != null ? Text(location.parent!.name) : null,
      onTap: onTap,
    );
  }
}