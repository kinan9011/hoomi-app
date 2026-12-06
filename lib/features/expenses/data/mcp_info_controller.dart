// Phase 111 — MCP info controller. Probes the JSON-RPC endpoint with
// `tools/list` so the info screen can display capability metadata.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/expenses_api_paths.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

enum McpInfoStatus { loading, loaded, error }

class McpInfo {
  const McpInfo({
    required this.endpoint,
    required this.tools,
    required this.protocolVersion,
  });

  final String endpoint;
  final List<String> tools;
  final String protocolVersion;

  static const empty = McpInfo(
    endpoint: '',
    tools: <String>[],
    protocolVersion: '2.0',
  );
}

class McpInfoState {
  const McpInfoState({
    required this.status,
    required this.info,
    required this.error,
  });

  const McpInfoState.initial()
    : status = McpInfoStatus.loading,
      info = McpInfo.empty,
      error = null;

  final McpInfoStatus status;
  final McpInfo info;
  final Object? error;

  McpInfoState copyWith({
    McpInfoStatus? status,
    McpInfo? info,
    Object? error,
    bool clearError = false,
  }) {
    return McpInfoState(
      status: status ?? this.status,
      info: info ?? this.info,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class McpInfoController extends StateNotifier<McpInfoState> {
  McpInfoController({
    required ExpensesRepository repository,
    required String endpoint,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _endpoint = endpoint,
       _cancelToken = cancelToken,
       super(const McpInfoState.initial());

  final ExpensesRepository _repository;
  final String _endpoint;
  final CancelToken _cancelToken;

  Future<void> probe() async {
    state = state.copyWith(status: McpInfoStatus.loading, clearError: true);
    try {
      final response = await _repository.callMcp(
        const JsonRpcRequest(id: 'tools-list-probe', method: 'tools/list'),
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      final rpcError = response.error;
      if (rpcError != null) {
        // A JSON-RPC error (e.g. auth) is a failed probe, not "no tools".
        throw StateError('MCP ${rpcError.code}: ${rpcError.message}');
      }
      final tools = _extractTools(response.result);
      final info = McpInfo(
        endpoint: _endpoint,
        tools: tools,
        protocolVersion: response.jsonrpc,
      );
      state = state.copyWith(
        status: McpInfoStatus.loaded,
        info: info,
        clearError: true,
      );
    } catch (error, st) {
      if (!mounted) return;
      printError(error, st, '[McpInfoController] probe failed');
      state = state.copyWith(
        status: McpInfoStatus.error,
        info: McpInfo(
          endpoint: _endpoint,
          tools: const <String>[],
          protocolVersion: '2.0',
        ),
        error: error,
      );
    }
  }

  List<String> _extractTools(Map<String, dynamic>? result) {
    if (result == null) return const <String>[];
    final tools = result['tools'];
    if (tools is List) {
      return tools
          .whereType<Map<String, dynamic>>()
          .map((t) => t['name']?.toString() ?? '')
          .where((n) => n.isNotEmpty)
          .toList(growable: false);
    }
    return const <String>[];
  }
}

final mcpInfoControllerProvider =
    StateNotifierProvider.autoDispose<McpInfoController, McpInfoState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      // Absolute URL: external MCP clients need host + path, not just path.
      final base = ref
          .read(currentBaseUrlProvider)
          .replaceFirst(RegExp(r'/+$'), '');
      final controller = McpInfoController(
        repository: ref.read(expensesRepositoryProvider),
        endpoint: '$base${ExpensesApiPaths.mcp}',
        cancelToken: cancelToken,
      );
      controller.probe();
      return controller;
    });
