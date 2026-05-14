import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_form_controller.dart';
import '../../models/item_models.dart';
import 'item_custom_fields_editor.dart';

class ItemFormAdvancedSections extends StatelessWidget {
  const ItemFormAdvancedSections({
    super.key,
    required this.state,
    required this.onChanged,
  });

  final ItemFormState state;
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

  Widget _buildDatePickerField({
    required BuildContext context,
    required String label,
    required String hint,
    required DateTime? value,
    required void Function(DateTime date) onPicked,
    required VoidCallback onCleared,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final formatted =
        value != null ? DateFormat.yMMMd().format(value) : null;
    return TextFormField(
      key: ValueKey('${label}_${value?.millisecondsSinceEpoch}'),
      initialValue: formatted ?? '',
      readOnly: true,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        suffixIcon: value != null
            ? Tooltip(
                message: l10n.itemFormDateClearTooltip,
                child: IconButton(
                  icon: const Icon(Icons.clear, size: 16),
                  onPressed: onCleared,
                ),
              )
            : Icon(
                Icons.calendar_today_outlined,
                size: 16,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
      ),
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: value ?? DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (picked != null) onPicked(picked);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        // 1. Status
        ExpansionTile(
          leading: const Icon(Icons.toggle_on_outlined),
          title: Text(l10n.itemFormStatusSection),
          initiallyExpanded: state.archived,
          children: [
            SwitchListTile(
              title: Text(l10n.itemFormArchivedLabel),
              subtitle: Text(l10n.itemFormArchivedSubtitle),
              value: state.archived,
              onChanged: (v) =>
                  onChanged(archived: v, setPurchaseTime: false),
            ),
          ],
        ),

        // 2. Purchase
        ExpansionTile(
          initiallyExpanded: false,
          title: Text(l10n.purchaseSection),
          children: [
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                children: [
                  TextFormField(
                    initialValue: state.purchaseFrom,
                    decoration: InputDecoration(
                      labelText: l10n.itemFormPurchaseFromLabel,
                    ),
                    onChanged: (value) =>
                        onChanged(purchaseFrom: value, setPurchaseTime: false),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  _buildDatePickerField(
                    context: context,
                    label: l10n.itemFormPurchaseDateLabel,
                    hint: l10n.itemFormPurchaseDateHint,
                    value: state.purchaseTime,
                    onPicked: (date) =>
                        onChanged(purchaseTime: date, setPurchaseTime: true),
                    onCleared: () =>
                        onChanged(purchaseTime: null, setPurchaseTime: true),
                  ),
                ],
              ),
            ),
          ],
        ),

        // 3. Warranty (unchanged)
        ExpansionTile(
          initiallyExpanded: false,
          title: Text(l10n.warrantySection),
          children: [
            SwitchListTile(
              title: Text(l10n.itemFormLifetimeWarrantyLabel),
              value: state.lifetimeWarranty,
              onChanged: (value) =>
                  onChanged(lifetimeWarranty: value, setPurchaseTime: false),
            ),
            if (!state.lifetimeWarranty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.sm,
                ),
                child: _buildDatePickerField(
                  context: context,
                  label: l10n.itemFormWarrantyExpiresLabel,
                  hint: l10n.itemFormWarrantyExpiresHint,
                  value: state.warrantyExpires,
                  onPicked: (d) => onChanged(
                    warrantyExpires: d,
                    setWarrantyExpires: true,
                    setPurchaseTime: false,
                  ),
                  onCleared: () => onChanged(
                    warrantyExpires: null,
                    setWarrantyExpires: true,
                    setPurchaseTime: false,
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: TextFormField(
                initialValue: state.warrantyDetails,
                decoration: InputDecoration(
                  labelText: l10n.itemFormWarrantyDetailsLabel,
                ),
                onChanged: (value) =>
                    onChanged(warrantyDetails: value, setPurchaseTime: false),
              ),
            ),
          ],
        ),

        // 4. Insurance (+ 2 date pickers)
        ExpansionTile(
          initiallyExpanded: false,
          title: Text(l10n.insuranceSection),
          children: [
            SwitchListTile(
              title: Text(l10n.itemFormInsuredLabel),
              value: state.insured,
              onChanged: (v) => onChanged(insured: v, setPurchaseTime: false),
            ),
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                children: [
                  TextFormField(
                    initialValue: state.insuranceProvider,
                    decoration: InputDecoration(
                      labelText: l10n.itemFormInsuranceProviderLabel,
                    ),
                    onChanged: (value) => onChanged(
                      insuranceProvider: value,
                      setPurchaseTime: false,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    initialValue: state.insurancePolicyNumber,
                    decoration: InputDecoration(
                      labelText: l10n.itemFormPolicyNumberLabel,
                    ),
                    onChanged: (value) => onChanged(
                      insurancePolicyNumber: value,
                      setPurchaseTime: false,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    initialValue: state.insuranceValueText,
                    decoration: InputDecoration(
                      labelText: l10n.itemFormInsuranceValueLabel,
                    ),
                    onChanged: (value) => onChanged(
                      insuranceValueText: value,
                      setPurchaseTime: false,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    initialValue: state.insuranceNotes,
                    decoration: InputDecoration(
                      labelText: l10n.itemFormInsuranceNotesLabel,
                    ),
                    maxLines: 3,
                    onChanged: (value) => onChanged(
                      insuranceNotes: value,
                      setPurchaseTime: false,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  _buildDatePickerField(
                    context: context,
                    label: l10n.itemFormCoverageStartLabel,
                    hint: l10n.itemFormCoverageStartHint,
                    value: state.insuranceStartDate,
                    onPicked: (d) => onChanged(
                      insuranceStartDate: d,
                      setInsuranceStartDate: true,
                      setPurchaseTime: false,
                    ),
                    onCleared: () => onChanged(
                      insuranceStartDate: null,
                      setInsuranceStartDate: true,
                      setPurchaseTime: false,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  _buildDatePickerField(
                    context: context,
                    label: l10n.itemFormCoverageEndLabel,
                    hint: l10n.itemFormCoverageEndHint,
                    value: state.insuranceEndDate,
                    onPicked: (d) => onChanged(
                      insuranceEndDate: d,
                      setInsuranceEndDate: true,
                      setPurchaseTime: false,
                    ),
                    onCleared: () => onChanged(
                      insuranceEndDate: null,
                      setInsuranceEndDate: true,
                      setPurchaseTime: false,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        // 5. Sold Details (new)
        ExpansionTile(
          leading: const Icon(Icons.sell_outlined),
          title: Text(l10n.itemFormSoldDetailsSection),
          initiallyExpanded: state.soldTo.isNotEmpty ||
              state.soldPriceText.isNotEmpty ||
              state.soldDate != null,
          children: [
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                children: [
                  TextFormField(
                    initialValue: state.soldTo,
                    decoration: InputDecoration(
                      labelText: l10n.itemFormSoldToLabel,
                      hintText: l10n.itemFormSoldToHint,
                    ),
                    onChanged: (v) =>
                        onChanged(soldTo: v, setPurchaseTime: false),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    initialValue: state.soldPriceText,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: l10n.itemFormSoldPriceLabel,
                      hintText: l10n.itemFormSoldPriceHint,
                    ),
                    onChanged: (v) =>
                        onChanged(soldPriceText: v, setPurchaseTime: false),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  _buildDatePickerField(
                    context: context,
                    label: l10n.itemFormSoldDateLabel,
                    hint: l10n.itemFormSoldDateHint,
                    value: state.soldDate,
                    onPicked: (d) => onChanged(
                      soldDate: d,
                      setSoldDate: true,
                      setPurchaseTime: false,
                    ),
                    onCleared: () => onChanged(
                      soldDate: null,
                      setSoldDate: true,
                      setPurchaseTime: false,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  TextFormField(
                    initialValue: state.soldNotes,
                    decoration: InputDecoration(
                      labelText: l10n.itemFormSoldNotesLabel,
                      hintText: l10n.itemFormSoldNotesHint,
                    ),
                    maxLines: null,
                    minLines: 3,
                    onChanged: (v) =>
                        onChanged(soldNotes: v, setPurchaseTime: false),
                  ),
                ],
              ),
            ),
          ],
        ),

        // 6. Custom Fields (replaces stub)
        ExpansionTile(
          initiallyExpanded: false,
          title: Text(l10n.customFieldsSection),
          children: [
            ItemCustomFieldsEditor(
              fields: state.customFields,
              onChanged: (fields) =>
                  onChanged(customFields: fields, setPurchaseTime: false),
            ),
          ],
        ),

        // 7. Notes / Attachments (unchanged)
        ExpansionTile(
          initiallyExpanded: false,
          title: Text(l10n.notesAttachmentsSection),
          children: [
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: TextFormField(
                initialValue: state.notes,
                decoration:
                    InputDecoration(labelText: l10n.itemFormNotesLabel),
                maxLines: 4,
                onChanged: (value) =>
                    onChanged(notes: value, setPurchaseTime: false),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.attach_file),
              title: Text(l10n.itemFormAttachmentsHelp),
            ),
          ],
        ),
      ],
    );
  }
}
