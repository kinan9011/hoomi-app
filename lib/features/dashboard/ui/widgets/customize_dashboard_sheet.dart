import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/providers.dart';
import '../../data/dashboard_layout_controller.dart';

/// Bottom sheet letting the user reorder and hide/show dashboard sections.
/// Only sections whose module is currently enabled are listed — a disabled
/// module's section is already absent regardless of its hidden flag.
class CustomizeDashboardSheet extends ConsumerWidget {
  const CustomizeDashboardSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const CustomizeDashboardSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final layout = ref.watch(dashboardLayoutControllerProvider);
    final layoutController = ref.read(
      dashboardLayoutControllerProvider.notifier,
    );
    final enabledModules = ref.watch(enabledModulesProvider);

    final available = layout.order
        .where((id) => id.isEnabledFor(enabledModules))
        .toList(growable: false);

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.dashboardCustomizeTitle,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  TextButton(
                    onPressed: layoutController.reset,
                    child: Text(l10n.dashboardCustomizeReset),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ReorderableListView.builder(
                scrollController: scrollController,
                itemCount: available.length,
                onReorder: (oldIndex, newIndex) {
                  final reordered = [...available];
                  if (newIndex > oldIndex) newIndex -= 1;
                  final moved = reordered.removeAt(oldIndex);
                  reordered.insert(newIndex, moved);
                  // Sections whose module is currently disabled aren't shown
                  // here — keep them, in their old relative order, after the
                  // ones the user just reordered.
                  final untouched = layout.order.where(
                    (id) => !available.contains(id),
                  );
                  layoutController.setOrder([...reordered, ...untouched]);
                },
                itemBuilder: (context, index) {
                  final id = available[index];
                  final hidden = layout.hidden.contains(id);
                  return SwitchListTile(
                    key: ValueKey(id),
                    secondary: Icon(id.icon),
                    title: Text(id.label(l10n)),
                    value: !hidden,
                    onChanged: (value) =>
                        layoutController.setHidden(id, hidden: !value),
                  );
                },
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(l10n.dashboardCustomizeDone),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
