import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_detail_controller.dart';
import '../../data/items_repository.dart';
import '../../models/item_models.dart';
import 'item_attachment_row.dart';
import 'photo_card_with_star.dart';

final itemSubItemsProvider = FutureProvider.autoDispose
    .family<List<ItemSummary>, String>((ref, itemId) async {
      final repo = ref.read(itemsRepositoryProvider);
      final page = await repo.fetchItems(
        const ItemsQuery().copyWith(parentId: itemId, pageSize: 25),
      );
      return page.items;
    });

class ItemDetailSections extends ConsumerWidget {
  const ItemDetailSections({
    super.key,
    required this.item,
    required this.path,
    required this.showAll,
    this.onSetPrimary,
    this.canWrite = true,
    this.onPreviewAttachment,
    this.onDownloadAttachment,
    this.onDeleteAttachment,
    this.onAddAttachment,
  });

  final ItemDetail item;
  final List<ItemPathEntry> path;
  final bool showAll;
  final void Function(String attachmentId)? onSetPrimary;
  final bool canWrite;
  final void Function(ItemAttachment)? onPreviewAttachment;
  final void Function(ItemAttachment)? onDownloadAttachment;
  final void Function(ItemAttachment)? onDeleteAttachment;
  final ValueChanged<String>? onAddAttachment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final currency = NumberFormat.simpleCurrency(locale: locale);
    final dateFmt = DateFormat.yMd(locale).add_jm();

    // Group non-photo attachments by type — unknown types fall into 'other' (T-12-04-01)
    const attachmentOrder = ['warranty', 'manual', 'receipt', 'other'];
    final grouped = <String, List<ItemAttachment>>{
      for (final key in attachmentOrder) key: [],
    };
    for (final attachment in item.nonPhotoAttachments) {
      final key = attachmentOrder.contains(attachment.type)
          ? attachment.type
          : 'other';
      grouped[key]!.add(attachment);
    }

    String labelForType(String type) {
      switch (type) {
        case 'warranty':
          return l10n.attachmentSectionWarranty;
        case 'manual':
          return l10n.attachmentSectionManuals;
        case 'receipt':
          return l10n.attachmentSectionReceipts;
        default:
          return l10n.attachmentSectionOther;
      }
    }

