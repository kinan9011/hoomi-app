import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/shared_view_repository.dart';
import '../models/shared_item.dart';

final sharedItemViewerControllerProvider = StateNotifierProvider.autoDispose
    .family<SharedItemViewerController, AsyncValue<List<SharedItem>>, String>((
      ref,
      token,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return SharedItemViewerController(ref, token, cancelToken);
    });

class SharedItemViewerController
    extends StateNotifier<AsyncValue<List<SharedItem>>> {
  SharedItemViewerController(this._ref, this._token, this._cancelToken)
    : super(const AsyncLoading()) {
    load();
  }

  final Ref _ref;
  final String _token;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = const AsyncLoading();
    try {
      final items = await _ref
          .read(sharedViewRepositoryProvider)
          .fetchSharedItems(_token, cancelToken: _cancelToken);
      if (mounted) state = AsyncData(items);
    } on DioException catch (e, st) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, st, '[SharedItemViewerController] load DioException');
      if (mounted) state = AsyncError(e, st);
    } catch (e, st) {
      printError(e, st, '[SharedItemViewerController] load failed');
      if (mounted) state = AsyncError(e, st);
    }
  }
}
