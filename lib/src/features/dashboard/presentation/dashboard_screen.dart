import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/src/features/authentication/presentation/auth_controller.dart';
import 'widgets/stat_card.dart';
import 'widgets/recent_items_list.dart';
import 'widgets/maintenance_alerts.dart';
import 'dashboard_controller.dart';
import '../../../theme/hoomi_spacing.dart';
import '../../../utils/breakpoints.dart';
import '../../../common_widgets/loading_view.dart';
import '../../../common_widgets/error_view.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dashboardStatsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authControllerProvider.notifier).logout();
            },
          )
        ],
      ),
      body: statsAsync.when(
        data: (stats) => RefreshIndicator(
          onRefresh: () => Future.wait([
            ref.refresh(dashboardStatsProvider.future),
            ref.refresh(recentItemsProvider.future),
            ref.refresh(locationStatsProvider.future),
          ]),
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
            children: [
              _buildStatsGrid(context, stats),
              const SizedBox(height: HoomiSpacing.lg),
              const RecentItemsList(),
              const SizedBox(height: HoomiSpacing.lg),
              const MaintenanceAlerts(),
              const SizedBox(height: HoomiSpacing.xl),
            ],
          ),
        ),
        loading: () => const _DashboardLoadingSkeleton(),
        error: (err, stack) => ErrorView(
          message: 'Failed to load dashboard: $err',
          onRetry: () => ref.invalidate(dashboardStatsProvider),
        ),
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context, dynamic stats) {
    // stats is RepoGroupStatistics
    final totalItems = stats?.totalItems ?? 0;
    final totalValue = stats?.totalValue ?? 0;
    final totalLocations = stats?.totalLocations ?? 0;

    final breakpoint = context.breakpoint;
    int crossAxisCount;
    double aspectRatio;

    switch (breakpoint) {
      case LayoutBreakpoint.compact:
        crossAxisCount = 1;
        aspectRatio = 3.0; // More horizontal for single column
        break;
      case LayoutBreakpoint.medium:
        crossAxisCount = 2;
        aspectRatio = 1.5;
        break;
      case LayoutBreakpoint.expanded:
        crossAxisCount = 4;
        aspectRatio = 1.2;
        break;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: GridView.count(
        crossAxisCount: crossAxisCount,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: HoomiSpacing.md,
        crossAxisSpacing: HoomiSpacing.md,
        childAspectRatio: aspectRatio,
        children: [
          StatCard(
            label: 'Total Items',
            value: totalItems,
            icon: Icons.inventory_2_outlined,
          ),
          StatCard(
            label: 'Total Value',
            value: totalValue,
            icon: Icons.payments_outlined,
            isCurrency: true,
            color: Colors.green,
          ),
          StatCard(
            label: 'Locations',
            value: totalLocations,
            icon: Icons.location_on_outlined,
            color: Colors.orange,
          ),
          StatCard(
            label: 'Insured Items',
            value: stats?.totalInsured ?? 0,
            icon: Icons.verified_user_outlined,
            color: Colors.blue,
          ),
        ],
      ),
    );
  }
}

class _DashboardLoadingSkeleton extends StatelessWidget {
  const _DashboardLoadingSkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final crossAxisCount = breakpoint == LayoutBreakpoint.compact
                  ? 1
                  : breakpoint == LayoutBreakpoint.medium
                      ? 2
                      : 4;
              
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: HoomiSpacing.md,
                  crossAxisSpacing: HoomiSpacing.md,
                  childAspectRatio:
                      breakpoint == LayoutBreakpoint.compact ? 3.0 : 1.5,
                ),
                itemCount: 4,
                itemBuilder: (context, index) => const _StatCardSkeleton(),
              );
            },
          ),
        ),
        const SizedBox(height: HoomiSpacing.lg),
        LoadingView.listTile(),
        LoadingView.listTile(),
        LoadingView.listTile(),
      ],
    );
  }
}

class _StatCardSkeleton extends StatelessWidget {
  const _StatCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return LoadingView(
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}
