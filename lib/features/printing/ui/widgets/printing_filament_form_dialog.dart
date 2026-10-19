import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_color_picker_field.dart';
import '../../data/printing_filaments_controller.dart';
import '../../data/printing_manufacturers_controller.dart';
import '../../models/printing_models.dart';
import '../../../../l10n/app_localizations.dart';
import 'printing_number_input.dart';

/// AlertDialog for creating or editing a filament/material entry.
/// Includes a [SegmentedButton] to toggle between filament and resin types.
/// Sectioned: Basics / Color / Metadata / Filament or Resin / Costs & notes.
class PrintingFilamentFormDialog extends ConsumerStatefulWidget {
  const PrintingFilamentFormDialog({super.key, this.existing});

  final FilamentOut? existing;

  @override
  ConsumerState<PrintingFilamentFormDialog> createState() =>
      _PrintingFilamentFormDialogState();
}

class _PrintingFilamentFormDialogState
    extends ConsumerState<PrintingFilamentFormDialog> {
  static const _maxColors = 5;

  final _formKey = GlobalKey<FormState>();

  // Basics
  late final TextEditingController _nameCtrl;
  late final TextEditingController _materialCtrl;
  late final TextEditingController _densityCtrl;
  String? _manufacturerId;
  String _type = 'filament';

  // Color
  late final TextEditingController _colorNameCtrl;
  List<String> _colors = [];

  // Filament temps
  late final TextEditingController _diameterCtrl;
  late final TextEditingController _printTempMinCtrl;
  late final TextEditingController _printTempMaxCtrl;
  late final TextEditingController _bedTempMinCtrl;
  late final TextEditingController _bedTempMaxCtrl;

  // Resin
  late final TextEditingController _wavelengthCtrl;
  late final TextEditingController _exposureTimeCtrl;
  late final TextEditingController _bottomExposureCtrl;
  late final TextEditingController _viscosityCtrl;

  // Costs/misc
  late final TextEditingController _priceCtrl;
  late final TextEditingController _netWeightCtrl;
  late final TextEditingController _spoolWeightCtrl;
  late final TextEditingController _articleNumberCtrl;

  // Notes
  late final TextEditingController _commentCtrl;

  // Metadata (Phase 149)
  MultiColorDirection? _multiColorDirection;
  Finish? _finish;
  Pattern? _pattern;
  bool? _translucent;
  bool? _glow;
  final TextEditingController _externalIdController = TextEditingController();
  String? _externalIdError;

  bool _submitting = false;

  bool get _isEditing => widget.existing != null;
  bool get _isResin => _type == 'resin';

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    String text(Object? v) => v?.toString() ?? '';
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _materialCtrl = TextEditingController(text: e?.material ?? '');
    _densityCtrl = TextEditingController(
      text: e != null ? e.density.toString() : '1.24',
    );
    _manufacturerId = e?.manufacturerId;
    _type = e?.type ?? 'filament';

    _colorNameCtrl = TextEditingController(text: e?.colorName ?? '');
    _colors = List.of(e?.colors ?? const <String>[]);

    // Defaults only for new entries — editing must not silently fill in a
    // value the user never set.
    _diameterCtrl = TextEditingController(
      text: e == null ? '1.75' : text(e.diameter),
    );
    _printTempMinCtrl = TextEditingController(text: text(e?.printTempMin));
    _printTempMaxCtrl = TextEditingController(text: text(e?.printTempMax));
    _bedTempMinCtrl = TextEditingController(text: text(e?.bedTempMin));
    _bedTempMaxCtrl = TextEditingController(text: text(e?.bedTempMax));

    _wavelengthCtrl = TextEditingController(
      text: e == null ? '405' : text(e.wavelength),
    );
    _exposureTimeCtrl = TextEditingController(text: text(e?.exposureTime));
    _bottomExposureCtrl = TextEditingController(
      text: text(e?.bottomExposureTime),
    );
    _viscosityCtrl = TextEditingController(text: text(e?.viscosity));

    _priceCtrl = TextEditingController(text: text(e?.price));
    _netWeightCtrl = TextEditingController(text: text(e?.netWeight));
    _spoolWeightCtrl = TextEditingController(text: text(e?.spoolWeight));
    _articleNumberCtrl = TextEditingController(text: e?.articleNumber ?? '');
    _commentCtrl = TextEditingController(text: e?.comment ?? '');

    // Metadata (Phase 149)
    _multiColorDirection = e?.multiColorDirection;
    _finish = e?.finish;
    _pattern = e?.pattern;
    _translucent = e?.translucent;
    _glow = e?.glow;
    _externalIdController.text = e?.externalId ?? '';

    // ponytail: when editing a filament whose manufacturer was just created
    // upstream (catalog import, backend match-or-create) the cached
    // manufacturers list may not yet contain its ID. Without a refresh, the
    // DropdownButtonFormField invariant in `material/dropdown.dart:1830` fires
    // ("zero or 2 or more matching items"). Refresh defensively after the
    // first frame so any new ID is loaded before the dropdown is built.
    if (_manufacturerId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final list = ref
            .read(printingManufacturersControllerProvider)
            .manufacturers;
        if (list.any((m) => m.id == _manufacturerId)) return;
        ref.read(printingManufacturersControllerProvider.notifier).refresh();
      });
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _materialCtrl.dispose();
    _densityCtrl.dispose();
    _colorNameCtrl.dispose();
    _diameterCtrl.dispose();
    _printTempMinCtrl.dispose();
    _printTempMaxCtrl.dispose();
    _bedTempMinCtrl.dispose();
    _bedTempMaxCtrl.dispose();
    _wavelengthCtrl.dispose();
    _exposureTimeCtrl.dispose();
    _bottomExposureCtrl.dispose();
    _viscosityCtrl.dispose();
    _priceCtrl.dispose();
    _netWeightCtrl.dispose();
    _spoolWeightCtrl.dispose();
    _articleNumberCtrl.dispose();
    _commentCtrl.dispose();
    _externalIdController.dispose();
    super.dispose();
  }

  // Accepts "1.75" and "1,75"; validators guarantee the text is a number.
  double? _num(TextEditingController c) => parsePrintingDecimal(c.text);
  int? _int(TextEditingController c) => _num(c)?.round();

  String? _numError(String? v, {bool integer = false}) {
    final t = (v ?? '').trim();
    if (t.isEmpty) return null;
    final n = parsePrintingDecimal(t);
    if (n == null || n < 0 || (integer && n != n.roundToDouble())) {
      return AppLocalizations.of(context)!.printingFilamentFormNumberInvalid;
    }
    return null;
  }

  String? _rangeError(TextEditingController min, TextEditingController max) {
    final lo = _num(min);
    final hi = _num(max);
    if (lo != null && hi != null && hi < lo) {
      return AppLocalizations.of(context)!.printingFilamentFormTempRangeInvalid;
    }
    return null;
  }

  void _onColorsChanged(List<String> newColors) {
    setState(() {
      _colors = newColors;
      if (newColors.length < 2) _multiColorDirection = null;
    });
  }

  void _addColor(String hex) {
    final clean = hex.trim();
    // The picker re-emits its initial color on Cancel, so ignore duplicates.
    if (clean.isEmpty || _colors.contains(clean)) return;
    if (_colors.length >= _maxColors) return;
    _onColorsChanged([..._colors, clean]);
  }

  Future<void> _doSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;

    // externalId normalization (Decision 2 from CONTEXT.md)
    final rawExternalId = _externalIdController.text.trim();
    final externalId = rawExternalId.isEmpty ? null : rawExternalId;
    if (externalId != null && externalId.length > 255) {
      setState(() => _externalIdError = l10n.printingExternalIdTooLong);
      return;
    }

    setState(() => _submitting = true);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final name = _nameCtrl.text.trim();
    final material = _materialCtrl.text.trim().isEmpty
        ? (_isResin ? 'resin' : 'filament')
        : _materialCtrl.text.trim();
    final density = _num(_densityCtrl) ?? 1.24;
    final colors = _colors.toList(growable: false);
    final colorName = _colorNameCtrl.text.trim();
    final type = _isResin ? 'resin' : 'filament';
    final comment = _commentCtrl.text;
    final articleNumber = _articleNumberCtrl.text.trim().isEmpty
        ? null
        : _articleNumberCtrl.text.trim();
    // Type-specific fields are only sent for the selected type; the hidden
    // section's defaults (1.75 mm / 405 nm) must not leak into the record.
    final diameter = _isResin ? null : _num(_diameterCtrl);
    final printTempMin = _isResin ? null : _int(_printTempMinCtrl);
    final printTempMax = _isResin ? null : _int(_printTempMaxCtrl);
    final bedTempMin = _isResin ? null : _int(_bedTempMinCtrl);
    final bedTempMax = _isResin ? null : _int(_bedTempMaxCtrl);
    final wavelength = _isResin ? _int(_wavelengthCtrl) : null;
    final exposureTime = _isResin ? _num(_exposureTimeCtrl) : null;
    final bottomExposureTime = _isResin ? _num(_bottomExposureCtrl) : null;
    final viscosity = _isResin ? _num(_viscosityCtrl) : null;

    try {
      final notifier = ref.read(printingFilamentsControllerProvider.notifier);

      if (_isEditing) {
        await notifier.updateFilament(
          widget.existing!.id,
          FilamentUpdate(
            name: name,
            material: material,
            manufacturerId: _manufacturerId,
            colorName: colorName,
            colors: colors,
            diameter: diameter,
            printTempMin: printTempMin,
            printTempMax: printTempMax,
            bedTempMin: bedTempMin,
            bedTempMax: bedTempMax,
            density: density,
            type: type,
            wavelength: wavelength,
            exposureTime: exposureTime,
            bottomExposureTime: bottomExposureTime,
            viscosity: viscosity,
            price: _num(_priceCtrl),
            netWeight: _num(_netWeightCtrl),
            spoolWeight: _num(_spoolWeightCtrl),
            articleNumber: articleNumber,
            comment: comment,
            multiColorDirection: _multiColorDirection,
            finish: _finish,
            pattern: _pattern,
            translucent: _translucent,
            glow: _glow,
            externalId: externalId,
          ),
        );
      } else {
        await notifier.createFilament(
          FilamentCreate(
            name: name,
            material: material,
            manufacturerId: _manufacturerId,
            colorName: colorName,
            colors: colors,
            diameter: diameter,
            printTempMin: printTempMin,
            printTempMax: printTempMax,
            bedTempMin: bedTempMin,
            bedTempMax: bedTempMax,
            density: density,
            type: type,
            wavelength: wavelength,
            exposureTime: exposureTime,
            bottomExposureTime: bottomExposureTime,
            viscosity: viscosity,
            price: _num(_priceCtrl),
            netWeight: _num(_netWeightCtrl),
            spoolWeight: _num(_spoolWeightCtrl),
            articleNumber: articleNumber,
            comment: comment,
            multiColorDirection: _multiColorDirection,
            finish: _finish,
            pattern: _pattern,
            translucent: _translucent,
            glow: _glow,
            externalId: externalId,
          ),
        );
      }

      if (!mounted) return;
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? l10n.printingFilamentFormSuccessEdit
                : l10n.printingFilamentFormSuccessCreate,
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _submitting = false);
      // 422 carries the server's reason (bad type, temp range, ...).
      final message = error is ValidationException && error.message.isNotEmpty
          ? error.message
          : l10n.printingFilamentFormError;
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final manufacturers = ref
        .watch(printingManufacturersControllerProvider)
        .manufacturers;
    // ponytail: if the cached list doesn't contain the selected
    // `_manufacturerId` yet (e.g. just-imported from catalog), inject a
    // synthetic item so Flutter's DropdownButtonFormField invariant passes.
    // The post-frame refresh in initState will replace the list with real
    // data on the next rebuild.
    final hasIdInList =
        _manufacturerId == null ||
        manufacturers.any((m) => m.id == _manufacturerId);
    final mfrItems = <DropdownMenuItem<String?>>[
      DropdownMenuItem<String?>(
        value: null,
        child: Text(l10n.printingFilamentFormManufacturerNone),
      ),
      ...manufacturers.map(
        (m) => DropdownMenuItem<String?>(
          value: m.id,
          child: Text(m.name, overflow: TextOverflow.ellipsis),
        ),
      ),
      if (!hasIdInList && _manufacturerId != null)
        DropdownMenuItem<String?>(
          value: _manufacturerId,
          child: Text(l10n.commonLoading),
        ),
    ];
    final triStateItems = <DropdownMenuItem<bool?>>[
      DropdownMenuItem<bool?>(
        value: null,
        child: Text(l10n.printingTriStateNotSet),
      ),
      DropdownMenuItem<bool?>(
        value: false,
        child: Text(l10n.printingTriStateNo),
      ),
      DropdownMenuItem<bool?>(
        value: true,
        child: Text(l10n.printingTriStateYes),
      ),
    ];

    return AlertDialog(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(HoomiSpacing.radiusXl)),
      ),
      title: Text(
        _isEditing
            ? l10n.printingFilamentFormTitleEdit
            : l10n.printingFilamentFormTitleCreate,
        style: textTheme.titleLarge?.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: HoomiSpacing.sm),
                Center(
                  child: SegmentedButton<String>(
                    segments: [
                      ButtonSegment<String>(
                        value: 'filament',
                        label: Text(l10n.printingFilamentFormTypeFilament),
                      ),
                      ButtonSegment<String>(
                        value: 'resin',
                        label: Text(l10n.printingFilamentFormTypeResin),
                      ),
                    ],
                    selected: {_type},
                    onSelectionChanged: (selection) {
                      setState(() => _type = selection.first);
                    },
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                if (!_isEditing)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      icon: const Icon(Icons.download_outlined),
                      label: Text(l10n.printingImportFromCatalog),
                      onPressed: () {
                        final router = GoRouter.of(context);
                        Navigator.of(context).pop();
                        // Catalog route owns review/import lifecycle.
                        // Parent materials screen remains the return target.
                        router.push(Routes.printingCatalog_);
                      },
                    ),
                  ),
                _section(l10n.printingFilamentFormSectionBasics),
                TextFormField(
                  controller: _nameCtrl,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.printingFilamentName,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.requiredFieldError
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _materialCtrl,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: _isResin
                        ? l10n.printingFilamentFormResinTypeLabel
                        : l10n.printingFilamentMaterial,
                    hintText: _isResin
                        ? l10n.printingFilamentFormResinTypeHint
                        : l10n.printingFilamentFormMaterialHint,
                  ),
                  // Resin type is optional (submit falls back to 'resin').
                  validator: (v) => !_isResin && (v == null || v.trim().isEmpty)
                      ? l10n.requiredFieldError
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                DropdownButtonFormField<String?>(
                  key: const ValueKey('manufacturerPicker'),
                  initialValue: _manufacturerId,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.printingFilamentFormManufacturerLabel,
                  ),
                  items: mfrItems,
                  onChanged: (v) => setState(() => _manufacturerId = v),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _densityCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.printingFilamentDensity,
                  ),
                  validator: (v) {
                    final n = parsePrintingDecimal(v ?? '');
                    if (n == null || n <= 0) {
                      return l10n.printingFilamentFormDensityInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                _section(l10n.printingFilamentColor),
                TextFormField(
                  controller: _colorNameCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.printingFilamentFormColorNameLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  l10n.printingFilamentFormColorsLabel(_colors.length),
                  style: textTheme.bodyMedium,
                ),
                if (_colors.isNotEmpty) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Wrap(
                    spacing: HoomiSpacing.xs,
                    runSpacing: HoomiSpacing.xs,
                    children: [
                      for (final c in _colors)
                        InputChip(
                          avatar: CircleAvatar(
                            backgroundColor: hexStringToColor(c),
                          ),
                          label: Text(c, textDirection: TextDirection.ltr),
                          deleteButtonTooltipMessage: l10n
                              .printingFilamentFormRemoveColor(c),
                          onDeleted: () =>
                              _onColorsChanged([..._colors]..remove(c)),
                        ),
                    ],
                  ),
                ],
                if (_colors.length < _maxColors)
                  HoomiColorPickerField(
                    value: _colors.isNotEmpty ? _colors.last : '#000000',
                    onChanged: _addColor,
                  )
                else
                  Padding(
                    padding: const EdgeInsets.only(top: HoomiSpacing.xs),
                    child: Text(
                      l10n.printingFilamentFormMaxColors,
                      style: textTheme.bodySmall,
                    ),
                  ),
                const SizedBox(height: HoomiSpacing.md),

                // ── Metadata section ───────────────────────────────────────
                _section(l10n.printingMetadataSection),

                // multiColorDirection — disabled when colors < 2
                Tooltip(
                  message: _colors.length < 2
                      ? l10n.printingMultiColorDirectionTooltip
                      : '',
                  child: IgnorePointer(
                    ignoring: _colors.length < 2,
                    child: Opacity(
                      opacity: _colors.length < 2 ? 0.5 : 1.0,
                      child: _segmentedField<MultiColorDirection>(
                        l10n.printingMultiColorDirection,
                        {
                          MultiColorDirection.coaxial:
                              l10n.printingMultiColorDirectionCoaxial,
                          MultiColorDirection.longitudinal:
                              l10n.printingMultiColorDirectionLongitudinal,
                        },
                        _multiColorDirection,
                        (v) => _multiColorDirection = v,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                _segmentedField<Finish>(
                  l10n.printingFinish,
                  {
                    Finish.matte: l10n.printingFinishMatte,
                    Finish.glossy: l10n.printingFinishGlossy,
                  },
                  _finish,
                  (v) => _finish = v,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                _segmentedField<Pattern>(
                  l10n.printingPattern,
                  {
                    Pattern.marble: l10n.printingPatternMarble,
                    Pattern.sparkle: l10n.printingPatternSparkle,
                  },
                  _pattern,
                  (v) => _pattern = v,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                DropdownButtonFormField<bool?>(
                  decoration: InputDecoration(
                    labelText: l10n.printingTranslucent,
                  ),
                  initialValue: _translucent,
                  isExpanded: true,
                  items: triStateItems,
                  onChanged: (v) => setState(() => _translucent = v),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                DropdownButtonFormField<bool?>(
                  decoration: InputDecoration(labelText: l10n.printingGlow),
                  initialValue: _glow,
                  isExpanded: true,
                  items: triStateItems,
                  onChanged: (v) => setState(() => _glow = v),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _externalIdController,
                  decoration: InputDecoration(
                    labelText: l10n.printingExternalId,
                    hintText: l10n.printingExternalIdHint,
                    errorText: _externalIdError,
                  ),
                  onChanged: (_) => setState(() => _externalIdError = null),
                ),
                const SizedBox(height: HoomiSpacing.md),

                if (!_isResin) ...[
                  _section(l10n.printingFilamentFormSectionFilament),
                  _numField(_diameterCtrl, l10n.printingFilamentDiameter),
                  const SizedBox(height: HoomiSpacing.sm),
                  _pair(
                    _numField(
                      _printTempMinCtrl,
                      l10n.printingPrintTempMin,
                      integer: true,
                    ),
                    _numField(
                      _printTempMaxCtrl,
                      l10n.printingPrintTempMax,
                      integer: true,
                      extra: () =>
                          _rangeError(_printTempMinCtrl, _printTempMaxCtrl),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  _pair(
                    _numField(
                      _bedTempMinCtrl,
                      l10n.printingBedTempMin,
                      integer: true,
                    ),
                    _numField(
                      _bedTempMaxCtrl,
                      l10n.printingBedTempMax,
                      integer: true,
                      extra: () =>
                          _rangeError(_bedTempMinCtrl, _bedTempMaxCtrl),
                    ),
                  ),
                ] else ...[
                  _section(l10n.printingFilamentFormSectionResin),
                  _numField(
                    _wavelengthCtrl,
                    l10n.printingWavelength,
                    integer: true,
                    hint: '405 / 395',
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  _numField(_exposureTimeCtrl, l10n.printingExposureTime),
                  const SizedBox(height: HoomiSpacing.sm),
                  _numField(
                    _bottomExposureCtrl,
                    l10n.printingBottomExposureTime,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  _numField(_viscosityCtrl, l10n.printingViscosity),
                ],
                const SizedBox(height: HoomiSpacing.md),
                _section(l10n.printingFilamentFormSectionCosts),
                _numField(_priceCtrl, l10n.printingPriceFieldLabel),
                const SizedBox(height: HoomiSpacing.sm),
                _pair(
                  _numField(_netWeightCtrl, l10n.printingFilamentFormNetWeight),
                  _numField(
                    _spoolWeightCtrl,
                    l10n.printingFilamentFormSpoolWeight,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _articleNumberCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.printingFilamentFormArticleNumber,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _commentCtrl,
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: l10n.printingFilamentFormNotesLabel,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.printingFilamentFormCancel),
        ),
        FilledButton(
          onPressed: _submitting ? null : _doSubmit,
          child: _submitting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(
                  _isEditing
                      ? l10n.printingFilamentFormCtaEdit
                      : l10n.printingFilamentFormCtaCreate,
                ),
        ),
      ],
    );
  }

  Widget _numField(
    TextEditingController controller,
    String label, {
    bool integer = false,
    String? hint,
    String? Function()? extra,
  }) => TextFormField(
    controller: controller,
    keyboardType: TextInputType.numberWithOptions(decimal: !integer),
    decoration: InputDecoration(labelText: label, hintText: hint),
    validator: (v) => _numError(v, integer: integer) ?? extra?.call(),
  );

  /// Side by side when there is room, stacked on narrow dialogs so the
  /// labels don't get truncated to a few letters.
  Widget _pair(Widget a, Widget b) => LayoutBuilder(
    builder: (context, constraints) => constraints.maxWidth >= 400
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: a),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(child: b),
            ],
          )
        : Column(
            children: [
              a,
              const SizedBox(height: HoomiSpacing.sm),
              b,
            ],
          ),
  );

  Widget _segmentedField<T>(
    String label,
    Map<T, String> options,
    T? selected,
    void Function(T? value) onChanged,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: Theme.of(context).textTheme.bodyMedium),
      const SizedBox(height: HoomiSpacing.xs),
      SegmentedButton<T?>(
        segments: [
          for (final e in options.entries)
            ButtonSegment<T?>(value: e.key, label: Text(e.value)),
        ],
        selected: {selected},
        emptySelectionAllowed: true,
        onSelectionChanged: (s) =>
            setState(() => onChanged(s.isEmpty ? null : s.first)),
      ),
    ],
  );

  Widget _section(String title) => Padding(
    padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
    child: Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
    ),
  );
}
