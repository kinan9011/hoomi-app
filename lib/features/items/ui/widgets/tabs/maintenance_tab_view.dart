import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MaintenanceTabView extends ConsumerStatefulWidget {
  const MaintenanceTabView({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<MaintenanceTabView> createState() => _MaintenanceTabViewState();
}

class _MaintenanceTabViewState extends ConsumerState<MaintenanceTabView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — AutomaticKeepAliveClientMixin contract
    return const Center(child: CircularProgressIndicator());
  }
}
