import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemMaintenanceTimeline extends StatelessWidget {
  const ItemMaintenanceTimeline({super.key, required this.entries});

  final List<MaintenanceEntrySummary> entries;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.maintenanceHistoryTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: HoomiSpacing.md),
          if (entries.isEmpty)
            EmptyStateView(
              icon: Icons.build_circle_outlined,
              title: l10n.noMaintenanceHistoryTitle,
              subtitle: l10n.noMaintenanceHistoryBody,
            )
          else
            Column(
              children: [
                for (var index = 0; index < entries.length; index++) ...[
                  if (index > 0) const Divider(height: HoomiSpacing.lg),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.build_outlined),
                    title: Text(entries[index].name),
                    subtitle: Text(
                      entries[index].scheduledDate != null
                          ? dateFormat.format(entries[index].scheduledDate!)
                          : entries[index].completedDate != null
                          ? dateFormat.format(entries[index].completedDate!)
                          : l10n.noDate,
                    ),
                  ),
                ],
              ],
            ),
        ],
      ),
    );
  }
}
