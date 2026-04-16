import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/src/features/authentication/presentation/auth_controller.dart';
import 'widgets/stat_card.dart';
import 'widgets/recent_items_list.dart';
import 'widgets/maintenance_alerts.dart';
import 'dashboard_controller.dart';
import '../../../theme/hoomi_spacing.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(dashboardStatsProvider);
    final theme = Theme.of(context);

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
          onRefresh: () => ref.refresh(dashboardStatsProvider.future),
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
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context, dynamic stats) {
    // stats is RepoGroupStatistics
    final totalItems = stats?.totalItems ?? 0;
    final totalValue = stats?.totalValue ?? 0;
    final totalLocations = stats?.totalLocations ?? 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: HoomiSpacing.md,
        crossAxisSpacing: HoomiSpacing.md,
        childAspectRatio: 1.5,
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
