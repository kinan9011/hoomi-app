import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ActivityTabView extends ConsumerStatefulWidget {
  const ActivityTabView({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ActivityTabView> createState() => _ActivityTabViewState();
}

class _ActivityTabViewState extends ConsumerState<ActivityTabView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — AutomaticKeepAliveClientMixin contract
    return const Center(child: CircularProgressIndicator());
  }
}
