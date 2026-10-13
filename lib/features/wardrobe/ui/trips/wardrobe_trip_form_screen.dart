// Wardrobe trip form screen (Phase 5) — `/wardrobe/trips/new`, and the edit
// form opened from the trip detail screen.
//
// Dates are calendar days sent as UTC midnight (see wardrobe_trip_format).
// `PUT /trips/{id}` replaces every field, so an edit sends the whole trip
// back, including the weather snapshot this form does not show.

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/utils/calendar_days.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_trip_detail_controller.dart';
import '../../controllers/wardrobe_trips_controller.dart';
import '../../models/wardrobe_secondary_models.dart';
import 'wardrobe_trip_format.dart';

/// Activity keys stored in `activities_json` as a JSON string array. The
/// backend's packing check looks for "formal" in that field.
const List<String> kWardrobeTripActivities = <String>[
  'formal',
  'business',
  'beach',
  'hiking',
  'sport',
];

String wardrobeTripActivityLabel(AppLocalizations l10n, String key) {
  return switch (key) {
    'formal' => l10n.wardrobeTripActivityFormal,
    'business' => l10n.wardrobeTripActivityBusiness,
    'beach' => l10n.wardrobeTripActivityBeach,
    'hiking' => l10n.wardrobeTripActivityHiking,
    'sport' => l10n.wardrobeTripActivitySport,
    _ => key,
  };
}

List<String>? _decodeActivityList(String? raw) {
  final value = raw?.trim() ?? '';
  if (value.isEmpty) return null;
  try {
    final decoded = jsonDecode(value);
    if (decoded is List) return decoded.whereType<String>().toList();
  } on FormatException {
    // Free text written by another client.
  }
  return null;
}

/// Reads the activity keys back from `activities_json`. Anything that is not
/// a JSON string array yields no keys.
Set<String> decodeWardrobeTripActivities(String? raw) =>
    (_decodeActivityList(raw) ?? const <String>[]).toSet();

/// Encodes the selected activities as a JSON array, keeping values this form
/// does not know. Free text from another client is kept as long as no
/// activity is picked here. Returns null when there is nothing to store.
String? encodeWardrobeTripActivities(Set<String> selected, String? original) {
  final raw = original?.trim() ?? '';
  final originalList = _decodeActivityList(raw);
  if (raw.isNotEmpty && originalList == null && selected.isEmpty) return raw;
  final all = [
    for (final key in kWardrobeTripActivities)
      if (selected.contains(key)) key,
    ...?originalList?.where((key) => !kWardrobeTripActivities.contains(key)),
  ];
  return all.isEmpty ? null : jsonEncode(all);
}

class WardrobeTripFormScreen extends ConsumerStatefulWidget {
  const WardrobeTripFormScreen({super.key, this.initialTrip});

  /// The trip to edit; null creates a new trip.
  final WardrobeTrip? initialTrip;

  @override
  ConsumerState<WardrobeTripFormScreen> createState() =>
      _WardrobeTripFormScreenState();
}

