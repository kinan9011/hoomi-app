import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';
import 'photo_card_with_star.dart';

class ItemDetailSections extends StatelessWidget {
  const ItemDetailSections({
    super.key,
    required this.item,
    required this.path,
    this.onSetPrimary,
  });

  final ItemDetail item;
  final List<ItemPathEntry> path;
  final void Function(String attachmentId)? onSetPrimary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final currency = NumberFormat.simpleCurrency(locale: locale);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HoomiCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.itemLocationSection,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: path
                    .map((entry) => Chip(label: Text(entry.name)))
                    .toList(growable: false),
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        HoomiCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.itemInformationSection,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              if ((item.description ?? '').isNotEmpty) Text(item.description!),
              if ((item.serialNumber ?? '').isNotEmpty)
                Text(l10n.itemSerialLabel(item.serialNumber!)),
              if ((item.modelNumber ?? '').isNotEmpty)
                Text(l10n.itemModelLabel(item.modelNumber!)),
              if ((item.manufacturer ?? '').isNotEmpty)
                Text(l10n.itemManufacturerLabel(item.manufacturer!)),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        ExpansionTile(
          title: Text(l10n.purchaseSection),
          children: [
            _SectionText(
              value: item.purchasePrice == null
                  ? null
                  : l10n.itemValueLabel(currency.format(item.purchasePrice)),
            ),
            _SectionText(
              value: item.purchaseFrom?.isEmpty ?? true
                  ? null
                  : l10n.itemPurchaseFromLabel(item.purchaseFrom!),
            ),
          ],
        ),
        ExpansionTile(
          title: Text(l10n.warrantySection),
          children: [
            _SectionText(
              value: item.warrantyDetails?.isEmpty ?? true
                  ? null
                  : item.warrantyDetails,
            ),
          ],
        ),
        ExpansionTile(
          title: Text(l10n.insuranceSection),
          children: [
            _SectionText(
              value: item.insuranceProvider?.isEmpty ?? true
                  ? null
                  : l10n.itemInsuranceProviderLabel(item.insuranceProvider!),
            ),
            _SectionText(
              value: item.insuranceValue == null
                  ? null
                  : l10n.itemInsuranceCoverageLabel(
                      currency.format(item.insuranceValue),
                    ),
            ),
          ],
        ),
        ExpansionTile(
          title: Text(l10n.customFieldsSection),
          children: [
            if (item.fields.isEmpty)
              ListTile(title: Text(l10n.noCustomFields))
            else
              for (final field in item.fields)
                ListTile(
                  title: Text(field.name),
                  subtitle: Text(
                    field.textValue.isNotEmpty
                        ? field.textValue
                        : field.numberValue != 0
                        ? field.numberValue.toString()
                        : field.booleanValue.toString(),
                  ),
                ),
          ],
        ),
        if (item.photos.isNotEmpty)
          ExpansionTile(
            title: Text(l10n.primaryPhoto),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.sm,
                ),
                child: Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  children: [
                    for (final attachment in item.photos)
                      PhotoCardWithStar(
                        attachment: attachment,
                        itemId: item.id,
                        onSetPrimary: () => onSetPrimary?.call(attachment.id),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ExpansionTile(
          title: Text(l10n.notesAttachmentsSection),
          children: [
            _SectionText(
              value: item.notes?.isEmpty ?? true ? null : item.notes,
            ),
            if (item.nonPhotoAttachments.isEmpty)
              ListTile(title: Text(l10n.noAttachments))
            else
              for (final attachment in item.nonPhotoAttachments)
                ListTile(
                  leading: const Icon(Icons.attach_file),
                  title: Text(attachment.title),
                  subtitle: Text(attachment.mimeType ?? attachment.type),
                ),
          ],
        ),
      ],
    );
  }
}

class _SectionText extends StatelessWidget {
  const _SectionText({required this.value});

  final String? value;

  @override
  Widget build(BuildContext context) {
    if (value == null || value!.isEmpty) {
      return const SizedBox.shrink();
    }

    return ListTile(title: Text(value!));
  }
}
