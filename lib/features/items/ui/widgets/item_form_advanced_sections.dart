import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_form_controller.dart';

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
    String? insuranceProvider,
    String? insurancePolicyNumber,
    String? insuranceValueText,
    String? insuranceNotes,
    bool? lifetimeWarranty,
    String? warrantyDetails,
    String? notes,
  })
  onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        ExpansionTile(
          initiallyExpanded: false,
          title: Text(l10n.purchaseSection),
          children: [
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: TextFormField(
                initialValue: state.purchaseFrom,
                decoration: InputDecoration(
                  labelText: l10n.itemFormPurchaseFromLabel,
                ),
                onChanged: (value) =>
                    onChanged(purchaseFrom: value, setPurchaseTime: false),
              ),
            ),
          ],
        ),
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
        ExpansionTile(
          initiallyExpanded: false,
          title: Text(l10n.insuranceSection),
          children: [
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
                ],
              ),
            ),
          ],
        ),
        ExpansionTile(
          initiallyExpanded: false,
          title: Text(l10n.customFieldsSection),
          children: [
            ListTile(title: Text(l10n.itemFormCustomFieldEditingSoon)),
          ],
        ),
        ExpansionTile(
          initiallyExpanded: false,
          title: Text(l10n.notesAttachmentsSection),
          children: [
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: TextFormField(
                initialValue: state.notes,
                decoration: InputDecoration(labelText: l10n.itemFormNotesLabel),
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
