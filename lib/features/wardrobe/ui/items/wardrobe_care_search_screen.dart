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
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../data/wardrobe_lifecycle_repository.dart';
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // The items controller already auto-loads on creation; reuse its
    // snapshot to hydrate result ids into card-ready rows rather than
    // fetching per-hit detail (search.md's "no N+1" rule applies here too).
    final items = ref.watch(wardrobeItemsControllerProvider).items;
    final byId = {for (final item in items) item.id: item};
    final resolved = [
      for (final id in _resultIds)
        if (byId[id] != null) byId[id]!,
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeCareSearchTitle)),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _CareFilterDropdown(
                    label: l10n.wardrobeCareWashTempLabel,
                    options: kWardrobeWashTemps,
                    value: _washTemp,
                    onChanged: (v) => setState(() => _washTemp = v),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  _CareFilterDropdown(
                    label: l10n.wardrobeCareWashProcessLabel,
                    options: kWardrobeWashProcesses,
                    value: _washProcess,
                    onChanged: (v) => setState(() => _washProcess = v),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  _CareFilterDropdown(
                    label: l10n.wardrobeCareBleachLabel,
                    options: kWardrobeBleach,
                    value: _bleach,
                    onChanged: (v) => setState(() => _bleach = v),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  _CareFilterDropdown(
                    label: l10n.wardrobeCareDryLabel,
                    options: kWardrobeDry,
                    value: _dry,
                    onChanged: (v) => setState(() => _dry = v),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  _CareFilterDropdown(
                    label: l10n.wardrobeCareIronLabel,
                    options: kWardrobeIron,
                    value: _iron,
                    onChanged: (v) => setState(() => _iron = v),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  _CareFilterDropdown(
                    label: l10n.wardrobeCareProfessionalCareLabel,
                    options: kWardrobeProfessionalCare,
                    value: _professionalCare,
                    onChanged: (v) => setState(() => _professionalCare = v),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  FilledButton(
                    onPressed: _status == _CareSearchStatus.loading
                        ? null
                        : _search,
                    child: _status == _CareSearchStatus.loading
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(l10n.wardrobeCareSearchSubmitAction),
                  ),
                ],
              ),
            ),
            Expanded(
              child: switch (_status) {
                _CareSearchStatus.idle => const SizedBox.shrink(),
                _CareSearchStatus.failure => ErrorView(
                  message: l10n.wardrobeCareSearchLoadError,
                  retryLabel: l10n.retry,
                  onRetry: _search,
                ),
                _
                    when resolved.isEmpty &&
                        _status == _CareSearchStatus.loaded =>
                  EmptyStateView(
                    icon: Icons.search_off_outlined,
                    title: l10n.wardrobeSearchNoResultsTitle,
                    subtitle: l10n.wardrobeSearchNoResultsBody,
                  ),
                _ => ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                  ),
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
              },
            ),
          ],
        ),
      ),
    );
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
      decoration: InputDecoration(labelText: label),
      items: [
        DropdownMenuItem(child: Text(l10n.wardrobeCareSearchAnyOption)),
        for (final option in options)
          DropdownMenuItem(
            value: option,
            child: Text(formatWardrobeEnumValue(option)),
          ),
      ],
      onChanged: onChanged,
    );
  }
}
