import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_form_controller.dart';
import '../../models/item_models.dart';
import 'item_custom_fields_editor.dart';
import 'item_form_fields.dart';

/// How many fields each "More details" section has filled in, by section id.
/// Drives the "N filled" badges so collapsed sections show what they hold.
Map<String, int> itemFormFilledCounts(ItemFormState s) {
  int n(Iterable<bool> filled) => filled.where((f) => f).length;
  final queuedFiles = s.queuedMediaByCategory.entries
      .where((e) => e.key != 'photo')
      .fold<int>(0, (sum, e) => sum + e.value.length);
  return {
    'condition': n([s.condition.isNotEmpty]),
    'type': n([
      s.itemType == 'consumable',
      s.itemType == 'consumable' && s.lowStockThresholdText.isNotEmpty,
    ]),
    'description': n([s.description.isNotEmpty]),
    'tags': n([s.tagIds.isNotEmpty]),
    'parent': n([s.args.parentId == null && (s.parentId?.isNotEmpty ?? false)]),
    'identification': n([
      s.assetId.isNotEmpty,
      s.barcode.isNotEmpty,
      s.serialNumber.isNotEmpty,
      s.modelNumber.isNotEmpty,
      s.manufacturer.isNotEmpty,
    ]),
    'attachments':
        queuedFiles + s.savedAttachments.where((a) => a.type != 'photo').length,
    'purchase': n([s.purchaseFrom.isNotEmpty, s.purchaseTime != null]),
    'warranty': n([
      s.lifetimeWarranty,
      s.warrantyExpires != null,
      s.warrantyDetails.isNotEmpty,
    ]),
    'insurance': n([
      s.insured,
      s.insuranceProvider.isNotEmpty,
      s.insurancePolicyNumber.isNotEmpty,
      s.insuranceValueText.isNotEmpty,
      s.insuranceStartDate != null,
      s.insuranceEndDate != null,
      s.insuranceNotes.isNotEmpty,
    ]),
    'sold': n([
      s.soldTo.isNotEmpty,
      s.soldPriceText.isNotEmpty,
      s.soldDate != null,
      s.soldNotes.isNotEmpty,
    ]),
    'custom-fields': s.customFields.length,
    'notes': n([s.notes.isNotEmpty]),
    'status': n([s.archived]),
  };
}

/// Collapsible glass section of the item form's "More details" with an
/// "N filled" badge on its header. Starts open when it holds data or an
/// error, and re-opens when it gets an error. The tile keeps a stable key so
/// typing that clears the error doesn't remount it (and drop focus).
class ItemFormSection extends StatefulWidget {
  const ItemFormSection({
    super.key,
    required this.id,
    required this.icon,
    required this.title,
    required this.filled,
    required this.children,
    this.hasError = false,
    this.initiallyExpanded = false,
  });

  final String id;
  final IconData icon;
  final String title;
  final int filled;
  final bool hasError;
  final bool initiallyExpanded;
  final List<Widget> children;

  @override
  State<ItemFormSection> createState() => _ItemFormSectionState();
}

class _ItemFormSectionState extends State<ItemFormSection> {
  final _tile = ExpansibleController();

  @override
  void didUpdateWidget(covariant ItemFormSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.hasError && !oldWidget.hasError) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_tile.isExpanded) _tile.expand();
      });
    }
  }

  @override
  void dispose() {
    _tile.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final ItemFormSection(:id, :title, :filled, :hasError) = widget;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        padding: EdgeInsets.zero,
        child: Theme(
          // ExpansionTile draws divider lines when open; the card is enough.
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            key: ValueKey(id),
            controller: _tile,
            initiallyExpanded:
                widget.initiallyExpanded || filled > 0 || hasError,
            leading: Icon(widget.icon, color: g.inkMuted),
            iconColor: g.ink,
            collapsedIconColor: g.inkMuted,
            tilePadding: const EdgeInsetsDirectional.fromSTEB(14, 2, 10, 2),
            childrenPadding: const EdgeInsetsDirectional.fromSTEB(
              12,
              0,
              12,
              HoomiSpacing.sm,
            ),
            shape: const Border(),
            collapsedShape: const Border(),
            title: Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(title, style: hText(context, 15, weight: FontWeight.w700)),
                if (filled > 0) HPill(label: l10n.itemFormFilledCount(filled)),
              ],
            ),
            children: widget.children,
          ),
        ),
      ),
    );
  }
}

