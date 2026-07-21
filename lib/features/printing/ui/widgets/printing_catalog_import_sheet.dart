import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_color_picker_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_catalog_controller.dart';
import '../../data/printing_filaments_controller.dart';
import '../../data/printing_repository.dart';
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

  @override
  void initState() {
    super.initState();
    _name = TextEditingController();
    _material = TextEditingController();
    _density = TextEditingController();
    _diameter = TextEditingController();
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
            if (_error != null) ...[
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
    colors: _color != null && _color != widget.item.colorHex
        ? [_color!]
        : const [],
  );

  String? _different(String value, String original) {
    final trimmed = value.trim();
    return trimmed.isEmpty || trimmed == original ? null : trimmed;
  }

  double? _differentDouble(String value, double? original) {
    final trimmed = value.trim();
    final parsed = double.tryParse(trimmed);
    return parsed == null || parsed == original ? null : parsed;
  }

  Future<void> _submit() async {
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final result = await ref
          .read(printingRepositoryProvider)
          .importCatalogEntry(
            widget.item.id,
            ExternalFilamentImportRequest(
              name: _overrides().name,
              material: _overrides().material,
              density: _overrides().density,
              diameter: _overrides().diameter,
              colors: _overrides().colors,
            ),
          );
      if (mounted) Navigator.of(context).pop(result);
    } catch (error) {
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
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
