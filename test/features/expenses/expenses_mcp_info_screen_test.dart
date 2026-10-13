// Phase 111 — UI-15 MCP info screen smoke test.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/mcp_info_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_mcp_info_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(Widget child, List<Override> overrides) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: ThemeData(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: child,
    ),
  );
}

void main() {
  testWidgets('renders endpoint + capabilities + protocol', (tester) async {
    final repo = _StubRepo();
    final info = McpInfo(
      endpoint: '/api/v1/expenses/mcp',
      tools: const <String>['list_transactions', 'add_transaction'],
      protocolVersion: '2.0',
    );
    await tester.pumpWidget(
      _wrap(const ExpensesMcpInfoScreen(), [
        mcpInfoControllerProvider.overrideWith(
          (ref) => _StubController(
            McpInfoState(status: McpInfoStatus.loaded, info: info, error: null),
            repo,
          ),
        ),
      ]),
    );
    await tester.pumpAndSettle();
    expect(find.text('/api/v1/expenses/mcp'), findsOneWidget);
    expect(find.text('list_transactions'), findsOneWidget);
    expect(find.text('add_transaction'), findsOneWidget);
  });

  testWidgets('renders error state on probe failure', (tester) async {
    final repo = _StubRepo();
    await tester.pumpWidget(
      _wrap(const ExpensesMcpInfoScreen(), [
        mcpInfoControllerProvider.overrideWith(
          (ref) => _StubController(
            const McpInfoState(
              status: McpInfoStatus.error,
              info: McpInfo.empty,
              error: 'boom',
            ),
            repo,
          ),
        ),
      ]),
    );
    await tester.pumpAndSettle();
    // Raw exception text is never shown; the user gets a localized message.
    expect(find.text('boom'), findsNothing);
    expect(
      find.text(
        "Couldn't reach the MCP endpoint. Check your connection and try again.",
      ),
      findsOneWidget,
    );
    expect(find.text('Retry'), findsOneWidget);
  });
}

class _StubController extends McpInfoController {
  _StubController(McpInfoState initial, ExpensesRepository repo)
    : super(
        repository: repo,
        endpoint: '/api/v1/expenses/mcp',
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }
}

class _StubRepo extends ExpensesRepository {
  _StubRepo() : super(Dio());
  @override
  Future<JsonRpcResponse> callMcp(
    JsonRpcRequest request, {
    CancelToken? cancelToken,
  }) async => const JsonRpcResponse(id: 'x', result: <String, dynamic>{});
}
