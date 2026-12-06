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
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/utils/calendar_days.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shell/widgets/glass_top_bar.dart';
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
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();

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

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(
          context,
          title: _isEdit
              ? l10n.wardrobeTripEditTitle
              : l10n.wardrobeTripNewTitle,
          leading: TopBarLeading.close,
          actions: const [],
        ),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    GlassCard(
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
                              prefixIcon: const Icon(
                                Icons.location_on_outlined,
                              ),
                              counterText: '',
                            ),
                            validator: (val) =>
                                val == null || val.trim().isEmpty
                                ? l10n.requiredFieldError
                                : null,
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              if (constraints.maxWidth < 480) {
                                return Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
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
                              start: 4,
                              top: 8,
                            ),
                            child: Text(
                              l10n.wardrobeTripDurationLabel(
                                _endDate.difference(_startDate).inDays + 1,
                              ),
                              style: hText(context, 13.5, color: g.inkSoft),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _Question(l10n.wardrobeTripLuggageLabel),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final capacity
                                  in WardrobeLuggageCapacity.values)
                                HChip(
                                  label: wardrobeLuggageLabel(l10n, capacity),
                                  selected: _luggageCapacity == capacity,
                                  onTap: () => setState(
                                    () => _luggageCapacity = capacity,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          HRow(
                            leading: Icon(
                              Icons.local_laundry_service_outlined,
                              color: g.inkSoft,
                            ),
                            title: Text(l10n.wardrobeTripLaundryLabel),
                            trailing: HToggle(
                              value: _laundryAvailable,
                              semanticLabel: l10n.wardrobeTripLaundryLabel,
                              onChanged: (val) =>
                                  setState(() => _laundryAvailable = val),
                            ),
                            onTap: () => setState(
                              () => _laundryAvailable = !_laundryAvailable,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _Question(
                            l10n.wardrobeTripActivitiesLabel,
                            help: l10n.wardrobeTripActivitiesHelp,
                          ),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final key in kWardrobeTripActivities)
                                HChip(
                                  label: wardrobeTripActivityLabel(l10n, key),
                                  selected: _activities.contains(key),
                                  onTap: () => setState(() {
                                    if (!_activities.remove(key)) {
                                      _activities.add(key);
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
                        ],
                      ),
                    ),
                    if (_errorText != null) ...[
                      const SizedBox(height: 14),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.error_rounded,
                            size: 20,
                            color: g.danger.fg,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _errorText!,
                              style: hText(context, 14, color: g.danger.fg),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 20),
                    HButton(
                      full: true,
                      icon: Icons.check_rounded,
                      label: l10n.save,
                      loading: _isSubmitting,
                      onPressed: _submit,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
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
    if (_isSubmitting || !_formKey.currentState!.validate()) return;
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

/// Question-style label (14.5 / 800) with an optional help line.
class _Question extends StatelessWidget {
  const _Question(this.text, {this.help});

  final String text;
  final String? help;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text, style: hText(context, 14.5, weight: FontWeight.w800)),
          if (help != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(help!, style: hText(context, 13, color: g.inkSoft)),
            ),
        ],
      ),
    );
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
