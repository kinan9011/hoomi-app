import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LendingTabView extends ConsumerStatefulWidget {
  const LendingTabView({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<LendingTabView> createState() => _LendingTabViewState();
}

class _LendingTabViewState extends ConsumerState<LendingTabView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — AutomaticKeepAliveClientMixin contract
    return const Center(child: CircularProgressIndicator());
  }
}
