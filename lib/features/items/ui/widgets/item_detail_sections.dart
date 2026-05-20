import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_detail_controller.dart';
import '../../data/items_repository.dart';
import '../../models/item_models.dart';
import 'item_qr_card.dart';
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
    this.onPreviewAttachment,
    this.onDownloadAttachment,
    this.onDeleteAttachment,
  });

  final ItemDetail item;
  final List<ItemPathEntry> path;
  final bool showAll;
  final void Function(String attachmentId)? onSetPrimary;
  final void Function(ItemAttachment)? onPreviewAttachment;
  final void Function(ItemAttachment)? onDownloadAttachment;
  final void Function(ItemAttachment)? onDeleteAttachment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final currency = NumberFormat.simpleCurrency(locale: locale);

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

    IconData iconForType(String type) {
      switch (type) {
        case 'warranty':
          return Icons.verified_user;
        case 'manual':
          return Icons.menu_book;
        case 'receipt':
          return Icons.receipt_long;
        default:
          return Icons.attach_file;
      }
    }

    Widget sectionHeader(String title) => Padding(
          padding: const EdgeInsets.only(
            left: HoomiSpacing.md,
            right: HoomiSpacing.md,
            top: HoomiSpacing.md,
            bottom: HoomiSpacing.sm,
          ),
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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

        // ── QR card (shown when item has an assetId) ───────────────────────
        if (item.assetId.isNotEmpty) ...[
          ItemQrCard(assetId: item.assetId, itemName: item.name),
          const SizedBox(height: HoomiSpacing.md),
        ],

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
              if ((item.description ?? '').isNotEmpty) Text(item.description!),
              if ((item.serialNumber ?? '').isNotEmpty)
                Text(l10n.itemSerialLabel(item.serialNumber!)),
              if ((item.modelNumber ?? '').isNotEmpty)
                Text(l10n.itemModelLabel(item.modelNumber!)),
              if ((item.manufacturer ?? '').isNotEmpty)
                Text(l10n.itemManufacturerLabel(item.manufacturer!)),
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
          ],
        ),

        // ── Insurance section ──────────────────────────────────────────────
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

        // ── Notes ──────────────────────────────────────────────────────────
        _SectionText(
          showAll: showAll,
          value: item.notes?.isEmpty ?? true ? null : item.notes,
        ),

        // ── Categorized non-photo attachment sections ───────────────────────
        for (final type in attachmentOrder)
          if ((grouped[type] ?? []).isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.md),
            sectionHeader(labelForType(type)),
            for (final attachment in grouped[type]!)
              ListTile(
                leading: Icon(iconForType(type)),
                title: Text(attachment.title),
                subtitle: Text(attachment.mimeType ?? attachment.type),
              ),
          ],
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
