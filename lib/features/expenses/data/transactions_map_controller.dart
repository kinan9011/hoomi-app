// Phase 111 — Transactions map controller (geo points + optional tile fetch).

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

enum TransactionsMapStatus { loading, loaded, error }

class TransactionsMapState {
  const TransactionsMapState({
    required this.status,
    required this.points,
    required this.error,
  });

  const TransactionsMapState.initial()
    : status = TransactionsMapStatus.loading,
      points = const <TransactionMapPoint>[],
      error = null;

  final TransactionsMapStatus status;
  final List<TransactionMapPoint> points;
  final Object? error;

  TransactionsMapState copyWith({
    TransactionsMapStatus? status,
    List<TransactionMapPoint>? points,
    Object? error,
    bool clearError = false,
  }) {
    return TransactionsMapState(
      status: status ?? this.status,
      points: points ?? this.points,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class TransactionsMapController extends StateNotifier<TransactionsMapState> {
  TransactionsMapController({
    required ExpensesRepository repository,
    required Map<String, dynamic> query,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _query = query,
       _cancelToken = cancelToken,
       super(const TransactionsMapState.initial());

  final ExpensesRepository _repository;
  final Map<String, dynamic> _query;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: TransactionsMapStatus.loading,
      clearError: true,
    );
    try {
      final pts = await _repository.fetchTransactionsMap(
        query: _query,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: TransactionsMapStatus.loaded,
        points: pts,
        clearError: true,
      );
    } catch (error, st) {
      if (!mounted) return;
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      printError(error, st, '[TransactionsMapController] load failed');
      state = state.copyWith(status: TransactionsMapStatus.error, error: error);
    }
  }

  /// Fetches a tile (raw bytes). UI consumers wrap this in caching as needed.
  Future<List<int>> fetchTile(String provider, int z, int x, int y) {
    return _repository.fetchMapTile(
      provider,
      z,
      x,
      y,
      cancelToken: _cancelToken,
    );
  }
}

// autoDispose: revisiting the map must show transactions added meanwhile.
final transactionsMapControllerProvider = StateNotifierProvider.autoDispose
    .family<TransactionsMapController, TransactionsMapState, String>((
      ref,
      queryKey,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final query = _decodeQueryKey(queryKey);
      final controller = TransactionsMapController(
        repository: ref.read(expensesRepositoryProvider),
        query: query,
        cancelToken: cancelToken,
      );
      controller.load();
      return controller;
    });

/// Stable string key for the family — Map hashCode uses identity, which would
/// create a fresh controller on every rebuild. Encode once, decode per call.
String encodeTransactionsMapQuery(Map<String, dynamic> query) {
  if (query.isEmpty) return '';
  final sorted = query.entries.toList()..sort((a, b) => a.key.compareTo(b.key));
  return sorted.map((e) => '${e.key}=${e.value}').join('&');
}

Map<String, dynamic> _decodeQueryKey(String key) {
  if (key.isEmpty) return <String, dynamic>{};
  final result = <String, dynamic>{};
  for (final part in key.split('&')) {
    final i = part.indexOf('=');
    if (i <= 0) continue;
    result[part.substring(0, i)] = part.substring(i + 1);
  }
  return result;
}
