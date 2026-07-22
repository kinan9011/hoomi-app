import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_locations_controller.dart';
import '../../../core/routing/app_router.dart';

class PrintingLocationsScreen extends ConsumerStatefulWidget {
  const PrintingLocationsScreen({super.key});

  @override
  ConsumerState<PrintingLocationsScreen> createState() =>
      _PrintingLocationsScreenState();
}

class _PrintingLocationsScreenState
    extends ConsumerState<PrintingLocationsScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingLocationsControllerProvider);
    final controller = ref.read(printingLocationsControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: Text(
          l10n.printingLocationsTitle,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: colors.ink,
          ),
        ),
        backgroundColor: colors.bgRaised,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colors.ink),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          child: _buildBody(state, controller, l10n, colors, density),
        ),
      ),
    );
  }

  Widget _buildBody(
    PrintingLocationsState state,
    PrintingLocationsController controller,
    AppLocalizations l10n,
    HoomiColors colors,
    HoomiDensity density,
  ) {
    if (state.status == PrintingLocationsStatus.loading &&
        state.locations.isEmpty) {
      return LoadingView(
        message: l10n.locationsLoading,
        semanticsLabel: l10n.locationsLoading,
      );
    }

    if (state.status == PrintingLocationsStatus.failure &&
        state.locations.isEmpty) {
      return ErrorView(
        message: l10n.locationsLoadError,
        retryLabel: l10n.locationsReloadAction,
        onRetry: controller.refresh,
      );
    }

    if (state.locations.isEmpty) {
      return EmptyStateView(
        icon: Icons.place_outlined,
        title: l10n.printingLocationPickerEmpty,
        subtitle: l10n.printingLocationPickerEmpty,
        action: FilledButton(
          onPressed: controller.refresh,
          child: Text(l10n.locationsReloadAction),
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.all(HoomiSpacing.md),
      itemCount: state.locations.length,
      separatorBuilder: (_, __) => SizedBox(height: density.gap),
      itemBuilder: (context, index) {
        final loc = state.locations[index];
        return Card(
          elevation: 0,
          margin: EdgeInsets.zero,
          color: colors.bgRaised,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
            side: BorderSide(color: colors.hairlineSoft, width: 1),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.xs,
            ),
            leading: Container(
              padding: EdgeInsets.all(HoomiSpacing.sm),
              decoration: BoxDecoration(
                color: colors.accent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              ),
              child: Icon(Icons.location_on, color: colors.accent),
            ),
            title: Text(
              loc.name,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
            ),
            subtitle: loc.description?.isNotEmpty == true
                ? Text(
                    loc.description!,
                    style: TextStyle(color: colors.inkMuted),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  )
                : null,
            trailing: Icon(Icons.chevron_right, color: colors.inkMuted),
            onTap: () {
              // Navigate to location details if applicable, e.g.
              // context.push(Routes.locationDetail_(id: loc.id));
              context.push(Routes.locationDetail_(id: loc.id));
            },
          ),
        );
      },
    );
  }
}