class _WardrobeTripFormScreenState
    extends ConsumerState<WardrobeTripFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _destinationController;
  late final TextEditingController _notesController;

  late DateTime _startDate;
  late DateTime _endDate;
  late String _luggageCapacity;
  late bool _laundryAvailable;
  late Set<String> _activities;
  bool _isSubmitting = false;
  String? _errorText;

  bool get _isEdit => widget.initialTrip != null;

  @override
  void initState() {
    super.initState();
    final trip = widget.initialTrip;
    _destinationController = TextEditingController(text: trip?.destination);
    _notesController = TextEditingController(text: trip?.notes);
    if (trip != null) {
      _startDate = wardrobeTripDay(trip.startDate);
      _endDate = wardrobeTripDay(trip.endDate);
      _luggageCapacity =
          WardrobeLuggageCapacity.values.contains(trip.luggageCapacity)
          ? trip.luggageCapacity
          : WardrobeLuggageCapacity.medium;
      _laundryAvailable = trip.laundryAvailable;
      _activities = decodeWardrobeTripActivities(trip.activitiesJson);
    } else {
      final today = localToday(DateTime.now());
      _startDate = today.add(const Duration(days: 7));
      _endDate = today.add(const Duration(days: 14));
      _luggageCapacity = WardrobeLuggageCapacity.carryOn;
      _laundryAvailable = false;
      _activities = <String>{};
    }
  }

  @override
  void dispose() {
    _destinationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit ? l10n.wardrobeTripEditTitle : l10n.wardrobeTripNewTitle,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _destinationController,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      maxLength: 120,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeTripDestinationLabel,
                        hintText: l10n.wardrobeTripDestinationHint,
                        prefixIcon: const Icon(Icons.location_on_outlined),
                        counterText: '',
                      ),
                      validator: (val) => val == null || val.trim().isEmpty
                          ? l10n.requiredFieldError
                          : null,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final start = _DateField(
                          label: l10n.wardrobeTripStartDateLabel,
                          icon: Icons.flight_takeoff_rounded,
                          value: formatWardrobeTripDate(_startDate, locale),
                          onTap: _pickStartDate,
                        );
                        final end = _DateField(
                          label: l10n.wardrobeTripEndDateLabel,
                          icon: Icons.flight_land_rounded,
                          value: formatWardrobeTripDate(_endDate, locale),
                          onTap: _pickEndDate,
                        );
                        if (constraints.maxWidth < 480) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              start,
                              const SizedBox(height: HoomiSpacing.md),
                              end,
                            ],
                          );
                        }
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: start),
                            const SizedBox(width: HoomiSpacing.sm),
                            Expanded(child: end),
                          ],
                        );
                      },
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: HoomiSpacing.sm,
                        top: HoomiSpacing.xs,
                      ),
                      child: Text(
                        l10n.wardrobeTripDurationLabel(
                          _endDate.difference(_startDate).inDays + 1,
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    DropdownButtonFormField<String>(
                      initialValue: _luggageCapacity,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeTripLuggageLabel,
                        prefixIcon: const Icon(Icons.luggage_outlined),
                      ),
                      items: [
                        for (final capacity in WardrobeLuggageCapacity.values)
                          DropdownMenuItem(
                            value: capacity,
                            child: Text(
                              wardrobeLuggageLabel(l10n, capacity),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (val) {
                        if (val != null) setState(() => _luggageCapacity = val);
                      },
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.wardrobeTripLaundryLabel),
                      secondary: const Icon(
                        Icons.local_laundry_service_outlined,
                      ),
                      value: _laundryAvailable,
                      onChanged: (val) =>
                          setState(() => _laundryAvailable = val),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Text(
                      l10n.wardrobeTripActivitiesLabel,
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      l10n.wardrobeTripActivitiesHelp,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Wrap(
                      spacing: HoomiSpacing.xs,
                      runSpacing: HoomiSpacing.xs,
                      children: [
                        for (final key in kWardrobeTripActivities)
                          FilterChip(
                            label: Text(wardrobeTripActivityLabel(l10n, key)),
                            selected: _activities.contains(key),
                            onSelected: (selected) => setState(() {
                              if (selected) {
                                _activities.add(key);
                              } else {
                                _activities.remove(key);
                              }
                            }),
                          ),
                      ],
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    TextFormField(
                      controller: _notesController,
                      minLines: 2,
                      maxLines: 5,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        labelText: l10n.wardrobeTripNotesLabel,
                        alignLabelWithHint: true,
                      ),
                    ),
                    if (_errorText != null) ...[
                      const SizedBox(height: HoomiSpacing.md),
                      Text(
                        _errorText!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ],
                    const SizedBox(height: HoomiSpacing.lg),
                    FilledButton.icon(
                      onPressed: _isSubmitting ? null : _submit,
                      icon: _isSubmitting
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.check),
                      label: Text(l10n.save),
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

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) return;
    setState(() {
      final duration = _endDate.difference(_startDate);
      _startDate = wardrobeTripWireDate(picked);
      if (_endDate.isBefore(_startDate)) {
        // Keep the trip length when the start moves past the end.
        _endDate = _startDate.add(duration);
      }
    });
  }

  Future<void> _pickEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate.isBefore(_startDate) ? _startDate : _endDate,
      firstDate: DateTime(_startDate.year, _startDate.month, _startDate.day),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) return;
    setState(() => _endDate = wardrobeTripWireDate(picked));
  }

  WardrobeTripWriteRequest _buildRequest() {
    final notes = _notesController.text.trim();
    final original = widget.initialTrip;
    return WardrobeTripWriteRequest(
      destination: _destinationController.text.trim(),
      startDate: wardrobeTripWireDate(_startDate),
      endDate: wardrobeTripWireDate(_endDate),
      weatherSnapshot: original?.weatherSnapshot,
      activitiesJson: encodeWardrobeTripActivities(
        _activities,
        original?.activitiesJson,
      ),
      luggageCapacity: _luggageCapacity,
      laundryAvailable: _laundryAvailable,
      notes: notes.isEmpty ? null : notes,
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;
    if (_endDate.isBefore(_startDate)) {
      setState(() => _errorText = l10n.wardrobeTripDateOrderError);
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorText = null;
    });
    final request = _buildRequest();
    final messenger = ScaffoldMessenger.of(context);

    final trip = widget.initialTrip;
    if (trip != null) {
      final ok = await ref
          .read(wardrobeTripDetailControllerProvider(trip.id).notifier)
          .updateTrip(request);
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      if (!ok) {
        setState(() => _errorText = l10n.wardrobeTripSaveError);
        return;
      }
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.wardrobeTripSaveSuccess)),
      );
      Navigator.of(context).pop(true);
      return;
    }

    final tripId = await ref
        .read(wardrobeTripsControllerProvider.notifier)
        .createTrip(request);
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    if (tripId == null) {
      setState(() => _errorText = l10n.wardrobeTripSaveError);
      return;
    }
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.wardrobeTripSaveSuccess)),
    );
    // Straight to the new trip, where packing starts.
    context.pushReplacement(Routes.wardrobeTripDetail_(id: tripId));
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.icon,
    required this.value,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          suffixIcon: const Icon(Icons.calendar_today_outlined, size: 18),
        ),
        child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}
