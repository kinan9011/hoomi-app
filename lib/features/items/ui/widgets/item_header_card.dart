import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

/// Vue item-page header card parity: avatar, breadcrumb, title, tag chips,
/// created/updated timestamps, description, "show empty" toggle, copy URL.
///
/// Mount above the tabs so the Vue single-page layout — header visible
/// regardless of which tab is active — is preserved.
class ItemHeaderCard extends ConsumerWidget {
  const ItemHeaderCard({
    super.key,
    required this.item,
    required this.path,
    required this.showAll,
    required this.onShowAllChanged,
  });

  final ItemDetail item;
  final List<ItemPathEntry> path;
  final bool showAll;
  final ValueChanged<bool> onShowAllChanged;

  Future<void> _copyLink(BuildContext context, AppLocalizations l10n) async {
    final messenger = ScaffoldMessenger.of(context);
    final path = Uri.parse('/items/${item.id}').toString();
    await Clipboard.setData(ClipboardData(text: path));
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.shareLinkCopied)),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFmt = DateFormat.yMd(locale).add_jm();

    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(color: colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colors.secondaryContainer,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Icon(
                    Icons.inventory_2_outlined,
                    color: colors.onSecondaryContainer,
                    size: 28,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (path.isNotEmpty) _Breadcrumb(path: path),
                      Text(
                        item.name,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      if (item.tags.isNotEmpty) ...[
                        const SizedBox(height: HoomiSpacing.xs),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final tag in item.tags)
                              _TagPill(name: tag.name, color: tag.color),
                          ],
                        ),
                      ],
                      const SizedBox(height: HoomiSpacing.xs),
                      Wrap(
                        spacing: HoomiSpacing.sm,
                        runSpacing: 2,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          _MetaText(
                            icon: Icons.history_outlined,
                            text: l10n.itemCreatedAt(dateFmt.format(item.createdAt.toLocal())),
                          ),
                          const Text('·'),
                          _MetaText(
                            icon: Icons.update_outlined,
                            text: l10n.itemUpdatedAt(dateFmt.format(item.updatedAt.toLocal())),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.link, size: 18),
                            tooltip: l10n.copyItemLinkTooltip,
                            onPressed: () => _copyLink(context, l10n),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if ((item.description ?? '').isNotEmpty) ...[
              const Divider(height: HoomiSpacing.lg),
              Text(
                item.description!,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Switch(
                  value: showAll,
                  onChanged: onShowAllChanged,
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Text(l10n.showAllFieldsTooltip),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Breadcrumb extends StatelessWidget {
  const _Breadcrumb({required this.path});

  final List<ItemPathEntry> path;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final children = <Widget>[];
    for (var i = 0; i < path.length; i++) {
      final part = path[i];
      final isLast = i == path.length - 1;
      if (i > 0) {
        children.add(Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Icon(Icons.chevron_right, size: 14, color: colors.outline),
        ));
      }
      if (isLast) {
        children.add(Text(
          part.name,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurface,
              ),
        ));
      } else {
        children.add(InkWell(
          onTap: () {
            final route = part.type == ItemPathEntryType.item
                ? '/items/${part.id}'
                : '/location/${part.id}';
            context.push(route);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              part.name,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    decoration: TextDecoration.underline,
                  ),
            ),
          ),
        ));
      }
    }
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: children,
    );
  }
}

class _TagPill extends StatelessWidget {
  const _TagPill({required this.name, this.color});

  final String name;
  final String? color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Color? bg;
    Color? fg;
    if (color != null) {
      try {
        final hex = color!.replaceAll('#', '');
        if (hex.length == 6) {
          bg = Color(0xFF000000 | int.parse(hex, radix: 16));
          fg = Colors.white;
        }
      } catch (_) {}
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg ?? scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Text(
        name,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: fg ?? scheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

class _MetaText extends StatelessWidget {
  const _MetaText({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: colors.outline),
        const SizedBox(width: 4),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
        ),
      ],
    );
  }
}
