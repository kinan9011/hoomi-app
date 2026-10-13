import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_manufacturers_controller.dart';
import 'printing_number_input.dart';

class PrintingCatalogFilterSheet extends ConsumerStatefulWidget {
  const PrintingCatalogFilterSheet({
    super.key,
    required this.initialMaterial,
    required this.initialManufacturer,
    required this.initialDiameter,
    required this.onApply,
  });

  final String? initialMaterial;
  final String? initialManufacturer;
  final double? initialDiameter;
  final void Function({
    String? material,
    String? manufacturer,
    double? diameter,
  })
  onApply;

  @override
  ConsumerState<PrintingCatalogFilterSheet> createState() =>
      _PrintingCatalogFilterSheetState();
}

class _PrintingCatalogFilterSheetState
    extends ConsumerState<PrintingCatalogFilterSheet> {
  final _manufacturerController = TextEditingController();
  final _manufacturerFocusNode = FocusNode();
  String? _selectedMaterial;
  double? _selectedDiameter;
  final _customMaterialController = TextEditingController();
  bool _showCustomMaterial = false;

  final List<String> _commonMaterials = [
    'PLA',
    'PETG',
    'ABS',
    'TPU',
    'ASA',
    'PET',
    'Nylon',
    'PC',
  ];

  @override
  void initState() {
    super.initState();
    _manufacturerController.text = widget.initialManufacturer ?? '';
    _selectedMaterial = widget.initialMaterial;
    if (_selectedMaterial != null &&
        !_commonMaterials.contains(_selectedMaterial)) {
      _showCustomMaterial = true;
      _customMaterialController.text = _selectedMaterial!;
    }
    _selectedDiameter = widget.initialDiameter;
  }

  @override
  void dispose() {
    _manufacturerController.dispose();
    _manufacturerFocusNode.dispose();
    _customMaterialController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // Watch the manufacturers list to display as search suggestions
    final mfrState = ref.watch(printingManufacturersControllerProvider);
    final manufacturers = mfrState.manufacturers
        .map((m) => m.name)
        .toSet()
        .toList();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.printingCatalogFilterTitle,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Manufacturer filter
                    Text(
                      l10n.printingCatalogFilterManufacturer,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colors.inkMuted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    RawAutocomplete<String>(
                      focusNode: _manufacturerFocusNode,
                      textEditingController: _manufacturerController,
                      optionsBuilder: (TextEditingValue textEditingValue) {
                        final text = textEditingValue.text.trim().toLowerCase();
                        if (text.isEmpty) {
                          return manufacturers;
                        }
                        return manufacturers.where(
                          (mfr) => mfr.toLowerCase().contains(text),
                        );
                      },
                      optionsViewBuilder: (context, onSelected, options) {
                        return Align(
                          alignment: AlignmentDirectional.topStart,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 4.0),
                            child: Material(
                              elevation: 4.0,
                              color: colors.surface,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  HoomiSpacing.radiusMd,
                                ),
                                side: BorderSide(color: colors.hairline),
                              ),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxHeight: 200,
                                  maxWidth: 320,
                                ),
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  itemCount: options.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                        final String option = options.elementAt(
                                          index,
                                        );
                                        return ListTile(
                                          title: Text(option),
                                          onTap: () => onSelected(option),
                                        );
                                      },
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      fieldViewBuilder:
                          (
                            context,
                            textEditingController,
                            focusNode,
                            onFieldSubmitted,
                          ) {
                            return TextField(
                              controller: textEditingController,
                              focusNode: focusNode,
                              onChanged: (_) => setState(() {}),
                              decoration: InputDecoration(
                                hintText:
                                    l10n.printingCatalogFilterManufacturer,
                                prefixIcon: const Icon(Icons.business_outlined),
                                suffixIcon:
                                    textEditingController.text.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(Icons.clear),
                                        tooltip: l10n.clearSearch,
                                        onPressed: () {
                                          textEditingController.clear();
                                          setState(() {});
                                        },
                                      )
                                    : null,
                                filled: true,
                                fillColor: colors.surfaceAlt,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    HoomiSpacing.radiusMd,
                                  ),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            );
                          },
                    ),
                    const SizedBox(height: HoomiSpacing.lg),

                    // Material filter
                    Text(
                      l10n.printingCatalogFilterMaterial,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colors.inkMuted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Wrap(
                      spacing: HoomiSpacing.sm,
                      runSpacing: HoomiSpacing.sm,
                      children: [
                        ChoiceChip(
                          label: Text(l10n.all),
                          selected: _selectedMaterial == null,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _selectedMaterial = null;
                                _showCustomMaterial = false;
                              });
                            }
                          },
                        ),
                        ..._commonMaterials.map((material) {
                          final isSelected =
                              _selectedMaterial == material &&
                              !_showCustomMaterial;
                          return ChoiceChip(
                            label: Text(material),
                            selected: isSelected,
                            onSelected: (selected) {
                              if (selected) {
                                setState(() {
                                  _selectedMaterial = material;
                                  _showCustomMaterial = false;
                                });
                              }
                            },
                          );
                        }),
                        ChoiceChip(
                          label: Text(l10n.printingCatalogFilterCustomMaterial),
                          selected: _showCustomMaterial,
                          onSelected: (selected) {
                            setState(() {
                              _showCustomMaterial = selected;
                              if (selected) {
                                _selectedMaterial =
                                    _customMaterialController.text;
                              } else {
                                _selectedMaterial = null;
                              }
                            });
                          },
                        ),
                      ],
                    ),
                    if (_showCustomMaterial) ...[
                      const SizedBox(height: HoomiSpacing.sm),
                      TextField(
                        controller: _customMaterialController,
                        decoration: InputDecoration(
                          hintText:
                              l10n.printingCatalogFilterCustomMaterialHint,
                          filled: true,
                          fillColor: colors.surfaceAlt,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(
                              HoomiSpacing.radiusMd,
                            ),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (val) {
                          setState(() {
                            _selectedMaterial = val.trim().isEmpty
                                ? null
                                : val.trim();
                          });
                        },
                      ),
                    ],
                    const SizedBox(height: HoomiSpacing.lg),

                    // Diameter filter
                    Text(
                      l10n.printingCatalogFilterDiameter,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: colors.inkMuted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Wrap(
                      spacing: HoomiSpacing.sm,
                      runSpacing: HoomiSpacing.sm,
                      children: [
                        ChoiceChip(
                          label: Text(l10n.printingCatalogDiameterAny),
                          selected: _selectedDiameter == null,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() => _selectedDiameter = null);
                            }
                          },
                        ),
                        for (final d in const [1.75, 2.85])
                          ChoiceChip(
                            label: Text('${printingNum(context, d)} mm'),
                            selected: _selectedDiameter == d,
                            onSelected: (selected) {
                              if (selected) {
                                setState(() => _selectedDiameter = d);
                              }
                            },
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        widget.onApply(
                          material: null,
                          manufacturer: null,
                          diameter: null,
                        );
                        Navigator.pop(context);
                      },
                      child: Text(l10n.printingCatalogFilterClear),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        final mfr = _manufacturerController.text.trim();
                        final mat = _selectedMaterial?.trim() ?? '';
                        widget.onApply(
                          // Empty "Custom…" text means no material filter.
                          material: mat.isEmpty ? null : mat,
                          manufacturer: mfr.isEmpty ? null : mfr,
                          diameter: _selectedDiameter,
                        );
                        Navigator.pop(context);
                      },
                      child: Text(l10n.printingCatalogFilterApply),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
