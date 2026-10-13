import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_catalog_controller.dart';
import '../../data/printing_manufacturers_controller.dart';
import '../../data/printing_repository.dart';
import '../../exceptions.dart';
import '../../models/printing_models.dart';
import 'printing_number_input.dart';

/// [imported] is false when the user picked "Open existing" on a name
/// conflict — the caller must not announce an import in that case.
typedef PrintingCatalogImportResult = ({FilamentOut filament, bool imported});

Future<PrintingCatalogImportResult?> showPrintingCatalogImportSheet(
  BuildContext context,
  ExternalFilament item,
) => showModalBottomSheet<PrintingCatalogImportResult>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(HoomiSpacing.radiusLg),
    ),
  ),
  builder: (_) => PrintingCatalogImportSheet(item: item),
);

class PrintingCatalogImportSheet extends ConsumerStatefulWidget {
  const PrintingCatalogImportSheet({super.key, required this.item});
  final ExternalFilament item;

  @override
  ConsumerState<PrintingCatalogImportSheet> createState() =>
      _PrintingCatalogImportSheetState();
}

class _PrintingCatalogImportSheetState
    extends ConsumerState<PrintingCatalogImportSheet> {
  late final TextEditingController _name;
  late final TextEditingController _material;
  late final TextEditingController _density;
  late final TextEditingController _diameter;
  String? _color;
  String? _densityError;
  String? _diameterError;
  bool _submitting = false;
  Object? _error;
  FilamentNameConflictException? _conflict;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.item.name);
    _material = TextEditingController(text: widget.item.material);
    _density = TextEditingController(
      text: widget.item.density?.toString() ?? '',
    );
    _diameter = TextEditingController(
      text: widget.item.diameter?.toString() ?? '',
    );
    _color = widget.item.colorHex;
  }

  @override
  void dispose() {
    _name.dispose();
    _material.dispose();
    _density.dispose();
    _diameter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: EdgeInsets.only(
        left: HoomiSpacing.md,
        right: HoomiSpacing.md,
        bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.printingImportSheetTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            Text(
              l10n.printingImportSheetSubtitle(
                widget.item.manufacturer,
                widget.item.material,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.printingImportSheetPreviewLabel,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            _Preview(item: widget.item, colors: colors),
            const SizedBox(height: HoomiSpacing.lg),
            Text(
              l10n.printingImportSheetOverrideHeader,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              l10n.printingImportSheetOverrideHelper,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _name,
              decoration: InputDecoration(labelText: l10n.printingFilamentName),
            ),
            TextField(
              controller: _material,
              decoration: InputDecoration(
                labelText: l10n.printingFilamentMaterial,
              ),
            ),
            TextField(
              controller: _density,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: l10n.printingFilamentDensity,
                errorText: _densityError,
              ),
            ),
            TextField(
              controller: _diameter,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: l10n.printingFilamentDiameter,
                errorText: _diameterError,
              ),
            ),
            HoomiColorPickerField(
              value: _color ?? '#000000',
              onChanged: (value) => setState(() => _color = value),
            ),
            Text(
              l10n.printingImportSheetColorHelper,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (_conflict != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              _ConflictView(
                conflict: _conflict!,
                l10n: l10n,
                onOpenExisting: _openExisting,
                onImportAsNew: _importAsNew,
              ),
            ] else if (_error != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              _ErrorBanner(
                error: _error!,
                l10n: l10n,
                onRefresh: _refreshCatalog,
              ),
            ],
            const SizedBox(height: HoomiSpacing.lg),
            // OverflowBar stacks the buttons when long labels don't fit.
            OverflowBar(
              alignment: MainAxisAlignment.end,
              overflowAlignment: OverflowBarAlignment.end,
              spacing: HoomiSpacing.sm,
              overflowSpacing: HoomiSpacing.sm,
              children: [
                FilledButton.tonal(
                  onPressed: _submitting
                      ? null
                      : () => Navigator.of(context).pop(),
                  child: Text(l10n.printingImportSheetCancel),
                ),
                FilledButton(
                  onPressed: _submitting ? null : _submit,
                  child: Text(
                    _submitting
                        ? l10n.printingImportSheetSubmitting
                        : l10n.printingImportSheetSubmit,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String? _text(String value) => value.trim().isEmpty ? null : value.trim();

  String? _numError(String raw) {
    if (raw.trim().isEmpty) return null;
    final n = parsePrintingDecimal(raw);
    return n == null || n <= 0
        ? AppLocalizations.of(context)!.printingFilamentFormNumberInvalid
        : null;
  }

  Future<void> _submit() async {
    // Invalid numbers used to be dropped silently (and "1,75" counted as
    // invalid); now both separators parse and bad input blocks submit.
    final densityError = _numError(_density.text);
    final diameterError = _numError(_diameter.text);
    setState(() {
      _densityError = densityError;
      _diameterError = diameterError;
    });
    if (densityError != null || diameterError != null) return;

    setState(() {
      _submitting = true;
      _error = null;
      _conflict = null;
    });
    final navigator = Navigator.of(context);
    try {
      final result = await ref
          .read(printingRepositoryProvider)
          .importCatalogEntry(
            // ponytail: backend distinguishes `id` (catalog DB UUID) from
            // `externalId` (upstream SKU). The import endpoint URL expects
            // the SKU — falling back to `id` covers pre-mirror legacy rows
            // whose `externalId` is empty.
            (widget.item.externalId?.isNotEmpty ?? false)
                ? widget.item.externalId!
                : widget.item.id,
            ExternalFilamentImportRequest(
              name: _text(_name.text),
              material: _text(_material.text),
              density: parsePrintingDecimal(_density.text),
              diameter: parsePrintingDecimal(_diameter.text),
              // ponytail: always forward the catalog's color list unless the
              // user explicitly edited the swatch — sending `[]` would clear
              // the multi-color entry on the backend, matching Vue's
              // `colors ?? target.colors` rule.
              colors: _color != null && _color != widget.item.colorHex
                  ? [_color!]
                  : List<String>.from(widget.item.colors),
            ),
            sourceId: widget.item.sourceId,
          );
      // ponytail: refresh the manufacturers cache *before* popping so the
      // caller (materials screen) can open the edit dialog with an up-to-date
      // dropdown list. The catalog import may have match-or-created a
      // manufacturer server-side without publishing the event.
      await ref
          .read(printingManufacturersControllerProvider.notifier)
          .refresh();
      if (mounted) navigator.pop((filament: result, imported: true));
    } on FilamentNameConflictException catch (conflict) {
      if (mounted) setState(() => _conflict = conflict);
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  void _openExisting() {
    Navigator.of(context).pop((filament: _conflict!.existing, imported: false));
  }

  Future<void> _importAsNew() async {
    final candidate = _conflict!.candidate;
    final existing = _conflict!.existing;
    // ponytail: when the candidate already differs from the existing on at
    // least one identifying field (diameter or netWeight), append that
    // disambiguator to the name so the user can spot it later. Otherwise
    // (truly identical entry) keep the user's current name — the user can
    // edit the text field before pressing again.
    final rename = candidate.diameter != existing.diameter
        ? '${candidate.name} (${candidate.diameter.toStringAsFixed(2)}mm)'
        : candidate.netWeight != null &&
              candidate.netWeight != existing.netWeight
        ? '${candidate.name} (${candidate.netWeight!.toStringAsFixed(0)}g)'
        : null;
    setState(() {
      if (rename != null) _name.text = rename;
      _conflict = null;
      _error = null;
    });
  }

  void _refreshCatalog() {
    ref.read(printingCatalogControllerProvider.notifier).refresh();
    Navigator.of(context).pop();
  }
}

class _Preview extends StatelessWidget {
  const _Preview({required this.item, required this.colors});
  final ExternalFilament item;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hex =
        item.colorHex ?? (item.colors.isEmpty ? null : item.colors.first);
    return Wrap(
      spacing: HoomiSpacing.lg,
      runSpacing: HoomiSpacing.sm,
      children: [
        _Value(label: l10n.printingFilamentName, value: item.name),
        _Value(
          label: l10n.printingFilamentManufacturer,
          value: item.manufacturer,
        ),
        _Value(label: l10n.printingFilamentMaterial, value: item.material),
        _Value(
          label: l10n.printingFilamentDensity,
          value: item.density == null
              ? '—'
              : printingNum(context, item.density!),
        ),
        _Value(
          label: l10n.printingFilamentDiameter,
          value: item.diameter == null
              ? '—'
              : printingNum(context, item.diameter!),
        ),
        _Value(
          label: l10n.printingFilamentColor,
          value: hex ?? '—',
          // Swatch shows the actual catalog color (it used to show the info
          // color only when there was *no* color).
          swatch: hex == null ? null : hexStringToColor(hex),
        ),
      ],
    );
  }
}

class _Value extends StatelessWidget {
  const _Value({required this.label, required this.value, this.swatch});
  final String label;
  final String value;
  final Color? swatch;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 140,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.labelMedium,
        ),
        Row(
          children: [
            if (swatch != null) ...[
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: swatch,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
            ],
            Expanded(child: Text(value, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ],
    ),
  );
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({
    required this.error,
    required this.l10n,
    required this.onRefresh,
  });
  final Object error;
  final AppLocalizations l10n;
  final VoidCallback onRefresh;
  @override
  Widget build(BuildContext context) {
    final stale = error is NotFoundException;
    final duplicate =
        error is ValidationException &&
        (error as ValidationException).message.toLowerCase().contains(
          'external',
        );
    // Non-duplicate failures (network, server) used to be reported as
    // "already linked", which sent users looking for a non-existent copy.
    final title = stale
        ? l10n.printingImportStaleProblem
        : duplicate
        ? l10n.printingImportDuplicateProblem
        : l10n.printingImportSheetErrorGeneric;
    final solution = stale
        ? l10n.printingImportStaleSolution
        : duplicate
        ? l10n.printingImportDuplicateSolution
        : null;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: (stale ? colors.warning : colors.danger).withValues(alpha: .12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          if (solution != null) Text(solution),
          if (stale)
            TextButton(
              onPressed: onRefresh,
              child: Text(l10n.printingImportStaleCta),
            ),
        ],
      ),
    );
  }
}

class _ConflictView extends StatelessWidget {
  const _ConflictView({
    required this.conflict,
    required this.l10n,
    required this.onOpenExisting,
    required this.onImportAsNew,
  });

  final FilamentNameConflictException conflict;
  final AppLocalizations l10n;
  final VoidCallback onOpenExisting;
  final VoidCallback onImportAsNew;

  @override
  Widget build(BuildContext context) {
    final candidate = conflict.candidate;
    final existing = conflict.existing;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final errorColor = Theme.of(context).colorScheme.error;
    final diffs = _diffs(context, candidate, existing);
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: errorColor.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: errorColor.withValues(alpha: .3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.printingImportNameConflictTitle(existing.name),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(l10n.printingImportNameConflictBody),
          if (diffs.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            for (final diff in diffs)
              Padding(
                padding: const EdgeInsets.only(top: HoomiSpacing.xs),
                child: _DiffRow(
                  label: diff.label,
                  candidate: diff.candidateText,
                  existing: diff.existingText,
                  colors: colors,
                ),
              ),
          ],
          const SizedBox(height: HoomiSpacing.md),
          OverflowBar(
            alignment: MainAxisAlignment.end,
            overflowAlignment: OverflowBarAlignment.end,
            spacing: HoomiSpacing.sm,
            overflowSpacing: HoomiSpacing.sm,
            children: [
              if (diffs.isNotEmpty)
                FilledButton.tonal(
                  onPressed: onImportAsNew,
                  child: Text(l10n.printingImportNameConflictImportAsNew),
                ),
              FilledButton(
                onPressed: onOpenExisting,
                child: Text(l10n.printingImportNameConflictOpenExisting),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<_Diff> _diffs(
    BuildContext context,
    CatalogCandidate candidate,
    FilamentOut existing,
  ) {
    String fmt(double v, [int d = 2]) => printingNum(context, v, d);
    final diffs = <_Diff>[];
    if (candidate.diameter != existing.diameter) {
      diffs.add(
        _Diff(
          label: l10n.printingFilamentDiameter,
          candidateText: fmt(candidate.diameter),
          existingText: existing.diameter == null
              ? '—'
              : fmt(existing.diameter!),
        ),
      );
    }
    if (candidate.netWeight != null &&
        candidate.netWeight != existing.netWeight) {
      diffs.add(
        _Diff(
          label: l10n.printingFilamentFormNetWeight,
          candidateText: fmt(candidate.netWeight!, 0),
          existingText: existing.netWeight == null
              ? '—'
              : fmt(existing.netWeight!, 0),
        ),
      );
    }
    if (candidate.spoolWeight != null &&
        candidate.spoolWeight != existing.spoolWeight) {
      diffs.add(
        _Diff(
          label: l10n.printingFilamentFormSpoolWeight,
          candidateText: fmt(candidate.spoolWeight!, 0),
          existingText: existing.spoolWeight == null
              ? '—'
              : fmt(existing.spoolWeight!, 0),
        ),
      );
    }
    if (candidate.material != existing.material) {
      diffs.add(
        _Diff(
          label: l10n.printingFilamentMaterial,
          candidateText: candidate.material,
          existingText: existing.material,
        ),
      );
    }
    if (!_listEquals(candidate.colors, existing.colors)) {
      diffs.add(
        _Diff(
          label: l10n.printingFilamentColor,
          candidateText: candidate.colors.join(', '),
          existingText: existing.colors.join(', '),
        ),
      );
    }
    return diffs;
  }

  static bool _listEquals(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

class _Diff {
  const _Diff({
    required this.label,
    required this.candidateText,
    required this.existingText,
  });
  final String label;
  final String candidateText;
  final String existingText;
}

class _DiffRow extends StatelessWidget {
  const _DiffRow({
    required this.label,
    required this.candidate,
    required this.existing,
    required this.colors,
  });
  final String label;
  final String candidate;
  final String existing;
  final HoomiColors colors;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.labelMedium,
        ),
        Row(
          children: [
            Expanded(
              child: Text(
                candidate,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Icon(Icons.arrow_forward, size: 14, color: colors.inkMuted),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(child: Text(existing)),
          ],
        ),
      ],
    );
  }
}
