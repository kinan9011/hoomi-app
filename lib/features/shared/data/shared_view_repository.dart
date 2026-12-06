import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/custom_headers.dart';
import '../../../core/api/items_api_paths.dart';
import '../../../core/api/server_config_provider.dart';
import '../models/shared_item.dart';

/// HTTP 410 — the share's expiry passed.
class SharedLinkExpiredException extends AppException {
  const SharedLinkExpiredException({
    super.message = 'This share link has expired.',
  });
}

/// Repository for public shared-item views.
/// Uses a standalone unauthenticated [Dio] instance — no auth interceptors
/// are attached, so no Authorization header is sent (per D-08).
class SharedViewRepository {
  /// [dio] exists only so tests can plug in a fake adapter.
  SharedViewRepository({
    required String baseUrl,
    Map<String, String> customHeaders = const {},
    Dio? dio,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl,
               connectTimeout: const Duration(seconds: 15),
               receiveTimeout: const Duration(seconds: 30),
               headers: {...customHeaders, 'Accept': 'application/json'},
             ),
           );

  final Dio _dio;

  /// Server page size (default 50, max 100).
  static const pageSize = 50;

  /// One page of the share, filtered server-side by [q] (name and
  /// description). Thumbnail URLs come back absolute.
  Future<SharedPage> fetchSharedPage(
    String token, {
    int page = 1,
    String q = '',
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ItemsApiPaths.shared(Uri.encodeComponent(token)),
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
          if (q.isNotEmpty) 'q': q,
        },
        cancelToken: cancelToken,
      );
      final result = SharedPage.fromJson(response.data ?? const {});
      final base = Uri.parse(_dio.options.baseUrl);
      return result.copyWith(
        items: [
          for (final item in result.items)
            switch (item.thumbnailUrl) {
              final url? when url.isNotEmpty => item.copyWith(
                thumbnailUrl: base.resolve(url).toString(),
              ),
              _ => item.copyWith(thumbnailUrl: null),
            },
        ],
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      throw switch (error.response?.statusCode) {
        410 => const SharedLinkExpiredException(),
        // 400 = malformed token (not a UUID), 404 = unknown/revoked.
        400 || 404 => const NotFoundException(
          message: 'This share link was not found.',
        ),
        null => const NetworkException(
          message: 'Unable to connect. Please try again.',
        ),
        _ => const ServerException(
          message: 'Something went wrong. Please try again.',
        ),
      };
    }
  }
}

final sharedViewRepositoryProvider = Provider<SharedViewRepository>((ref) {
  final baseUrl = ref.watch(currentBaseUrlProvider);
  return SharedViewRepository(
    baseUrl: baseUrl,
    customHeaders: ref.watch(customHeadersProvider),
  );
});

/// What the viewer shows: the pages loaded so far for [query].
@immutable
class SharedItemsState {
  const SharedItemsState({
    required this.items,
    required this.total,
    this.page = 1,
    this.query = '',
    this.share,
    this.loadingMore = false,
    this.loadMoreFailed = false,
  });

  final List<SharedItem> items;
  final int total;
  final int page;
  final String query;
  final SharedInfo? share;
  final bool loadingMore;
  final bool loadMoreFailed;

  bool get hasMore => items.length < total;
}

/// Server-paged, server-searched share contents (SH4).
class SharedItemsNotifier
    extends AutoDisposeFamilyAsyncNotifier<SharedItemsState, String> {
  CancelToken? _cancel;

  CancelToken _newCancel() {
    _cancel?.cancel();
    return _cancel = CancelToken();
  }

  @override
  Future<SharedItemsState> build(String token) {
    ref.onDispose(() => _cancel?.cancel());
    return _firstPage('', _newCancel());
  }

  Future<SharedItemsState> _firstPage(String q, CancelToken cancel) async {
    final page = await ref
        .read(sharedViewRepositoryProvider)
        .fetchSharedPage(arg, q: q, cancelToken: cancel);
    return SharedItemsState(
      items: page.items,
      total: page.total,
      query: q,
      share: page.share,
    );
  }

  /// Reloads from page 1 filtered by [query]; an older search still in
  /// flight is cancelled and never overwrites a newer one.
  Future<void> search(String query) async {
    final q = query.trim();
    if (state.valueOrNull?.query == q && !state.hasError) return;
    state = const AsyncLoading<SharedItemsState>().copyWithPrevious(state);
    await _load(q);
  }

  /// Pull-to-refresh: page 1 again, same search.
  Future<void> reload() => _load(state.valueOrNull?.query ?? '');

  Future<void> _load(String q) async {
    final cancel = _newCancel();
    final next = await AsyncValue.guard(() => _firstPage(q, cancel));
    if (!cancel.isCancelled) state = next;
  }

  /// Appends the next page. A failure keeps the loaded items and flags
  /// [SharedItemsState.loadMoreFailed] so the list offers a retry instead
  /// of looping.
  Future<void> loadMore() async {
    final current = state.valueOrNull;
    if (current == null || !current.hasMore || current.loadingMore) return;
    final cancel = _cancel;
    state = AsyncData(_with(current, loadingMore: true));
    try {
      final next = await ref
          .read(sharedViewRepositoryProvider)
          .fetchSharedPage(
            arg,
            page: current.page + 1,
            q: current.query,
            cancelToken: cancel,
          );
      if (cancel != _cancel) return; // a search replaced the list
      state = AsyncData(
        SharedItemsState(
          items: [...current.items, ...next.items],
          total: next.total,
          page: current.page + 1,
          query: current.query,
          share: current.share ?? next.share,
        ),
      );
    } catch (_) {
      if (cancel != _cancel) return;
      state = AsyncData(_with(current, loadMoreFailed: true));
    }
  }

  SharedItemsState _with(
    SharedItemsState s, {
    bool loadingMore = false,
    bool loadMoreFailed = false,
  }) => SharedItemsState(
    items: s.items,
    total: s.total,
    page: s.page,
    query: s.query,
    share: s.share,
    loadingMore: loadingMore,
    loadMoreFailed: loadMoreFailed,
  );
}

final sharedItemsProvider = AsyncNotifierProvider.autoDispose
    .family<SharedItemsNotifier, SharedItemsState, String>(
      SharedItemsNotifier.new,
    );
