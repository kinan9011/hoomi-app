// Unknown-location queue sheet (task 6): lists `GET /locations/unknown`'s
// card-ready rows and lets an owner place each item.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_unknown_locations_controller.dart';
import '../../../data/wardrobe_items_repository.dart';
import '../../../models/wardrobe_core_models.dart';
import 'wardrobe_move_location_sheet.dart';

class WardrobeUnknownLocationsSheet extends ConsumerStatefulWidget {
  const WardrobeUnknownLocationsSheet({super.key, required this.canManage});

  final bool canManage;

  @override
  ConsumerState<WardrobeUnknownLocationsSheet> createState() =>
      _WardrobeUnknownLocationsSheetState();
}

class _WardrobeUnknownLocationsSheetState
    extends ConsumerState<WardrobeUnknownLocationsSheet> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  void _load() {
    ref.read(wardrobeUnknownLocationsControllerProvider.notifier).load();
  }

  Future<void> _place(WardrobeUnknownLocationItem item) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => WardrobeMoveLocationSheet(
        current: null,
        onSubmit: (request) async {
          try {
            await ref
                .read(wardrobeItemsRepositoryProvider)
                .moveItem(item.itemId, request);
            if (mounted) {
              ScaffoldMessenger.of(context)
                ..clearSnackBars()
                ..showSnackBar(
                  SnackBar(content: Text(l10n.wardrobeDetailMoveSuccess)),
                );
              ref.invalidate(wardrobeUnknownLocationCountProvider);
              _load();
            }
            return true;
          } catch (_) {
            if (mounted) {
              ScaffoldMessenger.of(context)
                ..clearSnackBars()
                ..showSnackBar(
                  SnackBar(content: Text(l10n.wardrobeDetailMoveError)),
                );
            }
            return false;
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeUnknownLocationsControllerProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SafeArea(
      top: false,
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.7,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.lg,
            0,
            HoomiSpacing.lg,
            HoomiSpacing.lg,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                state.status == WardrobeUnknownQueueStatus.loaded &&
                        state.unplacedItems.isNotEmpty
                    ? l10n.wardrobeHomeUnknownCount(state.unplacedItems.length)
                    : l10n.wardrobeUnknownLocationBannerBody,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Expanded(
                child: switch (state.status) {
                  WardrobeUnknownQueueStatus.initial ||
                  WardrobeUnknownQueueStatus.loading => LoadingView(
                    message: l10n.wardrobeHomeUnknownChecking,
                  ),
                  WardrobeUnknownQueueStatus.failure => ErrorView(
                    message: l10n.wardrobeItemsLoadError,
                    retryLabel: l10n.retry,
                    onRetry: _load,
                  ),
                  WardrobeUnknownQueueStatus.loaded
                      when state.unplacedItems.isEmpty =>
                    EmptyStateView(
                      icon: Icons.check_circle_outline,
                      title: l10n.wardrobeHomeUnknownAllPlacedTitle,
                      subtitle: l10n.wardrobeHomeUnknownAllPlacedBody,
                    ),
                  WardrobeUnknownQueueStatus.loaded => ListView.separated(
                    itemCount: state.unplacedItems.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: HoomiSpacing.sm),
                    itemBuilder: (context, index) {
                      final item = state.unplacedItems[index];
                      return ListTile(
                        leading: Icon(
                          Icons.checkroom_outlined,
                          color: colors.accentDeep,
                        ),
                        title: Text(
                          item.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: widget.canManage
                            ? HButton.tonal(
                                small: true,
                                label: l10n.wardrobeDetailLocationPlaceAction,
                                onPressed: () => _place(item),
                              )
                            : null,
                      );
                    },
                  ),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
