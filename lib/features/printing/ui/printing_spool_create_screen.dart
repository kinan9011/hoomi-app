import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_filaments_controller.dart';
import '../data/printing_spools_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_filament_picker_sheet.dart';

/// Screen for creating a new filament spool.
///
/// Uses [SpoolCreate] to submit to the API via [PrintingSpoolsController].
class PrintingSpoolCreateScreen extends ConsumerStatefulWidget {
  const PrintingSpoolCreateScreen({super.key});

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

  @override
  void initState() {
    super.initState();
    _initialWeightCtrl = TextEditingController();
    _remainingWeightCtrl = TextEditingController();
    _priceCtrl = TextEditingController();
    _notesCtrl = TextEditingController();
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

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.printingNewSpoolTitle),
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

              // 7. Location (disabled — no location picker in scope)
              InputDecorator(
                decoration: InputDecoration(
                  labelText: l10n.printingLocationFieldLabel,
                ),
                child: Text(
                  '—',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).disabledColor,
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
