import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/routing/generated/manifest.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/inline_error_banner.dart';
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

/// Body of the item detail page (`hoomi-screens1.jsx:104-108`): Details
/// facts, item information, description, tags, the field sections and
/// attachments. The name, photos and breadcrumb are the page's hero.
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

  /// Server breadcrumb; shown by the page hero, kept for callers.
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
    final locale = Localizations.localeOf(context).toLanguageTag();
    final currency = NumberFormat.simpleCurrency(locale: locale);
    final day = DateFormat.yMMMd(locale);
    final dateFmt = DateFormat.yMd(locale).add_jm();
    String? date(DateTime? d) => d == null ? null : day.format(d);
    String? money(num? v) => v == null ? null : currency.format(v);
    String? text(String? v) => (v ?? '').trim().isEmpty ? null : v!.trim();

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

    String labelForType(String type) => switch (type) {
      'warranty' => l10n.attachmentSectionWarranty,
      'manual' => l10n.attachmentSectionManuals,
      'receipt' => l10n.attachmentSectionReceipts,
      _ => l10n.attachmentSectionOther,
    };

    final canAdd = onAddAttachment != null && canWrite;
    final assetId = item.assetId.trim();
    final info = <(IconData, String, String?)>[
      (Icons.qr_code_2_rounded, l10n.itemFormAssetIdLabel, text(assetId)),
      (
        Icons.fingerprint_rounded,
        l10n.itemFormSerialNumberLabel,
        text(item.serialNumber),
      ),
      (
        Icons.info_outline_rounded,
        l10n.itemFormModelNumberLabel,
        text(item.modelNumber),
      ),
      (
        Icons.factory_outlined,
        l10n.itemFormManufacturerLabel,
        text(item.manufacturer),
      ),
      (
        Icons.fact_check_outlined,
        l10n.itemFormConditionLabel,
        text(item.condition) == null
            ? null
            : ConditionEntryTile.conditionLabel(l10n, item.condition!),
      ),
      (
        Icons.add_circle_outline_rounded,
        l10n.createdAt,
        dateFmt.format(item.createdAt.toLocal()),
      ),
      (
        Icons.update_rounded,
        l10n.updatedAt,
        dateFmt.format(item.updatedAt.toLocal()),
      ),
    ].where((r) => showAll || r.$3 != null).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: l10n.tabDetails),
        _DetailFacts(item: item, canEditQuantity: canEditQuantity),
        SecTitle(title: l10n.itemInformationSection),
        GlassList(
          children: [
            for (final (icon, label, value) in info)
              _InfoRow(icon: icon, label: label, value: value),
          ],
        ),
        if (text(item.description) != null) ...[
          SecTitle(title: l10n.description),
          GlassCard(
            child: Text(
              item.description!.trim(),
              style: hText(context, 15, height: 1.45),
            ),
          ),
        ],
        if (item.tags.isNotEmpty) ...[
          SecTitle(title: l10n.itemTagsSection),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tag in item.tags)
                HPill(label: tag.name, icon: Icons.sell_rounded),
            ],
          ),
        ],
        _FieldSection(
          title: l10n.purchaseSection,
          showAll: showAll,
          rows: [
            (l10n.itemFormPurchasePriceLabel, money(item.purchasePrice)),
            (l10n.itemFormPurchaseFromLabel, text(item.purchaseFrom)),
            (l10n.purchaseDateLabel, date(item.purchaseTime)),
          ],
        ),
        _FieldSection(
          title: l10n.warrantySection,
          showAll: showAll,
          header: item.lifetimeWarranty
              ? HPill(
                  label: l10n.lifetimeWarrantyLabel,
                  tone: HTone.ok,
                  icon: Icons.verified_user_rounded,
                )
              : null,
          rows: [
            (l10n.warrantyExpiresLabel, date(item.warrantyExpires)),
            (l10n.itemFormWarrantyDetailsLabel, text(item.warrantyDetails)),
          ],
        ),
        if (item.insured)
          _FieldSection(
            title: l10n.insuranceSection,
            showAll: showAll,
            rows: [
              (
                l10n.itemFormInsuranceProviderLabel,
                text(item.insuranceProvider),
              ),
              (l10n.itemFormInsuranceValueLabel, money(item.insuranceValue)),
              (l10n.insuranceCoverageStartLabel, date(item.insuranceStartDate)),
              (l10n.insuranceCoverageEndLabel, date(item.insuranceEndDate)),
              (
                l10n.insurancePolicyNumberLabel,
                text(item.insurancePolicyNumber),
              ),
              (l10n.insuranceNotesLabel, text(item.insuranceNotes)),
            ],
          ),
        if (item.soldTime != null)
          _FieldSection(
            title: l10n.soldDetailsSection,
            showAll: showAll,
            rows: [
              (l10n.soldDateLabel, date(item.soldTime)),
              (l10n.soldToLabel, text(item.soldTo)),
              (l10n.soldPriceLabel, money(item.soldPrice)),
              (l10n.soldNotesLabel, text(item.soldNotes)),
            ],
          ),
        _FieldSection(
          title: l10n.customFieldsSection,
          showAll: showAll,
          emptyLabel: l10n.noCustomFields,
          rows: [
            for (final field in item.fields)
              (field.name, _customFieldValue(l10n, field)),
          ],
        ),
        // ── Sub-items (top-level items only) (ITEM-02) ─────────────────────
        if (item.parent == null) _SubItems(itemId: item.id),
        if (showAll || text(item.notes) != null) ...[
          SecTitle(title: l10n.itemFormNotesLabel),
          GlassCard(
            child: Text(
              text(item.notes) ?? l10n.nullFieldPlaceholder,
              style: hText(context, 15, height: 1.45),
            ),
          ),
        ],

        // ── Categorized non-photo attachments ──────────────────────────────
        SecTitle(title: l10n.attachmentsSection),
        for (final type in attachmentOrder)
          if (grouped[type]!.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 0, 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      labelForType(type),
                      style: hText(context, 15, weight: FontWeight.w800),
                    ),
                  ),
                  if (canAdd)
                    HIconButton(
                      icon: Icons.add_outlined,
                      label: l10n.addItemAttachmentTooltip,
                      onPressed: () => onAddAttachment!(type),
                    ),
                ],
              ),
            ),
            GlassList(
              children: [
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
              ],
            ),
          ],
        // Empty groups: one "add" row each, so the category stays explicit.
        if (canAdd && attachmentOrder.any((t) => grouped[t]!.isEmpty))
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: GlassList(
              children: [
                for (final type in attachmentOrder)
                  if (grouped[type]!.isEmpty)
                    HRow(
                      leading: Icon(
                        Icons.attach_file_rounded,
                        color: context.glass.inkSoft,
                      ),
                      title: Text(labelForType(type)),
                      subtitle: Text(l10n.itemFormAddAttachment),
                      trailing: Icon(
                        Icons.add_rounded,
                        color: context.glass.accentText,
                      ),
                      onTap: () => onAddAttachment!(type),
                    ),
              ],
            ),
          )
        else if (item.nonPhotoAttachments.isEmpty)
          GlassCard(
            child: Text(
              l10n.itemDetailSectionEmpty,
              style: hText(context, 14.5, color: context.glass.inkSoft),
            ),
          ),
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

