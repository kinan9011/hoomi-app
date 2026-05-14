import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ConditionHistoryTabView extends ConsumerStatefulWidget {
  const ConditionHistoryTabView({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ConditionHistoryTabView> createState() =>
      _ConditionHistoryTabViewState();
}

class _ConditionHistoryTabViewState
    extends ConsumerState<ConditionHistoryTabView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — AutomaticKeepAliveClientMixin contract
    return const Center(child: CircularProgressIndicator());
  }
}
