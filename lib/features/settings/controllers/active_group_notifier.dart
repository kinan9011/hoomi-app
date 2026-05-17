import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/settings_models.dart';

final activeGroupIdProvider = StateProvider<String?>((ref) => null);

final activeGroupNotifierProvider =
    StateNotifierProvider<ActiveGroupNotifier, GroupInfo?>(
      (ref) => throw UnimplementedError(),
    );

class ActiveGroupNotifier extends StateNotifier<GroupInfo?> {
  ActiveGroupNotifier() : super(null);

  Future<void> init() => throw UnimplementedError();

  Future<void> setGroup(GroupInfo group) => throw UnimplementedError();
}