/// Worth / Bought / Warranty until / How many tiles (`hoomi-screens1.jsx:105`);
/// "How many" is an inline stepper (PATCH right away) for editors.
class _DetailFacts extends ConsumerWidget {
  const _DetailFacts({required this.item, required this.canEditQuantity});

  final ItemDetail item;
  final bool canEditQuantity;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final day = DateFormat.yMMMd(locale);
    final controller = ref.read(itemDetailControllerProvider(item.id).notifier);
    final quantity = canEditQuantity
        ? KeyedSubtree(
            key: const Key('itemDetailQuantity'),
            child: HStepper(
              value: item.quantity,
              onChanged: (v) =>
                  controller.patchQuantity(v.toInt() - item.quantity),
            ),
          )
        : _factValue(
            context,
            '${item.quantity}',
            const Key('itemDetailQuantity'),
          );
    final tiles = [
      _FactTile(
        icon: Icons.sell_rounded,
        label: l10n.itemDetailFactWorth,
        value: _factValue(
          context,
          item.purchasePrice == null
              ? null
              : NumberFormat.simpleCurrency(
                  locale: locale,
                ).format(item.purchasePrice),
        ),
      ),
      _FactTile(
        icon: Icons.event_rounded,
        label: l10n.itemDetailFactBought,
        value: _factValue(
          context,
          item.purchaseTime == null ? null : day.format(item.purchaseTime!),
        ),
      ),
      _FactTile(
        icon: Icons.verified_user_rounded,
        label: l10n.itemDetailFactWarrantyUntil,
        value: _factValue(
          context,
          item.lifetimeWarranty
              ? l10n.lifetimeWarrantyLabel
              : item.warrantyExpires == null
              ? null
              : day.format(item.warrantyExpires!),
        ),
      ),
      _FactTile(
        icon: Icons.tag_rounded,
        label: l10n.itemDetailFactHowMany,
        value: quantity,
      ),
    ];
    return Column(
      children: [
        for (var i = 0; i < tiles.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: tiles[i]),
                const SizedBox(width: 10),
                Expanded(child: tiles[i + 1]),
              ],
            ),
          ),
        ],
      ],
    );
  }

  static Widget _factValue(BuildContext context, String? v, [Key? key]) => Text(
    v == null || v.isEmpty
        ? AppLocalizations.of(context)!.nullFieldPlaceholder
        : v,
    key: key,
    style: hText(context, 17, weight: FontWeight.w800),
  );
}

