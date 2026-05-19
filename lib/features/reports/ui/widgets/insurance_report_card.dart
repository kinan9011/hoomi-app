import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../features/locations/data/locations_repository.dart';
import '../../../../features/locations/models/location_models.dart';
import '../../../../features/tags/data/tags_repository.dart';
import '../../../../features/tags/models/tag_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/insurance_report_controller.dart';
import 'multi_select_chip_field.dart';

// FutureProviders for loading location and tag lists used by this card.
final _locationsListProvider = FutureProvider<List<LocationSummary>>((ref) {
  return ref.read(locationsRepositoryProvider).fetchLocations();
});

final _tagsListProvider = FutureProvider<List<InventoryTag>>((ref) {
  return ref.read(tagsRepositoryProvider).fetchTags();
});

/// Insurance report card with location/tag multi-select, insured-only toggle,
/// and a Generate Report button with loading and inline error states.
class InsuranceReportCard extends ConsumerWidget {
  const InsuranceReportCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final state = ref.watch(insuranceReportControllerProvider);
    final notifier = ref.read(insuranceReportControllerProvider.notifier);

    final locationsAsync = ref.watch(_locationsListProvider);
    final tagsAsync = ref.watch(_tagsListProvider);

    // Build (id, name) records for the multi-select field.
    final locationItems = locationsAsync.maybeWhen(
      data: (locations) =>
          locations.map((l) => (id: l.id, name: l.name)).toList(),
      orElse: () => <({String id, String name})>[],
    );

    final tagItems = tagsAsync.maybeWhen(
      data: (tags) => tags.map((t) => (id: t.id, name: t.name)).toList(),
      orElse: () => <({String id, String name})>[],
    );

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row: icon circle + title/description + button
          Row(
            children: [
              // Icon circle
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colors.accentSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.shield_outlined,
                  color: colors.accent,
                  size: 24,
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.reportsInsuranceTitle,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: colors.ink,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      l10n.reportsInsuranceDescription,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: colors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Locations label
          Text(
            l10n.reportsInsuranceLocationsLabel,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),

          // Locations multi-select
          locationsAsync.when(
            loading: () => const SizedBox(
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            error: (_, e) => MultiSelectChipField(
              items: const [],
              selectedIds: state.selectedLocationIds,
              onToggle: notifier.toggleLocation,
              onAddTap: () {},
              addLabel: l10n.reportsInsuranceAddFilter,
            ),
            data: (_) => MultiSelectChipField(
              items: locationItems,
              selectedIds: state.selectedLocationIds,
              onToggle: notifier.toggleLocation,
              onAddTap: () {
                MultiSelectChipField.showAddDialog(
                  context: context,
                  items: locationItems,
                  selectedIds: state.selectedLocationIds,
                  onToggle: notifier.toggleLocation,
                  title: l10n.reportsInsuranceLocationsLabel,
                );
              },
              addLabel: l10n.reportsInsuranceAddFilter,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Tags label
          Text(
            l10n.reportsInsuranceTagsLabel,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),

          // Tags multi-select
          tagsAsync.when(
            loading: () => const SizedBox(
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            error: (_, e) => MultiSelectChipField(
              items: const [],
              selectedIds: state.selectedTagIds,
              onToggle: notifier.toggleTag,
              onAddTap: () {},
              addLabel: l10n.reportsInsuranceAddFilter,
            ),
            data: (_) => MultiSelectChipField(
              items: tagItems,
              selectedIds: state.selectedTagIds,
              onToggle: notifier.toggleTag,
              onAddTap: () {
                MultiSelectChipField.showAddDialog(
                  context: context,
                  items: tagItems,
                  selectedIds: state.selectedTagIds,
                  onToggle: notifier.toggleTag,
                  title: l10n.reportsInsuranceTagsLabel,
                );
              },
              addLabel: l10n.reportsInsuranceAddFilter,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Insured-only toggle
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.reportsInsuranceInsuredOnlyLabel),
            value: state.insuredOnly,
            onChanged: notifier.setInsuredOnly,
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Generate Report button
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: state.isLoading ? null : notifier.generate,
              style: FilledButton.styleFrom(
                backgroundColor: colors.accent,
                foregroundColor: colors.accentInk,
              ),
              child: state.isLoading
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: colors.accentInk,
                      ),
                    )
                  : Text(l10n.reportsInsuranceGenerate),
            ),
          ),

          // Inline error row
          if (state.error != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            _InlineErrorRow(
              message: l10n.reportsInsuranceError,
              onRetry: notifier.generate,
              retryLabel: l10n.reportsInsuranceRetry,
            ),
          ],
        ],
      ),
    );
  }
}

/// Reusable inline error row: icon + message + retry button.
class _InlineErrorRow extends StatelessWidget {
  const _InlineErrorRow({
    required this.message,
    required this.onRetry,
    required this.retryLabel,
  });

  final String message;
  final VoidCallback onRetry;
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dangerColor = theme.colorScheme.error;

    return Row(
      children: [
        Icon(Icons.error_outline, size: 16, color: dangerColor),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: Text(
            message,
            style: theme.textTheme.bodySmall?.copyWith(color: dangerColor),
          ),
        ),
        TextButton(
          onPressed: onRetry,
          child: Text(retryLabel),
        ),
      ],
    );
  }
}