class ItemFormAdvancedSections extends StatefulWidget {
  const ItemFormAdvancedSections({
    super.key,
    required this.state,
    required this.onChanged,
    this.errorAnchors,
  });

  final ItemFormState state;
  final Map<ItemFormField, GlobalKey>? errorAnchors;
  final void Function({
    String? purchaseFrom,
    DateTime? purchaseTime,
    bool setPurchaseTime,
    DateTime? insuranceStartDate,
    bool setInsuranceStartDate,
    DateTime? insuranceEndDate,
    bool setInsuranceEndDate,
    String? insuranceProvider,
    String? insurancePolicyNumber,
    String? insuranceValueText,
    String? insuranceNotes,
    bool? insured,
    bool? lifetimeWarranty,
    DateTime? warrantyExpires,
    bool setWarrantyExpires,
    String? warrantyDetails,
    bool? archived,
    String? soldTo,
    String? soldPriceText,
    DateTime? soldDate,
    bool setSoldDate,
    String? soldNotes,
    List<ItemCustomField>? customFields,
    String? notes,
  })
  onChanged;

  @override
  State<ItemFormAdvancedSections> createState() =>
      _ItemFormAdvancedSectionsState();
}

class _ItemFormAdvancedSectionsState extends State<ItemFormAdvancedSections> {
  // Receipt OCR fills (and undo restores) the vendor, so this field must
  // follow state rather than read initialValue once.
  late final TextEditingController _purchaseFromCtrl;

  @override
  void initState() {
    super.initState();
    _purchaseFromCtrl = TextEditingController(text: widget.state.purchaseFrom);
  }

  @override
  void didUpdateWidget(covariant ItemFormAdvancedSections oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = widget.state.purchaseFrom;
    if (_purchaseFromCtrl.text != next) {
      _purchaseFromCtrl.value = TextEditingValue(
        text: next,
        selection: TextSelection.collapsed(offset: next.length),
      );
    }
  }

  @override
  void dispose() {
    _purchaseFromCtrl.dispose();
    super.dispose();
  }

  Widget _dateField({
    required BuildContext context,
    required String label,
    required String hint,
    required DateTime? value,
    required void Function(DateTime date) onPicked,
    required VoidCallback onCleared,
    ItemFormValidationError? error,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final formatted = value != null
        ? DateFormat.yMMMd(locale).format(value)
        : '';
    final first = DateTime(1900);
    final last = DateTime(2100, 12, 31);
    return TextFormField(
      key: ValueKey('${label}_${value?.millisecondsSinceEpoch}'),
      initialValue: formatted,
      readOnly: true,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: itemFormErrorText(l10n, error),
        errorMaxLines: 3,
        suffixIcon: value != null
            ? IconButton(
                tooltip: l10n.itemFormDateClearTooltip,
                icon: const Icon(Icons.clear, size: 20),
                onPressed: onCleared,
              )
            : const Icon(Icons.calendar_today_outlined, size: 20),
      ),
      onTap: () async {
        final now = DateTime.now();
        var initial = value ?? now;
        // showDatePicker asserts when initialDate is outside the range.
        if (initial.isBefore(first)) initial = first;
        if (initial.isAfter(last)) initial = last;
        final picked = await showDatePicker(
          context: context,
          initialDate: initial,
          firstDate: first,
          lastDate: last,
        );
        if (picked != null) onPicked(picked);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = widget.state;
    final onChanged = widget.onChanged;
    final anchors = widget.errorAnchors;
    final errors = state.validationErrors;
    const fieldPadding = EdgeInsets.only(bottom: HoomiSpacing.md);
    final filled = itemFormFilledCounts(state);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Purchase
        ItemFormSection(
          id: 'purchase',
          icon: Icons.shopping_bag_outlined,
          title: l10n.purchaseSection,
          filled: filled['purchase']!,
          children: [
            Padding(
              padding: fieldPadding,
              child: TextFormField(
                controller: _purchaseFromCtrl,
                textInputAction: TextInputAction.next,
                inputFormatters: [LengthLimitingTextInputFormatter(255)],
                decoration: InputDecoration(
                  labelText: l10n.itemFormPurchaseFromLabel,
                ),
                onChanged: (value) => onChanged(purchaseFrom: value),
              ),
            ),
            Padding(
              padding: fieldPadding,
              child: _dateField(
                context: context,
                label: l10n.itemFormPurchaseDateLabel,
                hint: l10n.itemFormPurchaseDateHint,
                value: state.purchaseTime,
                onPicked: (date) =>
                    onChanged(purchaseTime: date, setPurchaseTime: true),
                onCleared: () =>
                    onChanged(purchaseTime: null, setPurchaseTime: true),
              ),
            ),
          ],
        ),

        // 2. Warranty
        ItemFormSection(
          id: 'warranty',
          icon: Icons.verified_user_outlined,
          title: l10n.warrantySection,
          filled: filled['warranty']!,
          hasError: errors[ItemFormField.warrantyExpires] != null,
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.itemFormLifetimeWarrantyLabel),
              value: state.lifetimeWarranty,
              onChanged: (value) => onChanged(lifetimeWarranty: value),
            ),
            if (!state.lifetimeWarranty)
              Padding(
                padding: fieldPadding,
                child: itemFormAnchor(
                  anchors,
                  ItemFormField.warrantyExpires,
                  _dateField(
                    context: context,
                    label: l10n.itemFormWarrantyExpiresLabel,
                    hint: l10n.itemFormWarrantyExpiresHint,
                    value: state.warrantyExpires,
                    error: errors[ItemFormField.warrantyExpires],
                    onPicked: (d) =>
                        onChanged(warrantyExpires: d, setWarrantyExpires: true),
                    onCleared: () => onChanged(
                      warrantyExpires: null,
                      setWarrantyExpires: true,
                    ),
                  ),
                ),
              ),
            Padding(
              padding: fieldPadding,
              child: TextFormField(
                initialValue: state.warrantyDetails,
                decoration: InputDecoration(
                  labelText: l10n.itemFormWarrantyDetailsLabel,
                ),
                minLines: 1,
                maxLines: 3,
                onChanged: (value) => onChanged(warrantyDetails: value),
              ),
            ),
          ],
        ),

