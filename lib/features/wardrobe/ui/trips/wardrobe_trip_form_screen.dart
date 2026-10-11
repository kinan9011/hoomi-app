// Wardrobe trip form screen (Phase 5) — `/wardrobe/trips/new` and `/wardrobe/trips/:id/edit`.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_trips_controller.dart';
import '../../models/wardrobe_secondary_models.dart';

class WardrobeTripFormScreen extends ConsumerStatefulWidget {
  const WardrobeTripFormScreen({super.key, this.tripId});

  final String? tripId;

  @override
  ConsumerState<WardrobeTripFormScreen> createState() =>
      _WardrobeTripFormScreenState();
}

class _WardrobeTripFormScreenState
    extends ConsumerState<WardrobeTripFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _destinationController;
  late final TextEditingController _notesController;

  DateTime _startDate = DateTime.now().add(const Duration(days: 7));
  DateTime _endDate = DateTime.now().add(const Duration(days: 14));
  String _luggageCapacity = WardrobeLuggageCapacity.carryOn;
  bool _laundryAvailable = false;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _destinationController = TextEditingController();
    _notesController = TextEditingController();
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
    final isEdit = widget.tripId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEdit ? l10n.wardrobeTripEditTitle : l10n.wardrobeTripNewTitle,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _destinationController,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeTripDestinationLabel,
                    hintText: 'e.g. Paris, Tokyo',
                    prefixIcon: const Icon(Icons.location_on_outlined),
                  ),
                  validator: (val) => val == null || val.trim().isEmpty
                      ? l10n.requiredFieldError
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.calendar_today_outlined),
                        label: Text(
                          '${l10n.wardrobeTripStartDateLabel}: ${_formatDate(_startDate)}',
                        ),
                        onPressed: _pickStartDate,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.event_outlined),
                        label: Text(
                          '${l10n.wardrobeTripEndDateLabel}: ${_formatDate(_endDate)}',
                        ),
                        onPressed: _pickEndDate,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                DropdownButtonFormField<String>(
                  initialValue: _luggageCapacity,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeTripLuggageLabel,
                    prefixIcon: const Icon(Icons.luggage_outlined),
                  ),
                  items: [
                    DropdownMenuItem(
                      value: WardrobeLuggageCapacity.carryOn,
                      child: Text(l10n.wardrobeTripLuggageCarryOn),
                    ),
                    DropdownMenuItem(
                      value: WardrobeLuggageCapacity.small,
                      child: Text(l10n.wardrobeTripLuggageSmall),
                    ),
                    DropdownMenuItem(
                      value: WardrobeLuggageCapacity.medium,
                      child: Text(l10n.wardrobeTripLuggageMedium),
                    ),
                    DropdownMenuItem(
                      value: WardrobeLuggageCapacity.large,
                      child: Text(l10n.wardrobeTripLuggageLarge),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) setState(() => _luggageCapacity = val);
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                SwitchListTile(
                  title: Text(l10n.wardrobeTripLaundryLabel),
                  secondary: const Icon(Icons.local_laundry_service_outlined),
                  value: _laundryAvailable,
                  onChanged: (val) => setState(() => _laundryAvailable = val),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeTripNotesLabel,
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xl),
                FilledButton(
                  onPressed: _isSubmitting ? null : _submit,
                  child: _isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.save),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime dt) =>
      '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

  Future<void> _pickStartDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() {
        _startDate = picked;
        if (_endDate.isBefore(_startDate)) {
          _endDate = _startDate.add(const Duration(days: 7));
        }
      });
    }
  }

  Future<void> _pickEndDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endDate.isBefore(_startDate) ? _startDate : _endDate,
      firstDate: _startDate,
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _endDate = picked);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeTripsControllerProvider.notifier);

    final req = WardrobeTripWriteRequest(
      destination: _destinationController.text.trim(),
      startDate: _startDate,
      endDate: _endDate,
      luggageCapacity: _luggageCapacity,
      laundryAvailable: _laundryAvailable,
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
    );

    final tripId = await controller.createTrip(req);
    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (tripId != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.wardrobeTripSaveSuccess)));
      context.pop();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.wardrobeTripSaveError)));
    }
  }
}
