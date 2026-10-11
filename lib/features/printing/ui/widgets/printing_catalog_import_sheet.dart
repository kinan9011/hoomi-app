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

Future<FilamentOut?> showPrintingCatalogImportSheet(
  BuildContext context,
  ExternalFilament item,
) => showModalBottomSheet<FilamentOut>(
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
              decoration: const InputDecoration(labelText: 'Name override'),
            ),
            TextField(
              controller: _material,
              decoration: const InputDecoration(labelText: 'Material override'),
            ),
            TextField(
              controller: _density,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'Density override'),
            ),
            TextField(
              controller: _diameter,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'Diameter override'),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FilledButton.tonal(
                  onPressed: _submitting
                      ? null
                      : () => Navigator.of(context).pop(),
                  child: Text(l10n.printingImportSheetCancel),
                ),
                const SizedBox(width: HoomiSpacing.sm),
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

  CatalogImportOverrides _overrides() => CatalogImportOverrides(
    name: _different(_name.text, widget.item.name),
    material: _different(_material.text, widget.item.material),
    density: _differentDouble(_density.text, widget.item.density),
    diameter: _differentDouble(_diameter.text, widget.item.diameter),
    // ponytail: always forward the catalog's color list unless the user
    // explicitly edited the swatch — sending `[]` would clear the multi-color
    // entry on the backend, matching Vue's `colors ?? target.colors` rule.
    colors: _color != null && _color != widget.item.colorHex
        ? [_color!]
        : List<String>.from(widget.item.colors),
  );

  String? _different(String value, String original) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return trimmed;
  }

  double? _differentDouble(String value, double? original) {
    final trimmed = value.trim();
    final parsed = double.tryParse(trimmed);
    return parsed;
  }

  Future<void> _submit() async {
    setState(() {
      _submitting = true;
      _error = null;
      _conflict = null;
    });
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
              name: _overrides().name,
              material: _overrides().material,
              density: _overrides().density,
              diameter: _overrides().diameter,
              colors: _overrides().colors,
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
      if (mounted) Navigator.of(context).pop(result);
    } on FilamentNameConflictException catch (conflict) {
      if (mounted) setState(() => _conflict = conflict);
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  void _openExisting() {
    Navigator.of(context).pop(_conflict!.existing);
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
  Widget build(BuildContext context) => Wrap(
    spacing: HoomiSpacing.lg,
    runSpacing: HoomiSpacing.sm,
    children: [
      _Value(label: 'Name', value: item.name),
      _Value(label: 'Manufacturer', value: item.manufacturer),
      _Value(label: 'Material', value: item.material),
      _Value(label: 'Density', value: item.density?.toStringAsFixed(2) ?? '—'),
      _Value(
        label: 'Diameter',
        value: item.diameter?.toStringAsFixed(1) ?? '—',
      ),
      _Value(
        label: 'Color',
        value: item.colorHex ?? '—',
        swatch: item.colorHex == null ? colors.info : null,
      ),
    ],
  );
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
        Text(label, style: Theme.of(context).textTheme.labelMedium),
        Row(
          children: [
            if (swatch != null) ...[
              Container(width: 16, height: 16, color: swatch),
              const SizedBox(width: 4),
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
    final title = stale
        ? l10n.printingImportStaleProblem
        : duplicate
        ? l10n.printingImportDuplicateProblem
        : l10n.printingImportDuplicateProblem;
    final solution = stale
        ? l10n.printingImportStaleSolution
        : l10n.printingImportDuplicateSolution;
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      color: (stale ? Colors.orange : Theme.of(context).colorScheme.error)
          .withOpacity(.12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(solution),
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
    final diffs = _diffs(candidate, existing);
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: errorColor.withOpacity(.08),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: errorColor.withOpacity(.3)),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (diffs.isNotEmpty)
                FilledButton.tonal(
                  onPressed: onImportAsNew,
                  child: Text(l10n.printingImportNameConflictImportAsNew),
                ),
              const SizedBox(width: HoomiSpacing.sm),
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

  List<_Diff> _diffs(CatalogCandidate candidate, FilamentOut existing) {
    final diffs = <_Diff>[];
    if (candidate.diameter != existing.diameter) {
      diffs.add(
        _Diff(
          label: 'Diameter',
          candidateText: '${candidate.diameter.toStringAsFixed(2)} mm',
          existingText: '${existing.diameter?.toStringAsFixed(2) ?? '—'} mm',
        ),
      );
    }
    if (candidate.netWeight != null &&
        candidate.netWeight != existing.netWeight) {
      diffs.add(
        _Diff(
          label: 'Net weight',
          candidateText: '${candidate.netWeight!.toStringAsFixed(0)} g',
          existingText: '${existing.netWeight?.toStringAsFixed(0) ?? '—'} g',
        ),
      );
    }
    if (candidate.spoolWeight != null &&
        candidate.spoolWeight != existing.spoolWeight) {
      diffs.add(
        _Diff(
          label: 'Spool weight',
          candidateText: '${candidate.spoolWeight!.toStringAsFixed(0)} g',
          existingText: '${existing.spoolWeight?.toStringAsFixed(0) ?? '—'} g',
        ),
      );
    }
    if (candidate.material != existing.material) {
      diffs.add(
        _Diff(
          label: 'Material',
          candidateText: candidate.material,
          existingText: existing.material,
        ),
      );
    }
    if (!_listEquals(candidate.colors, existing.colors)) {
      diffs.add(
        _Diff(
          label: 'Colors',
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
        Text(label, style: Theme.of(context).textTheme.labelMedium),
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
