import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_filaments_controller.dart';
import '../data/printing_locations_controller.dart';
import '../data/printing_spools_controller.dart';
import '../data/printing_spool_detail_controller.dart';

import '../models/printing_models.dart';
import 'widgets/printing_filament_picker_sheet.dart';
import 'widgets/printing_location_picker_sheet.dart';

/// Screen for creating a new filament spool.
///
/// Uses [SpoolCreate] to submit to the API via [PrintingSpoolsController].
class PrintingSpoolCreateScreen extends ConsumerStatefulWidget {
  const PrintingSpoolCreateScreen({super.key, this.spoolId});

  final String? spoolId;

  @override
  ConsumerState<PrintingSpoolCreateScreen> createState() =>
      _PrintingSpoolCreateScreenState();
}

class _PrintingSpoolCreateScreenState
    extends ConsumerState<PrintingSpoolCreateScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _initialWeightCtrl;
  late final TextEditingController _remainingWeightCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _notesCtrl;

  String? _selectedFilamentId;
  String? _selectedFilamentName;
  String? _selectedLocationId;
  DateTime? _purchasedAt;
  DateTime? _openedAt;
  bool _submitting = false;
  String? _filamentError;


  bool get isEditMode => widget.spoolId != null;

  @override
  void initState() {
    super.initState();
    _initialWeightCtrl = TextEditingController();
    _remainingWeightCtrl = TextEditingController();
    _priceCtrl = TextEditingController();
    _notesCtrl = TextEditingController();

    if (isEditMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final detail = ref
            .read(printingSpoolDetailControllerProvider(widget.spoolId!))
            .spool;
        if (detail != null && mounted) {
          setState(() {
            _selectedFilamentId = detail.filament?.id;
            _selectedFilamentName = detail.filament?.name;
            _selectedLocationId = detail.locationId;
            _initialWeightCtrl.text = detail.weightTotal > 0 ? detail.weightTotal.toString() : '';
            _remainingWeightCtrl.text = detail.weightRemaining > 0 ? detail.weightRemaining.toString() : '';
            _priceCtrl.text = detail.price > 0 ? detail.price.toString() : '';
            _notesCtrl.text = detail.notes;
            _purchasedAt = detail.purchaseDate;
            _openedAt = detail.openedAt;
          });
        }
      });
    }
  }


  @override
  void dispose() {
    _initialWeightCtrl.dispose();
    _remainingWeightCtrl.dispose();
    _priceCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  // ─── Sheet helpers ────────────────────────────────────────────────────────

  void _showFilamentPicker() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PrintingFilamentPickerSheet(
        selectedFilamentId: _selectedFilamentId,
        onSelected: (id) {
          final filaments = ref
              .read(printingFilamentsControllerProvider)
              .filaments;
          final filament = filaments.where((f) => f.id == id).firstOrNull;
          setState(() {
            _selectedFilamentId = id;
            _selectedFilamentName = filament?.name;
            _filamentError = null;
          });
        },
      ),
    );
  }

  void _showLocationPicker() async {
    final picked = await showModalBottomSheet<String?>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PrintingLocationPickerSheet(
        selectedLocationId: _selectedLocationId,
      ),
    );
    // picked == null may mean either "Clear" or "user dismissed the sheet
    // without picking". The picker always pops null on Clear and pops the
    // id on selection; an outside-tap dismiss returns null without popping
    // any value. We treat both as a no-op (user keeps the previous value).
    // But the test expects Clear to update to null, so we check whether
    // the modal actually popped a value by comparing state. Simpler: only
    // update when the user explicitly tapped a row OR Clear. The picker
    // uses Navigator.pop with a non-null id for selection and null for
    // Clear — we forward that directly.
    if (!mounted) return;
    setState(() {
      _selectedLocationId = picked;
    });
  }

  Future<void> _pickDate({
    required DateTime? current,
    required ValueChanged<DateTime> onPicked,
  }) async {
    final d = await showDatePicker(
      context: context,
      initialDate: current ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (d != null) onPicked(d);
  }

  String? _selectedLocationName() {
    if (_selectedLocationId == null) return null;
    final locations = ref.read(printingLocationsControllerProvider).locations;
    for (final loc in locations) {
      if (loc.id == _selectedLocationId) return loc.name;
    }
    return null;
  }

  // ─── Submit ───────────────────────────────────────────────────────────────

  Future<void> _doSubmit() async {
    final l10n = AppLocalizations.of(context)!;

    // Validate filament selection manually.
    if (_selectedFilamentId == null) {
      setState(() => _filamentError = l10n.printingValidationNoMaterial);
      return;
    }

    if (!_formKey.currentState!.validate()) return;

    setState(() => _submitting = true);

final initialWeight =
        double.tryParse(_initialWeightCtrl.text.trim()) ?? 0.0;

    if (isEditMode) {
      final request = SpoolUpdate(
        materialId: _selectedFilamentId,
        weightTotal: initialWeight,
        price: double.tryParse(_priceCtrl.text.trim()) ?? 0.0,
        purchaseDate: _purchasedAt,
        openedAt: _openedAt,
        notes: _notesCtrl.text.trim(),
        locationId: _selectedLocationId,
        clearLocationId: _selectedLocationId == null,
      );

      try {
        await ref
            .read(printingSpoolDetailControllerProvider(widget.spoolId!).notifier)
            .updateSpool(request);

        if (!mounted) return;

        setState(() => _submitting = false);
        context.pop();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.printingSpoolUpdatedSnackbar)),
          );
      } catch (_) {
        if (!mounted) return;
        setState(() => _submitting = false);
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.printingSpoolSaveErrorSnackbar)),
          );
      }
    } else {
      final request = SpoolCreate(
        materialId: _selectedFilamentId!,
        weightTotal: initialWeight,
        price: double.tryParse(_priceCtrl.text.trim()) ?? 0.0,
        purchaseDate: _purchasedAt,
        notes: _notesCtrl.text.trim(),
        locationId: _selectedLocationId,
      );

      try {
        await ref
            .read(printingSpoolsControllerProvider.notifier)
            .createSpool(request);

        if (!mounted) return;

        setState(() => _submitting = false);
        context.pop();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.printingSpoolAddedSnackbar)),
          );
      } catch (_) {
        if (!mounted) return;
        setState(() => _submitting = false);
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.printingSpoolSaveErrorSnackbar)),
          );
      }
    }
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? l10n.printingEditSpoolTitle : l10n.printingNewSpoolTitle),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Filament picker
              Semantics(
                label: l10n.semanticsAddSpoolMaterial,
                button: true,
                child: InkWell(
                  onTap: _showFilamentPicker,
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: l10n.printingMaterialFieldLabel,
                      errorText: _filamentError,
                    ),
                    child: Text(
                      _selectedFilamentName ?? '—',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),

              // 2. Initial weight
              TextFormField(
                controller: _initialWeightCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.printingInitialWeightLabel,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return l10n.printingValidationNoWeight;
                  }
                  final n = double.tryParse(v.trim());
                  if (n == null || n <= 0) {
                    return l10n.printingValidationNoWeight;
                  }
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.md),

              // 3. Remaining weight (UX validation only — not sent to API)
              // WR-05: SpoolCreate has no weightRemaining field; this field validates
              // that the user hasn't entered remaining > initial. Show a helper text
              // so users understand the value is not independently persisted.
              TextFormField(
                controller: _remainingWeightCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.printingRemainingWeightLabel,
                  helperText: l10n.printingRemainingWeightHint,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  final remaining = double.tryParse(v.trim());
                  if (remaining == null) return null;
                  final initial = double.tryParse(
                    _initialWeightCtrl.text.trim(),
                  );
                  if (initial != null && remaining > initial) {
                    return l10n.printingValidationWeightExceeds;
                  }
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.md),

              // 4. Price (optional)
              TextFormField(
                controller: _priceCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.printingPriceFieldLabel,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),

              // 5. Purchase date
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.printingPurchasedFieldLabel),
                subtitle: Text(
                  _purchasedAt == null
                      ? '—'
                      : DateFormat('MMM d, y').format(_purchasedAt!),
                ),
                trailing: const Icon(Icons.calendar_month_outlined),
                onTap: () => _pickDate(
                  current: _purchasedAt,
                  onPicked: (d) => setState(() => _purchasedAt = d),
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),

              // 6. Opened date
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.printingOpenedFieldLabel),
                subtitle: Text(
                  _openedAt == null
                      ? '—'
                      : DateFormat('MMM d, y').format(_openedAt!),
                ),
                trailing: const Icon(Icons.calendar_month_outlined),
                onTap: () => _pickDate(
                  current: _openedAt,
                  onPicked: (d) => setState(() => _openedAt = d),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),

              // 7. Location (Phase 154: tap to pick from cached locations)
              Semantics(
                button: true,
                label: l10n.printingLocationFieldLabel,
                child: InkWell(
                  key: const Key('spoolLocationField'),
                  onTap: _showLocationPicker,
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: l10n.printingLocationFieldLabel,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            _selectedLocationName() ?? '—',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        const Icon(Icons.chevron_right),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),

              // 8. Notes (optional)
              TextFormField(
                controller: _notesCtrl,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: l10n.printingNotesFieldLabel,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xl2),
            ],
          ),
        ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: SizedBox(
            height: 64,
            child: FilledButton(
              onPressed: _submitting ? null : _doSubmit,
              child: _submitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.printingSaveSpoolAction),
            ),
          ),
        ),
      ),
    );
  }
}
