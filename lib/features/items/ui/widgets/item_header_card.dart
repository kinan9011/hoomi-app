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
      if (i > 0) {
        children.add(Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Icon(Icons.chevron_right, size: 14, color: colors.outline),
        ));
      }
    }
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      children: children,
    );
  }
}
