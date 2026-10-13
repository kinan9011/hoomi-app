import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/websocket/websocket_event.dart';
import '../../../../core/websocket/websocket_provider.dart';
import '../../../../features/locations/data/locations_repository.dart';
import '../../../../features/tags/data/tags_repository.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../settings/controllers/active_group_notifier.dart';
import '../controllers/insurance_report_controller.dart';
import 'multi_select_chip_field.dart';
import 'report_card.dart';

typedef _Option = ({String id, String name});

/// Refetches the options when another client changes them, so a deleted
/// location/tag drops out of the filter (see [_FilterField]).
void _refetchOn(Ref ref, bool Function(WsEvent) test) {
  ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
    final event = next.valueOrNull;
    if (event != null && test(event)) ref.invalidateSelf();
  });
}

// Filter options for the active group; refetched on group switch and
// dropped when the screen closes.
final _locationOptionsProvider = FutureProvider.autoDispose<List<_Option>>((
  ref,
) async {
  ref.watch(activeGroupIdProvider);
  _refetchOn(ref, (e) => e is WsEventLocationMutated);
  final locations = await ref
      .read(locationsRepositoryProvider)
      .fetchLocations();
  return [
    for (final l in locations)
      // Parent prefix tells apart same-named rooms in different places.
      (
        id: l.id,
        name: l.parent == null ? l.name : '${l.parent!.name} / ${l.name}',
      ),
  ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
});

final _tagOptionsProvider = FutureProvider.autoDispose<List<_Option>>((
  ref,
) async {
  ref.watch(activeGroupIdProvider);
  _refetchOn(ref, (e) => e is WsEventTagMutated);
  final tags = await ref.read(tagsRepositoryProvider).fetchTags();
  return [for (final t in tags) (id: t.id, name: t.name)]
    ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
});

/// Insurance report: optional location/tag filters, insured-only toggle,
/// Generate PDF.
class InsuranceReportCard extends ConsumerWidget {
  const InsuranceReportCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(insuranceReportControllerProvider);
    final notifier = ref.read(insuranceReportControllerProvider.notifier);
    final error = state.error;
    final cachedAt = state.cachedCopySavedAt;

    return ReportCard(
      icon: Icons.shield_outlined,
      title: l10n.reportsInsuranceTitle,
      description: l10n.reportsInsuranceDescription,
      actionLabel: l10n.reportsInsuranceGenerate,
      busyLabel: l10n.reportsInsuranceGenerating,
      busy: state.isLoading,
      onAction: (origin) => notifier.generate(
        shareOrigin: origin,
        lang: Localizations.localeOf(context).languageCode,
      ),
      errorText: error == null ? null : reportErrorMessage(l10n, error),
      noticeText: cachedAt == null
          ? null
          : reportCachedCopyNotice(context, l10n, cachedAt),
      children: [
        _FilterField(
          provider: _locationOptionsProvider,
          label: l10n.reportsInsuranceLocationsLabel,
          emptyLabel: l10n.reportsInsuranceAllLocations,
          noItemsLabel: l10n.reportsInsuranceNoLocations,
          selectedIds: state.selectedLocationIds,
          onChanged: notifier.setLocations,
        ),
        const SizedBox(height: HoomiSpacing.md),
        _FilterField(
          provider: _tagOptionsProvider,
          label: l10n.reportsInsuranceTagsLabel,
          emptyLabel: l10n.reportsInsuranceAllTags,
          noItemsLabel: l10n.reportsInsuranceNoTags,
          selectedIds: state.selectedTagIds,
          onChanged: notifier.setTags,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.reportsInsuranceInsuredOnlyLabel),
          value: state.insuredOnly,
          onChanged: notifier.setInsuredOnly,
        ),
      ],
    );
  }
}

class _FilterField extends ConsumerWidget {
  const _FilterField({
    required this.provider,
    required this.label,
    required this.emptyLabel,
    required this.noItemsLabel,
    required this.selectedIds,
    required this.onChanged,
  });

  final AutoDisposeFutureProvider<List<_Option>> provider;
  final String label;
  final String emptyLabel;
  final String noItemsLabel;
  final List<String> selectedIds;
  final ValueChanged<List<String>> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final options = ref.watch(provider);
    // Drop selections whose location/tag no longer exists, so their IDs
    // are not sent as hidden filters.
    ref.listen(provider, (_, next) {
      final items = next.valueOrNull;
      if (items == null) return;
      final known = {for (final o in items) o.id};
      final kept = selectedIds.where(known.contains).toList();
      if (kept.length != selectedIds.length) onChanged(kept);
    });

    return options.when(
      // Keep the chips usable while a refetch is in flight.
      skipLoadingOnRefresh: true,
      data: (items) => MultiSelectChipField(
        label: label,
        items: items,
        selectedIds: selectedIds,
        onChanged: onChanged,
        addLabel: l10n.reportsInsuranceAddFilter,
        emptyLabel: emptyLabel,
        noItemsLabel: noItemsLabel,
      ),
      loading: () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelLarge),
          const SizedBox(height: HoomiSpacing.sm),
          const LinearProgressIndicator(),
        ],
      ),
      error: (_, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelLarge),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.reportsInsuranceFiltersError,
                  style: theme.textTheme.bodySmall,
                ),
              ),
              TextButton(
                onPressed: () => ref.invalidate(provider),
                child: Text(l10n.reportsInsuranceRetry),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
