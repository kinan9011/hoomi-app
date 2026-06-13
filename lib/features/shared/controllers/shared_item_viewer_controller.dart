import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/shared_view_repository.dart';
import '../models/shared_item.dart';

final sharedItemViewerControllerProvider = StateNotifierProvider.autoDispose.family<
    SharedItemViewerController,
    AsyncValue<List<SharedItem>>,
    String>((ref, token) => SharedItemViewerController(ref, token));

class SharedItemViewerController
    extends StateNotifier<AsyncValue<List<SharedItem>>> {
  SharedItemViewerController(this._ref, this._token)
      : super(const AsyncLoading()) {
    load();
  }

  final Ref _ref;
  final String _token;

  Future<void> load() async {
    state = const AsyncLoading();
    try {
      final items = await _ref
          .read(sharedViewRepositoryProvider)
          .fetchSharedItems(_token);
      if (mounted) state = AsyncData(items);
    } on DioException catch (e, st) {
      printError(e, st, '[SharedItemViewerController] load DioException');
      if (mounted) state = AsyncError(e, st);
    } catch (e, st) {
      printError(e, st, '[SharedItemViewerController] load failed');
      if (mounted) state = AsyncError(e, st);
    }
  }
}
