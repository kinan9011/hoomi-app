import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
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
            _initialWeightCtrl.text = detail.weightTotal > 0
                ? detail.weightTotal.toString()
                : '';
            _remainingWeightCtrl.text = detail.weightRemaining > 0
                ? detail.weightRemaining.toString()
                : '';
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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) =>
          PrintingLocationPickerSheet(selectedLocationId: _selectedLocationId),
    );
    if (!mounted) {
      return;
    }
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
    if (d != null) {
      onPicked(d);
    }
  }

  String? _selectedLocationName() {
    if (_selectedLocationId == null) {
      return null;
    }
    final locations = ref.read(printingLocationsControllerProvider).locations;
    for (final loc in locations) {
      if (loc.id == _selectedLocationId) {
        return loc.name;
      }
    }
    return null;
  }

  // ─── Submit ───────────────────────────────────────────────────────────────

  Future<void> _doSubmit() async {
    final l10n = AppLocalizations.of(context)!;

    if (_selectedFilamentId == null) {
      setState(() => _filamentError = l10n.printingValidationNoMaterial);
      return;
    }

    if (!_formKey.currentState!.validate()) {
      return;
    }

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
            .read(
              printingSpoolDetailControllerProvider(widget.spoolId!).notifier,
            )
            .updateSpool(request);

        if (!mounted) {
          return;
        }

        setState(() => _submitting = false);
        context.pop();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.printingSpoolUpdatedSnackbar)),
          );
      } catch (_) {
        if (!mounted) {
          return;
        }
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

        if (!mounted) {
          return;
        }

        setState(() => _submitting = false);
        context.pop();
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(l10n.printingSpoolAddedSnackbar)),
          );
      } catch (_) {
        if (!mounted) {
          return;
        }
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

  Widget _buildFieldGroup(List<Widget> children, HoomiColors colors) {
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colors.hairline),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _buildDateRow({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
    required HoomiColors colors,
    required TextTheme textTheme,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: HoomiSpacing.sm,
          horizontal: HoomiSpacing.xs,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
            ),
            Row(
              children: [
                Text(
                  date == null ? '—' : DateFormat('MMM d, y').format(date),
                  style: textTheme.bodyLarge?.copyWith(color: colors.inkMuted),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Icon(
                  Icons.calendar_month_outlined,
                  color: colors.inkMuted,
                  size: 20,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.surfaceAlt,
      appBar: AppBar(
        title: Text(
          isEditMode ? l10n.printingEditSpoolTitle : l10n.printingNewSpoolTitle,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        backgroundColor: colors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: ListView(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                children: [
                  // 1. Core info
                  _buildFieldGroup([
                    Semantics(
                      label: l10n.semanticsAddSpoolMaterial,
                      button: true,
                      child: InkWell(
                        onTap: _showFilamentPicker,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusMd,
                        ),
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: l10n.printingMaterialFieldLabel,
                            errorText: _filamentError,
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _selectedFilamentName ?? '—',
                                style: textTheme.bodyLarge?.copyWith(
                                  color: _selectedFilamentName == null
                                      ? colors.inkMuted
                                      : colors.ink,
                                ),
                              ),
                              Icon(
                                Icons.arrow_drop_down,
                                color: colors.inkMuted,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const Divider(height: HoomiSpacing.lg),
                    Semantics(
                      button: true,
                      label: l10n.printingLocationFieldLabel,
                      child: InkWell(
                        key: const Key('spoolLocationField'),
                        onTap: _showLocationPicker,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusMd,
                        ),
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: l10n.printingLocationFieldLabel,
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _selectedLocationName() ?? '—',
                                style: textTheme.bodyLarge?.copyWith(
                                  color: _selectedLocationId == null
                                      ? colors.inkMuted
                                      : colors.ink,
                                ),
                              ),
                              Icon(
                                Icons.arrow_drop_down,
                                color: colors.inkMuted,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ], colors),

                  const SizedBox(height: HoomiSpacing.lg),

                  // 2. Numbers
                  _buildFieldGroup([
                    TextFormField(
                      controller: _initialWeightCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.printingInitialWeightLabel,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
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
                    const Divider(height: HoomiSpacing.lg),
                    TextFormField(
                      controller: _remainingWeightCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.printingRemainingWeightLabel,
                        helperText: l10n.printingRemainingWeightHint,
                        helperStyle: textTheme.bodySmall?.copyWith(
                          color: colors.inkMuted,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return null;
                        }
                        final remaining = double.tryParse(v.trim());
                        if (remaining == null) {
                          return null;
                        }
                        final initial = double.tryParse(
                          _initialWeightCtrl.text.trim(),
                        );
                        if (initial != null && remaining > initial) {
                          return l10n.printingValidationWeightExceeds;
                        }
                        return null;
                      },
                    ),
                    const Divider(height: HoomiSpacing.lg),
                    TextFormField(
                      controller: _priceCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.printingPriceFieldLabel,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ], colors),

                  const SizedBox(height: HoomiSpacing.lg),

                  // 3. Dates
                  _buildFieldGroup([
                    _buildDateRow(
                      label: l10n.printingPurchasedFieldLabel,
                      date: _purchasedAt,
                      colors: colors,
                      textTheme: textTheme,
                      onTap: () => _pickDate(
                        current: _purchasedAt,
                        onPicked: (d) => setState(() => _purchasedAt = d),
                      ),
                    ),
                    const Divider(height: HoomiSpacing.sm),
                    _buildDateRow(
                      label: l10n.printingOpenedFieldLabel,
                      date: _openedAt,
                      colors: colors,
                      textTheme: textTheme,
                      onTap: () => _pickDate(
                        current: _openedAt,
                        onPicked: (d) => setState(() => _openedAt = d),
                      ),
                    ),
                  ], colors),

                  const SizedBox(height: HoomiSpacing.lg),

                  // 4. Notes
                  _buildFieldGroup([
                    TextFormField(
                      controller: _notesCtrl,
                      maxLines: 3,
                      decoration: InputDecoration(
                        labelText: l10n.printingNotesFieldLabel,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ], colors),

                  const SizedBox(
                    height: HoomiSpacing.xl2 * 2,
                  ), // Extra padding for bottom bar
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          decoration: BoxDecoration(
            color: colors.surface,
            boxShadow: [
              BoxShadow(
                color: colors.ink.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      onPressed: _submitting ? null : _doSubmit,
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusLg,
                          ),
                        ),
                      ),
                      child: _submitting
                          ? SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  colors.surface,
                                ),
                              ),
                            )
                          : Text(
                              l10n.printingSaveSpoolAction,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