/// One `HFacts` tile whose value can be any widget (the stepper).
class _FactTile extends StatelessWidget {
  const _FactTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return GlassCard(
      flat: true,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: g.inkSoft),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: hText(
                    context,
                    13,
                    weight: FontWeight.w700,
                    color: g.inkSoft,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          value,
        ],
      ),
    );
  }
}

/// Icon-led value row with its label underneath.
class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label, this.value});

  final IconData icon;
  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return HRow(
      leading: Icon(icon, size: 22, color: context.glass.inkSoft),
      title: Text(value ?? l10n.nullFieldPlaceholder),
      subtitle: Text(label),
    );
  }
}

/// `SecTitle` + glass card of label/value rows. Empty rows show "—" under
/// "Show all fields"; otherwise an empty section collapses to one summary
/// line.
class _FieldSection extends StatelessWidget {
  const _FieldSection({
    required this.title,
    required this.rows,
    required this.showAll,
    this.header,
    this.emptyLabel,
  });

  final String title;
  final List<(String, String?)> rows;
  final bool showAll;
  final Widget? header;
  final String? emptyLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final shown = rows.where((r) => showAll || r.$2 != null).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: title),
        if (header != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: header,
            ),
          ),
        if (shown.isEmpty)
          GlassCard(
            child: Text(
              emptyLabel ?? l10n.itemDetailSectionEmpty,
              style: hText(context, 14.5, color: g.inkSoft),
            ),
          )
        else
          GlassList(
            children: [
              for (final (label, value) in shown)
                HRow(
                  title: Text(value ?? l10n.nullFieldPlaceholder),
                  subtitle: Text(label),
                ),
            ],
          ),
      ],
    );
  }
}

/// Child items; hidden until there is something to show (or it failed).
class _SubItems extends ConsumerWidget {
  const _SubItems({required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final subItemsAsync = ref.watch(itemSubItemsProvider(itemId));
    // No spinner flash for the common no-children case.
    final hide = subItemsAsync.maybeWhen(
      data: (s) => s.isEmpty,
      error: (_, _) => false,
      orElse: () => true,
    );
    if (hide) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: l10n.subItemsSectionLabel),
        ...subItemsAsync.when(
          loading: () => const <Widget>[],
          error: (e, _) => [
            HoomiInlineErrorBanner(
              message: l10n.itemDetailSubItemsError,
              retryLabel: l10n.commonRetry,
              onRetry: () => ref.invalidate(itemSubItemsProvider(itemId)),
            ),
          ],
          data: (subItems) => [
            GlassList(
              children: [
                for (final sub in subItems)
                  HRow(
                    leading: Icon(
                      Icons.inventory_2_rounded,
                      color: context.glass.inkSoft,
                    ),
                    title: Text(sub.name),
                    trailing: Icon(
                      Icons.chevron_right_rounded,
                      color: context.glass.inkMuted,
                    ),
                    onTap: () => context.push(Routes.itemsDetail_(id: sub.id)),
                  ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
