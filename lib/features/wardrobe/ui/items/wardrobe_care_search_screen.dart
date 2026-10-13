// `/wardrobe/care/search` (Wave 5) — bare item-id search by care filters
// (`GET care/search`), resolved against the already-fetched item list for
// card rendering. Readable by members (the endpoint has no owner check).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../data/wardrobe_lifecycle_repository.dart';
import '../../models/wardrobe_core_models.dart';
import 'wardrobe_item_format.dart';
import 'widgets/wardrobe_care_section.dart';
import 'widgets/wardrobe_item_card.dart';

enum _CareSearchStatus { idle, loading, loaded, failure }

class WardrobeCareSearchScreen extends ConsumerStatefulWidget {
  const WardrobeCareSearchScreen({super.key});

  @override
  ConsumerState<WardrobeCareSearchScreen> createState() =>
      _WardrobeCareSearchScreenState();
}

class _WardrobeCareSearchScreenState
    extends ConsumerState<WardrobeCareSearchScreen> {
  String? _washTemp;
  String? _washProcess;
  String? _bleach;
  String? _dry;
  String? _iron;
  String? _professionalCare;

  _CareSearchStatus _status = _CareSearchStatus.idle;
  List<String> _resultIds = const [];

  Future<void> _search() async {
    setState(() => _status = _CareSearchStatus.loading);
    try {
      final response = await ref
          .read(wardrobeLifecycleRepositoryProvider)
          .searchCare(
            washTemp: _washTemp,
            washProcess: _washProcess,
            bleach: _bleach,
            dry: _dry,
            iron: _iron,
            professionalCare: _professionalCare,
          );
      if (!mounted) return;
      setState(() {
        _resultIds = response.itemIds;
        _status = _CareSearchStatus.loaded;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _status = _CareSearchStatus.failure);
    }
  }

  bool get _hasFilters =>
      _washTemp != null ||
      _washProcess != null ||
      _bleach != null ||
      _dry != null ||
      _iron != null ||
      _professionalCare != null;

  void _clearFilters() {
    setState(() {
      _washTemp = null;
      _washProcess = null;
      _bleach = null;
      _dry = null;
      _iron = null;
      _professionalCare = null;
      _status = _CareSearchStatus.idle;
      _resultIds = const [];
      _formGeneration++;
    });
  }

  /// Bumped by [_clearFilters] so the dropdowns (which only read their
  /// initial value) rebuild empty.
  int _formGeneration = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // The items controller already auto-loads on creation; reuse its
    // snapshot to hydrate result ids into card-ready rows rather than
    // fetching per-hit detail (search.md's "no N+1" rule applies here too).
    final itemsState = ref.watch(wardrobeItemsControllerProvider);
    final byId = {for (final item in itemsState.items) item.id: item};
    final resolved = [
      for (final id in _resultIds)
        if (byId[id] != null) byId[id]!,
    ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    // Results arrived before the item list did: keep the spinner up rather
    // than claiming "no matches".
    final hydrating =
        _resultIds.isNotEmpty &&
        itemsState.items.isEmpty &&
        (itemsState.status == WardrobeItemsStatus.loading ||
            itemsState.status == WardrobeItemsStatus.initial);
    final loading = _status == _CareSearchStatus.loading || hydrating;

    final filters = <Widget>[
      _CareFilterDropdown(
        label: l10n.wardrobeCareWashTempLabel,
        options: kWardrobeWashTemps,
        value: _washTemp,
        onChanged: (v) => setState(() => _washTemp = v),
      ),
      _CareFilterDropdown(
        label: l10n.wardrobeCareWashProcessLabel,
        options: kWardrobeWashProcesses,
        value: _washProcess,
        onChanged: (v) => setState(() => _washProcess = v),
      ),
      _CareFilterDropdown(
        label: l10n.wardrobeCareBleachLabel,
        options: kWardrobeBleach,
        value: _bleach,
        onChanged: (v) => setState(() => _bleach = v),
      ),
      _CareFilterDropdown(
        label: l10n.wardrobeCareDryLabel,
        options: kWardrobeDry,
        value: _dry,
        onChanged: (v) => setState(() => _dry = v),
      ),
      _CareFilterDropdown(
        label: l10n.wardrobeCareIronLabel,
        options: kWardrobeIron,
        value: _iron,
        onChanged: (v) => setState(() => _iron = v),
      ),
      _CareFilterDropdown(
        label: l10n.wardrobeCareProfessionalCareLabel,
        options: kWardrobeProfessionalCare,
        value: _professionalCare,
        onChanged: (v) => setState(() => _professionalCare = v),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeCareSearchTitle)),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 840),
            // One scroll view for filters + results: six dropdowns would
            // otherwise leave no room for results on a phone (or overflow
            // at large text sizes).
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  sliver: SliverToBoxAdapter(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        // Two columns of dropdowns when there is room.
                        final twoColumns = constraints.maxWidth >= 560;
                        final fieldWidth = twoColumns
                            ? (constraints.maxWidth - HoomiSpacing.md) / 2
                            : constraints.maxWidth;
                        return Column(
                          key: ValueKey(_formGeneration),
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Wrap(
                              spacing: HoomiSpacing.md,
                              runSpacing: HoomiSpacing.sm,
                              children: [
                                for (final field in filters)
                                  SizedBox(width: fieldWidth, child: field),
                              ],
                            ),
                            const SizedBox(height: HoomiSpacing.md),
                            Wrap(
                              alignment: WrapAlignment.end,
                              spacing: HoomiSpacing.sm,
                              runSpacing: HoomiSpacing.sm,
                              children: [
                                if (_hasFilters)
                                  TextButton(
                                    onPressed: loading ? null : _clearFilters,
                                    child: Text(
                                      l10n.wardrobeCareSearchClearAction,
                                    ),
                                  ),
                                FilledButton.icon(
                                  onPressed: loading ? null : _search,
                                  icon: const Icon(Icons.search),
                                  label: Text(
                                    l10n.wardrobeCareSearchSubmitAction,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
                ..._buildResults(context, l10n, resolved, loading),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildResults(
    BuildContext context,
    AppLocalizations l10n,
    List<WardrobeItem> resolved,
    bool loading,
  ) {
    if (loading) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.xl),
            child: LoadingView(message: l10n.wardrobeCareSearchTitle),
          ),
        ),
      ];
    }
    switch (_status) {
      case _CareSearchStatus.idle:
        return [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              child: Text(
                l10n.wardrobeCareSearchIdleHint,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ];
      case _CareSearchStatus.failure:
        return [
          SliverToBoxAdapter(
            child: ErrorView(
              message: l10n.wardrobeCareSearchLoadError,
              retryLabel: l10n.retry,
              onRetry: _search,
            ),
          ),
        ];
      case _CareSearchStatus.loading:
      case _CareSearchStatus.loaded:
        if (resolved.isEmpty) {
          return [
            SliverToBoxAdapter(
              child: EmptyStateView(
                icon: Icons.search_off_outlined,
                title: l10n.wardrobeSearchNoResultsTitle,
                subtitle: l10n.wardrobeSearchNoResultsBody,
              ),
            ),
          ];
        }
        return [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              0,
              HoomiSpacing.md,
              HoomiSpacing.xl,
            ),
            sliver: SliverList.separated(
              itemCount: resolved.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: HoomiSpacing.sm),
              itemBuilder: (context, index) {
                final item = resolved[index];
                return WardrobeItemCard(
                  data: WardrobeItemCardData(
                    id: item.id,
                    name: item.name,
                    wardrobeType: item.attributes.wardrobeType,
                    category: item.attributes.category,
                    primaryColor: item.attributes.primaryColor,
                  ),
                  onTap: () =>
                      context.push(Routes.wardrobeItemDetail_(id: item.id)),
                );
              },
            ),
          ),
        ];
    }
  }
}

class _CareFilterDropdown extends StatelessWidget {
  const _CareFilterDropdown({
    required this.label,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final List<String> options;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return DropdownButtonFormField<String?>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: label),
      items: [
        DropdownMenuItem(child: Text(l10n.wardrobeCareSearchAnyOption)),
        for (final option in options)
          DropdownMenuItem(
            value: option,
            child: Text(
              wardrobeCareValueLabel(l10n, option),
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: onChanged,
    );
  }
}
