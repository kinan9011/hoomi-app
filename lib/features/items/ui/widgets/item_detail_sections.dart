import 'package:flutter/material.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/routing/generated/manifest.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_detail_controller.dart';
import '../../data/items_repository.dart';
import '../../models/item_models.dart';
import 'condition_entry_tile.dart';
import 'item_attachment_row.dart';

final itemSubItemsProvider = FutureProvider.autoDispose
    .family<List<ItemSummary>, String>((ref, itemId) async {
      final repo = ref.read(itemsRepositoryProvider);
      final page = await repo.fetchItems(
        const ItemsQuery().copyWith(parentId: itemId, pageSize: 25),
      );
      return page.items.where((i) => i.id != itemId).toList(growable: false);
    });

class ItemDetailSections extends ConsumerWidget {
  const ItemDetailSections({
    super.key,
    required this.item,
    required this.path,
    required this.showAll,
    this.onSetPrimary,
    this.canWrite = true,
    this.canEditQuantity = true,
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
  final bool canEditQuantity;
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

    final pathChips = path.isNotEmpty
        ? path
        : [
            if (item.location != null)
              ItemPathEntry(
                type: ItemPathEntryType.location,
                id: item.location!.id,
                name: item.location!.name,
              ),
          ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ItemHeaderCard(item: item, canEditQuantity: canEditQuantity),
        const SizedBox(height: HoomiSpacing.md),
        if ((item.description ?? '').isNotEmpty) ...[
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
          const SizedBox(height: HoomiSpacing.md),
        ],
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
              if (pathChips.isEmpty)
                Text(
                  l10n.itemDetailsNoLocation,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
                ),
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: pathChips
                    .map(
                      (entry) => entry.id == item.id
                          ? Chip(label: Text(entry.name))
                          : ActionChip(
                              label: Text(entry.name),
                              onPressed: () => context.push(
                                entry.type == ItemPathEntryType.location
                                    ? Routes.locationDetail_(id: entry.id)
                                    : Routes.itemsDetail_(id: entry.id),
                              ),
                            ),
                    )
                    .toList(growable: false),
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),

        if (item.tags.isNotEmpty) ...[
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
              if ((item.condition ?? '').isNotEmpty) ...[
                detailRow(
                  Icons.fact_check_outlined,
                  l10n.itemFormConditionLabel,
                  ConditionEntryTile.conditionLabel(l10n, item.condition!),
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],
              detailRow(
                Icons.add_circle_outline,
                l10n.createdAt,
                dateFmt.format(item.createdAt.toLocal()),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              detailRow(
                Icons.update,
                l10n.updatedAt,
                dateFmt.format(item.updatedAt.toLocal()),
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
                  subtitle: Text(_customFieldValue(l10n, field)),
                ),
          ],
        ),

        // ── Sub-items section (top-level items only) (ITEM-02) ─────────────
        if (item.parent == null)
          Consumer(
            builder: (context, ref, _) {
              final subItemsAsync = ref.watch(itemSubItemsProvider(item.id));
              // Only show the section once we know there is something to
              // show (or something went wrong) — no spinner flash for the
              // common no-children case.
              final hide = subItemsAsync.maybeWhen(
                data: (s) => s.isEmpty,
                error: (_, _) => false,
                orElse: () => true,
              );
              if (hide) return const SizedBox.shrink();
              return ExpansionTile(
                initiallyExpanded: true,
                title: Text(l10n.subItemsSectionLabel),
                children: subItemsAsync.when(
                  loading: () => const [],
                  error: (e, _) => [
                    HoomiInlineErrorBanner(
                      message: l10n.itemDetailSubItemsError,
                      retryLabel: l10n.commonRetry,
                      onRetry: () =>
                          ref.invalidate(itemSubItemsProvider(item.id)),
                    ),
                  ],
                  data: (subItems) => [
                    for (final sub in subItems)
                      ListTile(
                        title: Text(sub.name),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () =>
                            context.push(Routes.itemsDetail_(id: sub.id)),
                      ),
                  ],
                ),
              );
            },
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

String _customFieldValue(AppLocalizations l10n, ItemCustomField field) {
  return switch (field.type) {
    'boolean' =>
      field.booleanValue ? l10n.itemDetailFieldYes : l10n.itemDetailFieldNo,
    'number' => NumberFormat.decimalPattern().format(field.numberValue),
    _ =>
      field.textValue.isNotEmpty ? field.textValue : l10n.nullFieldPlaceholder,
  };
}

/// Top-of-page summary: name, asset ID and the inline quantity stepper.
class _ItemHeaderCard extends ConsumerWidget {
  const _ItemHeaderCard({required this.item, required this.canEditQuantity});

  final ItemDetail item;
  final bool canEditQuantity;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final controller = ref.read(itemDetailControllerProvider(item.id).notifier);
    final assetId = item.assetId.trim();

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.name, style: theme.textTheme.headlineSmall),
          if (assetId.isNotEmpty || item.archived) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Wrap(
              spacing: HoomiSpacing.xs,
              runSpacing: HoomiSpacing.xs,
              children: [
                if (assetId.isNotEmpty)
                  HoomiMetaChip(
                    icon: Icons.qr_code_2,
                    label: '${l10n.itemFormAssetIdLabel} $assetId',
                  ),
                if (item.archived)
                  HoomiMetaChip(
                    icon: Icons.archive_outlined,
                    label: l10n.itemFormArchivedLabel,
                  ),
              ],
            ),
          ],
          const SizedBox(height: HoomiSpacing.sm),
          // ── Inline quantity control (ITEM-09) ────────────────────────────
          // Label in an Expanded, stepper sized to its content: the label
          // wraps before the buttons get squeezed.
          Row(
            children: [
              Expanded(
                child: Text(l10n.quantity, style: theme.textTheme.titleMedium),
              ),
              if (canEditQuantity)
                IconButton(
                  icon: const Icon(Icons.remove_outlined),
                  tooltip: l10n.decreaseQuantityTooltip,
                  onPressed: item.quantity <= 1
                      ? null
                      : () => controller.patchQuantity(-1),
                ),
              ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 32),
                child: Text(
                  '${item.quantity}',
                  key: const Key('itemDetailQuantity'),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge,
                ),
              ),
              if (canEditQuantity)
                IconButton(
                  icon: const Icon(Icons.add_outlined),
                  tooltip: l10n.increaseQuantityTooltip,
                  onPressed: () => controller.patchQuantity(1),
                ),
            ],
          ),
        ],
      ),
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