        // 3. Insurance
        ItemFormSection(
          id: 'insurance',
          icon: Icons.health_and_safety_outlined,
          title: l10n.insuranceSection,
          filled: filled['insurance']!,
          hasError:
              errors[ItemFormField.insuranceValue] != null ||
              errors[ItemFormField.insuranceEndDate] != null,
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.itemFormInsuredLabel),
              value: state.insured,
              onChanged: (v) => onChanged(insured: v),
            ),
            Padding(
              padding: fieldPadding,
              child: TextFormField(
                initialValue: state.insuranceProvider,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.itemFormInsuranceProviderLabel,
                ),
                onChanged: (value) => onChanged(insuranceProvider: value),
              ),
            ),
            Padding(
              padding: fieldPadding,
              child: TextFormField(
                initialValue: state.insurancePolicyNumber,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.itemFormPolicyNumberLabel,
                ),
                onChanged: (value) => onChanged(insurancePolicyNumber: value),
              ),
            ),
            Padding(
              padding: fieldPadding,
              child: itemFormAnchor(
                anchors,
                ItemFormField.insuranceValue,
                TextFormField(
                  initialValue: state.insuranceValueText,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textInputAction: TextInputAction.next,
                  inputFormatters: [itemFormAmountFormatter],
                  decoration: InputDecoration(
                    labelText: l10n.itemFormInsuranceValueLabel,
                    errorText: itemFormErrorText(
                      l10n,
                      errors[ItemFormField.insuranceValue],
                    ),
                    errorMaxLines: 3,
                  ),
                  onChanged: (value) => onChanged(insuranceValueText: value),
                ),
              ),
            ),
            Padding(
              padding: fieldPadding,
              child: _dateField(
                context: context,
                label: l10n.itemFormCoverageStartLabel,
                hint: l10n.itemFormCoverageStartHint,
                value: state.insuranceStartDate,
                onPicked: (d) => onChanged(
                  insuranceStartDate: d,
                  setInsuranceStartDate: true,
                ),
                onCleared: () => onChanged(
                  insuranceStartDate: null,
                  setInsuranceStartDate: true,
                ),
              ),
            ),
            Padding(
              padding: fieldPadding,
              child: itemFormAnchor(
                anchors,
                ItemFormField.insuranceEndDate,
                _dateField(
                  context: context,
                  label: l10n.itemFormCoverageEndLabel,
                  hint: l10n.itemFormCoverageEndHint,
                  value: state.insuranceEndDate,
                  error: errors[ItemFormField.insuranceEndDate],
                  onPicked: (d) =>
                      onChanged(insuranceEndDate: d, setInsuranceEndDate: true),
                  onCleared: () => onChanged(
                    insuranceEndDate: null,
                    setInsuranceEndDate: true,
                  ),
                ),
              ),
            ),
            Padding(
              padding: fieldPadding,
              child: TextFormField(
                initialValue: state.insuranceNotes,
                decoration: InputDecoration(
                  labelText: l10n.itemFormInsuranceNotesLabel,
                ),
                minLines: 1,
                maxLines: 3,
                onChanged: (value) => onChanged(insuranceNotes: value),
              ),
            ),
          ],
        ),

        // 4. Sold details
        ItemFormSection(
          id: 'sold',
          icon: Icons.point_of_sale_outlined,
          title: l10n.itemFormSoldDetailsSection,
          filled: filled['sold']!,
          hasError:
              errors[ItemFormField.soldPrice] != null ||
              errors[ItemFormField.soldDate] != null,
          children: [
            Padding(
              padding: fieldPadding,
              child: TextFormField(
                initialValue: state.soldTo,
                textInputAction: TextInputAction.next,
                inputFormatters: [LengthLimitingTextInputFormatter(255)],
                decoration: InputDecoration(
                  labelText: l10n.itemFormSoldToLabel,
                  hintText: l10n.itemFormSoldToHint,
                ),
                onChanged: (v) => onChanged(soldTo: v),
              ),
            ),
            Padding(
              padding: fieldPadding,
              child: itemFormAnchor(
                anchors,
                ItemFormField.soldPrice,
                TextFormField(
                  initialValue: state.soldPriceText,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textInputAction: TextInputAction.next,
                  inputFormatters: [itemFormAmountFormatter],
                  decoration: InputDecoration(
                    labelText: l10n.itemFormSoldPriceLabel,
                    hintText: l10n.itemFormSoldPriceHint,
                    errorText: itemFormErrorText(
                      l10n,
                      errors[ItemFormField.soldPrice],
                    ),
                    errorMaxLines: 3,
                  ),
                  onChanged: (v) => onChanged(soldPriceText: v),
                ),
              ),
            ),
            Padding(
              padding: fieldPadding,
              child: itemFormAnchor(
                anchors,
                ItemFormField.soldDate,
                _dateField(
                  context: context,
                  label: l10n.itemFormSoldDateLabel,
                  hint: l10n.itemFormSoldDateHint,
                  value: state.soldDate,
                  error: errors[ItemFormField.soldDate],
                  onPicked: (d) => onChanged(soldDate: d, setSoldDate: true),
                  onCleared: () => onChanged(soldDate: null, setSoldDate: true),
                ),
              ),
            ),
            Padding(
              padding: fieldPadding,
              child: TextFormField(
                initialValue: state.soldNotes,
                decoration: InputDecoration(
                  labelText: l10n.itemFormSoldNotesLabel,
                  hintText: l10n.itemFormSoldNotesHint,
                ),
                minLines: 1,
                maxLines: 4,
                onChanged: (v) => onChanged(soldNotes: v),
              ),
            ),
          ],
        ),

        // 5. Custom fields
        ItemFormSection(
          id: 'custom-fields',
          icon: Icons.tune_outlined,
          title: l10n.customFieldsSection,
          filled: filled['custom-fields']!,
          children: [
            ItemCustomFieldsEditor(
              fields: state.customFields,
              onChanged: (fields) => onChanged(customFields: fields),
            ),
          ],
        ),

        // 6. Notes
        ItemFormSection(
          id: 'notes',
          icon: Icons.notes_outlined,
          title: l10n.itemFormNotesLabel,
          filled: filled['notes']!,
          children: [
            Padding(
              padding: fieldPadding,
              child: TextFormField(
                initialValue: state.notes,
                decoration: InputDecoration(labelText: l10n.itemFormNotesLabel),
                minLines: 2,
                maxLines: 6,
                onChanged: (value) => onChanged(notes: value),
              ),
            ),
          ],
        ),

        // 7. Status (archiving is rare, so it comes last)
        ItemFormSection(
          id: 'status',
          icon: Icons.archive_outlined,
          title: l10n.itemFormStatusSection,
          filled: filled['status']!,
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.itemFormArchivedLabel),
              subtitle: Text(l10n.itemFormArchivedSubtitle),
              value: state.archived,
              onChanged: (v) => onChanged(archived: v),
            ),
          ],
        ),
      ],
    );
  }
}