    Widget detailRow(IconData icon, String label, String value) =>
        _DetailRow(icon: icon, label: label, value: value, colors: colors);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if ((item.description ?? '').isNotEmpty)
          HoomiCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.description,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  item.description!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        // ── Location section ───────────────────────────────────────────────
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
                l10n.itemTagsSection,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: item.tags
                    .map((entry) => Chip(label: Text(entry.name)))
                    .toList(growable: false),
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // ── Information section ────────────────────────────────────────────
        HoomiCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.itemInformationSection,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              if ((item.description ?? '').isNotEmpty) ...[
                detailRow(
                  Icons.notes_outlined,
                  l10n.itemFormDescriptionLabel,
                  item.description!,
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],
              if ((item.serialNumber ?? '').isNotEmpty) ...[
                detailRow(
                  Icons.fingerprint_outlined,
                  l10n.itemFormSerialNumberLabel,
                  item.serialNumber!,
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],
              if ((item.modelNumber ?? '').isNotEmpty) ...[
                detailRow(
                  Icons.info_outline,
                  l10n.itemFormModelNumberLabel,
                  item.modelNumber!,
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],
              if ((item.manufacturer ?? '').isNotEmpty) ...[
                detailRow(
                  Icons.factory_outlined,
                  l10n.itemFormManufacturerLabel,
                  item.manufacturer!,
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],
              if ((item.condition ?? '').isNotEmpty)
                detailRow(
                  Icons.star_outline,
                  l10n.itemFormConditionLabel,
                  item.condition!,
                ),
              if ((dateFmt.format(item.createdAt) ?? '').isNotEmpty)
                detailRow(
                  Icons.star_outline,
                  l10n.createdAt,
                  dateFmt.format(item.createdAt.toLocal()),
                ),
              if ((dateFmt.format(item.updatedAt) ?? '').isNotEmpty)
                detailRow(
                  Icons.star_outline,
                  l10n.updatedAt,
                  dateFmt.format(item.updatedAt.toLocal()),
                ),
              // ── Inline quantity control (ITEM-09) ──────────────────────
              const SizedBox(height: HoomiSpacing.sm),
              Consumer(
                builder: (context, ref, _) {
                  final controller = ref.read(
                    itemDetailControllerProvider(item.id).notifier,
                  );
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 44,
                        height: 44,
                        child: IconButton(
                          icon: const Icon(Icons.remove_outlined),
                          tooltip: l10n.decreaseQuantityTooltip,
                          onPressed: item.quantity <= 1
                              ? null
                              : () => controller.patchQuantity(-1),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Text(
                        '${item.quantity}',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      SizedBox(
                        width: 44,
                        height: 44,
                        child: IconButton(
                          icon: const Icon(Icons.add_outlined),
                          tooltip: l10n.increaseQuantityTooltip,
                          onPressed: () => controller.patchQuantity(1),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),

        // ── Purchase section ───────────────────────────────────────────────
        ExpansionTile(
          title: Text(l10n.purchaseSection),
          children: [
            if (item.lifetimeWarranty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.xs,
                ),
                child: Chip(
                  label: Text(l10n.lifetimeWarrantyLabel),
                  backgroundColor: Theme.of(
                    context,
                  ).extension<HoomiColors>()!.primaryContainer,
                  labelStyle: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).extension<HoomiColors>()!.primary,
                  ),
                ),
              ),
            _SectionText(
              showAll: showAll,
              value: item.purchasePrice == null
                  ? null
                  : l10n.itemValueLabel(currency.format(item.purchasePrice)),
            ),
            _SectionText(
              showAll: showAll,
              value: item.purchaseFrom?.isEmpty ?? true
                  ? null
                  : l10n.itemPurchaseFromLabel(item.purchaseFrom!),
            ),
            _SectionText(
              showAll: showAll,
              value: item.purchaseTime == null
                  ? null
                  : '${l10n.purchaseDateLabel}: ${DateFormat.yMd(locale).format(item.purchaseTime!)}',
            ),
          ],
        ),

        // ── Warranty section ───────────────────────────────────────────────
        ExpansionTile(
          title: Text(l10n.warrantySection),
          children: [
            _SectionText(
              showAll: showAll,
              value: item.warrantyDetails?.isEmpty ?? true
                  ? null
                  : item.warrantyDetails,
            ),
            _SectionText(
              showAll: showAll,
              value: item.warrantyExpires == null
                  ? null
                  : '${l10n.warrantyExpiresLabel}: ${DateFormat.yMd(locale).format(item.warrantyExpires!)}',
            ),
          ],
        ),

        if (item.insured)
          ExpansionTile(
            title: Text(l10n.insuranceSection),
            children: [
              _SectionText(
                showAll: showAll,
                value: item.insuranceProvider?.isEmpty ?? true
                    ? null
                    : l10n.itemInsuranceProviderLabel(item.insuranceProvider!),
              ),
              _SectionText(
                showAll: showAll,
                value: item.insuranceValue == null
                    ? null
                    : l10n.itemInsuranceCoverageLabel(
                        currency.format(item.insuranceValue),
                      ),
              ),
              _SectionText(
                showAll: showAll,
                value: item.insuranceStartDate == null
                    ? null
                    : '${l10n.insuranceCoverageStartLabel}: ${DateFormat.yMd(locale).format(item.insuranceStartDate!)}',
              ),
              _SectionText(
                showAll: showAll,
                value: item.insuranceEndDate == null
                    ? null
                    : '${l10n.insuranceCoverageEndLabel}: ${DateFormat.yMd(locale).format(item.insuranceEndDate!)}',
              ),
              _SectionText(
                showAll: showAll,
                value: (item.insurancePolicyNumber ?? '').isEmpty
                    ? null
                    : '${l10n.insurancePolicyNumberLabel}: ${item.insurancePolicyNumber}',
              ),
              _SectionText(
                showAll: showAll,
                value: (item.insuranceNotes ?? '').isEmpty
                    ? null
                    : '${l10n.insuranceNotesLabel}: ${item.insuranceNotes}',
              ),
            ],
          ),

        // ── Sold section ───────────────────────────────────────────────────
        if (item.soldTime != null)
          ExpansionTile(
            title: Text(l10n.soldDetailsSection),
            children: [
              _SectionText(
                showAll: showAll,
                value:
                    '${l10n.soldDateLabel}: ${DateFormat.yMd(locale).format(item.soldTime!)}',
              ),
              _SectionText(
                showAll: showAll,
                value: item.soldTo?.isEmpty ?? true
                    ? null
                    : '${l10n.soldToLabel}: ${item.soldTo!}',
              ),
              _SectionText(
                showAll: showAll,
                value: item.soldPrice == null
                    ? null
                    : '${l10n.soldPriceLabel}: ${currency.format(item.soldPrice)}',
              ),
              _SectionText(
                showAll: showAll,
                value: item.soldNotes?.isEmpty ?? true
                    ? null
                    : '${l10n.soldNotesLabel}: ${item.soldNotes!}',
              ),
            ],
          ),

        // ── Custom fields section ──────────────────────────────────────────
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

        // ── Sub-items section (top-level items only) (ITEM-02) ─────────────
        if (item.parent == null)
          Consumer(
            builder: (context, ref, _) {
              final subItemsAsync = ref.watch(itemSubItemsProvider(item.id));
              return ExpansionTile(
                initiallyExpanded: true,
                title: Text(l10n.subItemsSectionLabel),
                children: subItemsAsync.when(
                  loading: () => [
                    const SizedBox(
                      height: 20,
                      child: Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  ],
                  error: (e, _) => [const SizedBox.shrink()],
                  data: (subItems) => subItems.isEmpty
                      ? [
                          ListTile(
                            title: Text(
                              l10n.noSubItems,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ]
                      : [
                          for (final sub in subItems)
                            ListTile(
                              title: Text(sub.name),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () =>
                                  context.push(AppRoutes.itemDetail(sub.id)),
                            ),
                        ],
                ),
              );
            },
          ),

        // ── Photos section ─────────────────────────────────────────────────
        if (item.photos.isNotEmpty)
          ExpansionTile(
            title: Row(
              children: [
                Expanded(child: Text(l10n.primaryPhoto)),
                if (onAddAttachment != null && canWrite)
                  IconButton(
                    icon: const Icon(Icons.add_a_photo_outlined),
                    tooltip: l10n.addItemPhotoTooltip,
                    onPressed: () => onAddAttachment!('photo'),
                  ),
              ],
            ),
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

        // ── Notes ──────────────────────────────────────────────────────────
        _SectionText(
          showAll: showAll,
          value: item.notes?.isEmpty ?? true ? null : item.notes,
        ),

        // ── Categorized non-photo attachment sections ───────────────────────
        for (final type in attachmentOrder) ...[
          if ((grouped[type] ?? []).isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.md),
            Row(
              children: [
                Expanded(child: SectionHeader(label: labelForType(type))),
                if (onAddAttachment != null && canWrite)
                  IconButton(
                    icon: const Icon(Icons.add_outlined),
                    tooltip: l10n.addItemAttachmentTooltip,
                    onPressed: () => onAddAttachment!(type),
                  ),
              ],
            ),
            for (final attachment in grouped[type]!)
              ItemAttachmentRow(
                key: ValueKey(attachment.id),
                attachment: attachment,
                onPreview: onPreviewAttachment != null
                    ? () => onPreviewAttachment!(attachment)
                    : null,
                onDownload: onDownloadAttachment != null
                    ? () => onDownloadAttachment!(attachment)
                    : null,
                onDelete: onDeleteAttachment != null
                    ? () => onDeleteAttachment!(attachment)
                    : null,
              ),
          ] else if (onAddAttachment != null && canWrite) ...[
            const SizedBox(height: HoomiSpacing.md),
            Center(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.add_outlined),
                label: Text(l10n.itemFormAddAttachment),
                onPressed: () => onAddAttachment!(type),
              ),
            ),
          ],
        ],
      ],
    );
  }
}

/// Detail row with 28dp squared icon container, 13/w400/muted label, 13/w800/ink value.
class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.colors,
  });

  final IconData icon;
  final String label;
  final String value;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: colors.surfaceVariant,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Center(
            child: Icon(icon, size: 16, color: colors.onSurfaceVariant),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionText extends StatelessWidget {
  const _SectionText({required this.value, required this.showAll});

  final String? value;
  final bool showAll;

  @override
  Widget build(BuildContext context) {
    if (value == null || value!.isEmpty) {
      if (!showAll) return const SizedBox.shrink();
      final l10n = AppLocalizations.of(context)!;
      return ListTile(title: Text(l10n.nullFieldPlaceholder));
    }
    return ListTile(title: Text(value!));
  }
}
