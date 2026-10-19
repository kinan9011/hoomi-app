import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../locations/data/taxonomy_controller.dart';
import '../../locations/models/location_models.dart';
import '../data/printing_filaments_controller.dart';
import '../data/printing_locations_controller.dart';
import '../data/printing_spools_controller.dart';
import '../data/printing_spool_detail_controller.dart';

import '../models/printing_models.dart';
import 'widgets/printing_filament_picker_sheet.dart';
import 'widgets/printing_location_picker_sheet.dart';
import 'widgets/printing_number_input.dart';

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
  bool _prefilled = false;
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
      // Prefill once the spool is available — immediately when coming from
      // the detail screen, or after the fetch when deep-linked to /edit.
      // listenManual also keeps the autoDispose detail provider alive.
      final provider = printingSpoolDetailControllerProvider(widget.spoolId!);
      ref.listenManual(provider, (_, next) {
        final spool = next.spool;
        if (spool != null && !_prefilled) setState(() => _prefill(spool));
      });
      final spool = ref.read(provider).spool;
      if (spool != null) _prefill(spool);
    }
  }

  void _prefill(SpoolOut detail) {
    _prefilled = true;
    _selectedFilamentId = detail.filament?.id;
    _selectedFilamentName = detail.filament?.name;
    _selectedLocationId = detail.locationId;
    _initialWeightCtrl.text = detail.weightTotal > 0
        ? _formatNumber(detail.weightTotal)
        : '';
    _priceCtrl.text = detail.price > 0 ? _formatNumber(detail.price) : '';
    _notesCtrl.text = detail.notes;
    _purchasedAt = detail.purchaseDate;
    _openedAt = detail.openedAt;
  }

  static String _formatNumber(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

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
    // null = dismissed without choosing: keep the current location.
    if (!mounted || picked == null) {
      return;
    }
    setState(() {
      _selectedLocationId = picked == kPrintingLocationCleared ? null : picked;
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
    if (d != null && mounted) {
      onPicked(d);
    }
  }

  String? _selectedLocationName() {
    final id = _selectedLocationId;
    if (id == null) {
      return null;
    }
    // The picker shows the full location tree, so resolve from it first
    // (covers nested locations); fall back to the flat printing list.
    String? findIn(List<LocationTreeNode> nodes) {
      for (final node in nodes) {
        if (node.id == id) return node.name;
        final hit = findIn(node.children);
        if (hit != null) return hit;
      }
      return null;
    }

    return findIn(ref.watch(taxonomyControllerProvider).locationTree) ??
        ref
            .watch(printingLocationsControllerProvider)
            .locations
            .where((loc) => loc.id == id)
            .map((loc) => loc.name)
            .firstOrNull;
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

    final initialWeight = parsePrintingDecimal(_initialWeightCtrl.text) ?? 0.0;
    final price = parsePrintingDecimal(_priceCtrl.text) ?? 0.0;

    if (isEditMode) {
      final request = SpoolUpdate(
        materialId: _selectedFilamentId,
        weightTotal: initialWeight,
        price: price,
        purchaseDate: _purchasedAt,
        openedAt: _openedAt,
        notes: _notesCtrl.text.trim(),
        locationId: _selectedLocationId,
        clearLocationId: _selectedLocationId == null,
      );

      final provider = printingSpoolDetailControllerProvider(widget.spoolId!);
      // updateSpool rethrows after setting mutationStatus; the status below
      // decides the feedback.
      try {
        await ref.read(provider.notifier).updateSpool(request);
      } catch (_) {}
      if (!mounted) {
        return;
      }
      setState(() => _submitting = false);
      final failed =
          ref.read(provider).mutationStatus == PrintingMutationStatus.failure;
      final messenger = ScaffoldMessenger.of(context);
      if (!failed) context.pop();
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              failed
                  ? l10n.printingSpoolSaveErrorSnackbar
                  : l10n.printingSpoolUpdatedSnackbar,
            ),
          ),
        );
    } else {
      // "Remaining" lets users add a partly used spool; the backend stores
      // it as weightUsed.
      final remaining = parsePrintingDecimal(_remainingWeightCtrl.text);
      final request = SpoolCreate(
        materialId: _selectedFilamentId!,
        weightTotal: initialWeight,
        weightUsed: remaining == null
            ? 0
            : (initialWeight - remaining).clamp(0.0, initialWeight),
        price: price,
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
        final messenger = ScaffoldMessenger.of(context);
        context.pop();
        messenger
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
          children: [
            Expanded(
              child: Text(
                label,
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  date == null
                      ? '—'
                      : DateFormat.yMMMd(
                          Localizations.localeOf(context).toString(),
                        ).format(date),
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
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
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
                            filled: false,
                            contentPadding: EdgeInsets.zero,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _selectedFilamentName ?? '—',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.bodyLarge?.copyWith(
                                    color: _selectedFilamentName == null
                                        ? colors.inkMuted
                                        : colors.ink,
                                  ),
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
                            filled: false,
                            contentPadding: EdgeInsets.zero,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _selectedLocationName() ?? '—',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.bodyLarge?.copyWith(
                                    color: _selectedLocationId == null
                                        ? colors.inkMuted
                                        : colors.ink,
                                  ),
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
                      inputFormatters: [printingDecimalFormatter],
                      decoration: InputDecoration(
                        labelText: l10n.printingInitialWeightLabel,
                        border: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.zero,
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return l10n.printingValidationNoWeight;
                        }
                        final n = parsePrintingDecimal(v);
                        if (n == null || n <= 0) {
                          return l10n.printingValidationNoWeight;
                        }
                        return null;
                      },
                    ),
                    // Remaining can't be PUT on edit (SpoolUpdate has no
                    // weightUsed) — consumption is recorded via Adjust weight.
                    if (!isEditMode) ...[
                      const Divider(height: HoomiSpacing.lg),
                      TextFormField(
                        controller: _remainingWeightCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [printingDecimalFormatter],
                        decoration: InputDecoration(
                          labelText: l10n.printingRemainingWeightLabel,
                          helperText: l10n.printingRemainingWeightHint,
                          helperStyle: textTheme.bodySmall?.copyWith(
                            color: colors.inkMuted,
                          ),
                          border: InputBorder.none,
                          filled: false,
                          contentPadding: EdgeInsets.zero,
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return null;
                          }
                          final remaining = parsePrintingDecimal(v);
                          if (remaining == null || remaining < 0) {
                            return l10n.printingWeightAdjustValidationPositive;
                          }
                          final initial = parsePrintingDecimal(
                            _initialWeightCtrl.text,
                          );
                          if (initial != null && remaining > initial) {
                            return l10n.printingValidationWeightExceeds;
                          }
                          return null;
                        },
                      ),
                    ],
                    const Divider(height: HoomiSpacing.lg),
                    TextFormField(
                      controller: _priceCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [printingDecimalFormatter],
                      decoration: InputDecoration(
                        labelText: l10n.printingPriceFieldLabel,
                        border: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.zero,
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return null;
                        final n = parsePrintingDecimal(v);
                        return n == null || n < 0
                            ? l10n.printingPriceInvalid
                            : null;
                      },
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
                        filled: false,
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
