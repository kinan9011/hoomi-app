// Place/move sheet for a single Wardrobe item (task 6). Exactly one of a
// specific host `location_id` or a non-"none" `pseudo_location` must be
// sent (see location.md) — this sheet enforces that client-side, but the
// backend's own validation remains authoritative.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../locations/data/locations_repository.dart';
import '../../../../locations/models/location_models.dart';
import '../../../models/wardrobe_core_models.dart';

/// Backend `pseudo_location` enum, excluding `none` (the default/placeholder
/// value used when a real `location_id` is set — never a valid explicit
/// choice on its own, see location.md).
const List<String> kWardrobePseudoLocations = <String>[
  'laundry_basket',
  'lent_out',
  'for_sale',
  'dry_cleaner',
  'tailor',
  'in_repair',
  'archived',
  'other',
];

String wardrobePseudoLocationLabel(AppLocalizations l10n, String value) {
  return switch (value) {
    'laundry_basket' => l10n.wardrobeDetailMovePseudoLaundry,
    'lent_out' => l10n.wardrobeDetailMovePseudoLentOut,
    'for_sale' => l10n.wardrobeDetailMovePseudoForSale,
    'dry_cleaner' => l10n.wardrobeDetailMovePseudoDryCleaner,
    'tailor' => l10n.wardrobeDetailMovePseudoTailor,
    'in_repair' => l10n.wardrobeDetailMovePseudoInRepair,
    'archived' => l10n.wardrobeDetailMovePseudoArchived,
    'other' => l10n.wardrobeDetailMovePseudoOther,
    _ => value,
  };
}

class WardrobeMoveLocationSheet extends ConsumerStatefulWidget {
  const WardrobeMoveLocationSheet({
    super.key,
    required this.current,
    required this.onSubmit,
    this.title,
  });

  final WardrobeLocationCurrent? current;
  final Future<bool> Function(WardrobeMoveRequest request) onSubmit;

  /// Overrides the default single-item title (e.g. for a bulk-move sheet).
  final String? title;

  @override
  ConsumerState<WardrobeMoveLocationSheet> createState() =>
      _WardrobeMoveLocationSheetState();
}

class _WardrobeMoveLocationSheetState
    extends ConsumerState<WardrobeMoveLocationSheet> {
  late bool _useSpecificLocation;
  String? _selectedLocationId;
  late String _selectedPseudo;
  late final TextEditingController _noteController;
  bool _submitting = false;
  String? _noteError;
  String? _locationError;
  late Future<List<LocationSummary>> _locationsFuture;

  @override
  void initState() {
    super.initState();
    final current = widget.current;
    final hasPseudo =
        current?.pseudoLocation != null && current!.pseudoLocation != 'none';
    // Default to a specific location unless the item currently sits in a
    // pseudo place — that's the common "put it in the closet" case.
    _useSpecificLocation = !hasPseudo;
    _selectedLocationId = current?.locationId;
    _selectedPseudo = hasPseudo
        ? current.pseudoLocation!
        : kWardrobePseudoLocations.first;
    _noteController = TextEditingController(text: current?.note ?? '');
    _locationsFuture = _loadLocations();
  }

  Future<List<LocationSummary>> _loadLocations() =>
      ref.read(locationsRepositoryProvider).fetchLocations();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final note = _noteController.text.trim();
    // Mirror the backend's validateDestination: exactly one destination,
    // and "other" needs a note (location.md).
    if (_useSpecificLocation && _selectedLocationId == null) {
      setState(() => _locationError = l10n.wardrobeDetailMoveSelectLocation);
      return;
    }
    if (!_useSpecificLocation && _selectedPseudo == 'other' && note.isEmpty) {
      setState(() => _noteError = l10n.wardrobeDetailMoveNoteRequired);
      return;
    }
    setState(() {
      _noteError = null;
      _locationError = null;
      _submitting = true;
    });

    final request = _useSpecificLocation
        ? WardrobeMoveRequest(
            locationId: _selectedLocationId,
            pseudoLocation: 'none',
            note: note.isEmpty ? null : note,
          )
        : WardrobeMoveRequest(
            pseudoLocation: _selectedPseudo,
            note: note.isEmpty ? null : note,
          );

    final ok = await widget.onSubmit(request);
    if (!mounted) return;
    setState(() => _submitting = false);
    if (ok) {
      Navigator.of(context).pop(true);
    }
  }

  Widget _locationPicker(AppLocalizations l10n) {
    return FutureBuilder<List<LocationSummary>>(
      future: _locationsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: HoomiSpacing.md),
            child: Center(
              child: SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        }
        if (snapshot.hasError) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.wardrobeDetailMoveLocationsLoadError,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
              TextButton.icon(
                onPressed: () => setState(() {
                  _locationsFuture = _loadLocations();
                }),
                icon: const Icon(Icons.refresh),
                label: Text(l10n.retry),
              ),
            ],
          );
        }
        final locations = snapshot.data ?? const <LocationSummary>[];
        if (locations.isEmpty) {
          return Text(
            l10n.wardrobeDetailMoveNoLocations,
            style: Theme.of(context).textTheme.bodyMedium,
          );
        }
        final known = locations.any((l) => l.id == _selectedLocationId);
        return DropdownButtonFormField<String>(
          initialValue: known ? _selectedLocationId : null,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.wardrobeDetailMoveSelectLocation,
            errorText: _locationError,
          ),
          items: [
            for (final location in locations)
              DropdownMenuItem(
                value: location.id,
                child: Text(location.name, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: (value) => setState(() {
            _selectedLocationId = value;
            _locationError = null;
          }),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: HoomiSpacing.lg,
          end: HoomiSpacing.lg,
          top: HoomiSpacing.lg,
          bottom: HoomiSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.title ?? l10n.wardrobeDetailMoveSheetTitle,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: HoomiSpacing.md),
              SegmentedButton<bool>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: true,
                    icon: const Icon(Icons.place_outlined),
                    label: Text(
                      l10n.wardrobeDetailMoveLocationOption,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  ButtonSegment(
                    value: false,
                    icon: const Icon(Icons.local_laundry_service_outlined),
                    label: Text(
                      l10n.wardrobeDetailMoveSpecialPlaceOption,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
                selected: {_useSpecificLocation},
                onSelectionChanged: (selection) => setState(() {
                  _useSpecificLocation = selection.first;
                  _locationError = null;
                  _noteError = null;
                }),
              ),
              const SizedBox(height: HoomiSpacing.md),
              if (_useSpecificLocation)
                _locationPicker(l10n)
              else
                DropdownButtonFormField<String>(
                  initialValue: _selectedPseudo,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeDetailMoveSpecialPlaceLabel,
                  ),
                  items: [
                    for (final value in kWardrobePseudoLocations)
                      DropdownMenuItem(
                        value: value,
                        child: Text(
                          wardrobePseudoLocationLabel(l10n, value),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: (value) => setState(() {
                    _selectedPseudo = value ?? _selectedPseudo;
                    _noteError = null;
                  }),
                ),
              const SizedBox(height: HoomiSpacing.md),
              TextField(
                controller: _noteController,
                minLines: 1,
                maxLines: 3,
                // Backend caps the note at 100 characters.
                maxLength: 100,
                decoration: InputDecoration(
                  labelText: l10n.wardrobeDetailMoveNoteLabel,
                  errorText: _noteError,
                ),
                onChanged: (_) {
                  if (_noteError != null) setState(() => _noteError = null);
                },
              ),
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton(
                onPressed: _submitting ? null : _submit,
                child: _submitting
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.wardrobeDetailMoveSubmit),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
