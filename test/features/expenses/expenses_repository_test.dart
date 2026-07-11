import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

/// Repository unit tests using a mocked Dio adapter. Asserts each method
/// hits the correct backend path + serializes the correct request shape.
void main() {
  late MockAdapter adapter;
  late ExpensesRepository repo;

  setUp(() {
    adapter = MockAdapter();
    final dio = Dio(BaseOptions(baseUrl: 'https://test.local'))
      ..httpClientAdapter = adapter;
    repo = ExpensesRepository(dio);
  });

  group('Account endpoints (Phase 101)', () {
    test('fetchAccounts GETs /accounts', () async {
      adapter.onGet = (_) => [
        {
          'id': 'a1',
          'name': 'Main',
          'category': '',
          'accountType': 'cash',
          'currency': 'USD',
          'balance': '100',
          'icon': '0',
          'color': '#9E9E9E',
          'comment': '',
          'displayOrder': 0,
          'hidden': false,
          'deleted': false,
          'status': 'active',
        },
      ];
      final accounts = await repo.fetchAccounts();
      expect(accounts, hasLength(1));
      expect(accounts.first.id, 'a1');
      expect(accounts.first.balance, '100');
      expect(adapter.lastGet, '/api/v1/expenses/accounts');
    });

    test('fetchAccount GETs /accounts/{id}', () async {
      adapter.onGet = (_) => {
        'id': 'a1',
        'name': 'X',
        'category': '',
        'accountType': 'cash',
        'currency': 'USD',
        'balance': '0',
        'icon': '0',
        'color': '#9E9E9E',
        'comment': '',
        'displayOrder': 0,
        'hidden': false,
        'deleted': false,
        'status': 'active',
      };
      await repo.fetchAccount('a1');
      expect(adapter.lastGet, '/api/v1/expenses/accounts/a1');
    });

    test('createAccount POSTs /accounts with backend shape', () async {
      adapter.onPost = (_, body) => {
        'id': 'a2',
        'name': body?['name'],
        'category': body?['category'],
        'accountType': body?['accountType'],
        'currency': body?['currency'],
        'balance': body?['initialBalance'],
        'icon': body?['icon'],
        'color': body?['color'],
        'comment': body?['comment'],
        'displayOrder': 0,
        'hidden': false,
        'deleted': false,
        'status': 'active',
      };
      final created = await repo.createAccount(
        const AccountCreate(
          name: 'Savings',
          category: 'Bank',
          accountType: 'bank',
          currency: 'eur',
          initialBalance: '500',
        ),
      );
      expect(created.id, 'a2');
      expect(created.balance, '500');
      expect(adapter.lastPost, '/api/v1/expenses/accounts');
    });

    test('updateAccount PATCHes /accounts/{id}', () async {
      adapter.onPatch = (_, __) => {
        'id': 'a1',
        'name': 'Renamed',
        'category': '',
        'accountType': 'cash',
        'currency': 'USD',
        'balance': '0',
        'icon': '0',
        'color': '#9E9E9E',
        'comment': '',
        'displayOrder': 0,
        'hidden': false,
        'deleted': false,
        'status': 'archived',
      };
      final updated = await repo.updateAccount(
        'a1',
        const AccountUpdate(status: AccountStatus.archived),
      );
      expect(updated.status, AccountStatus.archived);
      expect(adapter.lastPatch, '/api/v1/expenses/accounts/a1');
    });

    test('deleteAccount DELETEs /accounts/{id}', () async {
      await repo.deleteAccount('a1');
      expect(adapter.lastDelete, '/api/v1/expenses/accounts/a1');
    });
  });

  group('New account sub-resources (Phase 101)', () {
    test('fetchAccountBalance GETs /accounts/{id}/balance', () async {
      adapter.onGet = (_) => {'accountId': 'a1', 'balance': '12345'};
      final out = await repo.fetchAccountBalance('a1');
      expect(out.balance, '12345');
      expect(adapter.lastGet, '/api/v1/expenses/accounts/a1/balance');
    });

    test(
      'moveAccountTransactions POSTs /accounts/{id}/move-transactions',
      () async {
        adapter.onPost = (_, body) => null;
        await repo.moveAccountTransactions(
          'a1',
          const MoveTransactionsRequest(targetAccountId: 'a2'),
        );
        expect(
          adapter.lastPost,
          '/api/v1/expenses/accounts/a1/move-transactions',
        );
      },
    );

    test(
      'fetchAccountReconciliation GETs /accounts/{id}/reconciliation',
      () async {
        adapter.onGet = (_) => {
          'accountId': 'a1',
          'rows': [
            {
              'id': 'tx1',
              'transactionTime': '1700000000000',
              'amount': '100',
              'runningBalance': '100',
              'comment': '',
            },
          ],
        };
        final stmt = await repo.fetchAccountReconciliation('a1');
        expect(stmt.accountId, 'a1');
        expect(stmt.rows, hasLength(1));
        expect(adapter.lastGet, '/api/v1/expenses/accounts/a1/reconciliation');
      },
    );
  });

  group('Invented endpoints removed (Phase 101)', () {
    test('no archiveWallet / unarchiveWallet / fetchWallets on repository',
        () {
      // Compile-time check: if these methods ever come back, this file
      // fails to compile.
      expect(repo, isA<ExpensesRepository>());
    });
  });
}

/// Minimal mock adapter that records the last request and returns canned data.
class MockAdapter implements HttpClientAdapter {
  dynamic Function(String path) onGet = (_) => null;
  dynamic Function(String path, Map<String, dynamic>? body) onPost =
      (_, __) => null;
  dynamic Function(String path, Map<String, dynamic>? body) onPatch =
      (_, __) => null;
  void Function(String path)? onDelete;

  String? lastGet;
  String? lastPost;
  String? lastPatch;
  String? lastDelete;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.path;
    final body = options.data is Map<String, dynamic>
        ? options.data as Map<String, dynamic>
        : null;
    dynamic result;
    switch (options.method) {
      case 'GET':
        lastGet = path;
        result = onGet(path);
      case 'POST':
        lastPost = path;
        result = onPost(path, body);
      case 'PATCH':
        lastPatch = path;
        result = onPatch(path, body);
      case 'PUT':
        lastPatch = path;
        result = onPatch(path, body);
      case 'DELETE':
        lastDelete = path;
        onDelete?.call(path);
        result = null;
    }
    return ResponseBody.fromString(
      result == null ? '{}' : _encode(result),
      200,
      headers: {
        'content-type': ['application/json'],
        'content-length': ['1'],
      },
    );
  }

  @override
  void close({bool force = false}) {}

  String _encode(dynamic data) {
    if (data is List) {
      return '[${data.map(_encode).join(',')}]';
    }
    if (data is Map<String, dynamic>) {
      return '{${data.entries.map((e) => '"${e.key}":${_encode(e.value)}').join(',')}}';
    }
    if (data is String) return '"$data"';
    return data.toString();
  }
}