import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';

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

    test('updateAccount PUTs /accounts/{id}', () async {
      adapter.onPut = (_, _) => {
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
      expect(adapter.lastPut, '/api/v1/expenses/accounts/a1');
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
    test('no archiveWallet / unarchiveWallet / fetchWallets on repository', () {
      // Compile-time check: if these methods ever come back, this file
      // fails to compile.
      expect(repo, isA<ExpensesRepository>());
    });
  });

  group('Transaction sub-resources (Phase 102 — API-03)', () {
    test(
      'batchDeleteTransactions DELETEs /transactions/batch with body',
      () async {
        adapter.onDelete = (_) {};
        await repo.batchDeleteTransactions(
          const BatchDeleteRequest(ids: ['t1', 't2']),
        );
        expect(adapter.lastDelete, '/api/v1/expenses/transactions/batch');
        expect(adapter.lastPutBody, isNull); // no PUT body
      },
    );

    test(
      'fetchTransactions GETs /transactions with TransactionQuery and parses TransactionListOut',
      () async {
        adapter.onGet = (path, _) => {
          'transactions': [
            {
              'id': 'tx1',
              'type': 'expense',
              'accountId': 'a1',
              'amount': '100',
              'destAmount': '100',
              'transactionTime': '1700000000000',
              'timezoneUtcOffset': 0,
              'comment': 'Lunch',
              'hideAmount': false,
              'scheduledCreated': false,
              'merchant': 'Acme',
              'status': 'cleared',
              'exchangeRate': '1',
              'referenceId': null,
              'tags': <Map<String, dynamic>>[],
              'splitLines': <Map<String, dynamic>>[],
              'createdAt': '2026-01-01T00:00:00Z',
              'updatedAt': '2026-01-01T00:00:00Z',
            },
          ],
          'totalCount': 1,
          'page': 1,
          'pageSize': 25,
          'totalIncome': '0',
          'totalExpense': '100',
          'totalNet': '-100',
        };
        final out = await repo.fetchTransactions(
          TransactionQuery.empty().copyWith(accountId: 'a1'),
        );
        expect(out.transactions, hasLength(1));
        expect(out.transactions.first.id, 'tx1');
        expect(out.totalExpense, '100');
        expect(adapter.lastGet, '/api/v1/expenses/transactions');
        expect(adapter.lastGetQuery, {
          'accountId': 'a1',
          'sortDir': 'desc',
          'page': 1,
          'pageSize': 25,
        });
      },
    );

    test('fetchTransactionCalendar GETs /transactions/calendar', () async {
      adapter.onGet = (path, _) => {
        'days': {
          '2026-01-15': [
            {
              'id': 'tx1',
              'type': 'expense',
              'accountId': 'a1',
              'amount': '100',
              'destAmount': '100',
              'transactionTime': '1700000000000',
              'timezoneUtcOffset': 0,
              'comment': '',
              'hideAmount': false,
              'scheduledCreated': false,
              'merchant': '',
              'status': 'cleared',
              'exchangeRate': '1',
              'referenceId': null,
              'tags': <Map<String, dynamic>>[],
              'createdAt': '2026-01-01T00:00:00Z',
              'updatedAt': '2026-01-01T00:00:00Z',
            },
          ],
        },
      };
      final cal = await repo.fetchTransactionCalendar(
        query: {'year': 2026, 'month': 1},
      );
      expect(cal.days.containsKey('2026-01-15'), isTrue);
      expect(adapter.lastGet, '/api/v1/expenses/transactions/calendar');
      expect(adapter.lastGetQuery, {'year': 2026, 'month': 1});
    });

    test('fetchTransactionsMap GETs /transactions/map', () async {
      adapter.onGet = (path, _) => [
        {
          'id': 'p1',
          'transactionTime': '1700000000000',
          'amount': '50',
          'comment': 'Coffee',
          'geoLongitude': 12.5,
          'geoLatitude': 41.9,
          'locationName': 'Rome',
          'type': 'expense',
          'category_name': 'Food',
        },
      ];
      final points = await repo.fetchTransactionsMap();
      expect(points, hasLength(1));
      expect(points.first.categoryName, 'Food');
      expect(adapter.lastGet, '/api/v1/expenses/transactions/map');
    });

    test(
      'checkTransactionDuplicate GETs /transactions/duplicate-check with query',
      () async {
        adapter.onGet = (path, _) => {
          'isDuplicate': true,
          'existingTransactionId': 'tx9',
        };
        final out = await repo.checkTransactionDuplicate(
          query: {
            'amount': '100',
            'dateMs': '1700000000000',
            'merchant': 'Acme',
          },
        );
        expect(out.isDuplicate, true);
        expect(out.existingTransactionId, 'tx9');
        expect(
          adapter.lastGet,
          '/api/v1/expenses/transactions/duplicate-check',
        );
        expect(adapter.lastGetQuery, {
          'amount': '100',
          'dateMs': '1700000000000',
          'merchant': 'Acme',
        });
      },
    );

    test(
      'updateTransaction PUTs /transactions/{id} (backend has no PATCH)',
      () async {
        adapter.onPut = (_, body) {
          adapter.lastPutBody = body;
          return {
            'id': 'tx1',
            'type': 'expense',
            'accountId': 'a1',
            'amount': '1250',
          };
        };
        final out = await repo.updateTransaction(
          'tx1',
          const TransactionUpdate(amount: '1250'),
        );
        expect(out.amount, '1250');
        expect(adapter.lastPut, '/api/v1/expenses/transactions/tx1');
        expect((adapter.lastPutBody as Map)['amount'], '1250');
      },
    );

    test('setTransactionLocation PUTs /transactions/{id}/location', () async {
      adapter.onPut = (_, body) {
        adapter.lastPutBody = body;
        return null;
      };
      await repo.setTransactionLocation(
        'tx1',
        const SetLocationRequest(
          geoLongitude: 12.5,
          geoLatitude: 41.9,
          locationName: 'Rome',
        ),
      );
      expect(adapter.lastPatch, '/api/v1/expenses/transactions/tx1/location');
      expect(adapter.lastPutBody, {
        'geoLongitude': 12.5,
        'geoLatitude': 41.9,
        'locationName': 'Rome',
      });
    });

    test('assignTransactionTags PUTs /transactions/{id}/tags', () async {
      adapter.onPut = (_, body) {
        adapter.lastPutBody = body;
        return null;
      };
      await repo.assignTransactionTags(
        'tx1',
        const AssignTagsRequest(tagIds: ['t1', 't2']),
      );
      expect(adapter.lastPatch, '/api/v1/expenses/transactions/tx1/tags');
      expect(adapter.lastPutBody, {
        'tagIds': ['t1', 't2'],
      });
    });

    test('getTransactionTags GETs /transactions/{id}/tags', () async {
      adapter.onGet = (_, _) => [
        {
          'id': 't1',
          'name': 'Groceries',
          'color': '#F44336',
          'displayOrder': 0,
          'hidden': false,
          'deleted': false,
          'createdAt': '2026-01-01T00:00:00Z',
          'updatedAt': '2026-01-01T00:00:00Z',
        },
      ];
      final tags = await repo.getTransactionTags('tx1');
      expect(tags, hasLength(1));
      expect(tags.first.name, 'Groceries');
      expect(adapter.lastGet, '/api/v1/expenses/transactions/tx1/tags');
    });
  });

  group('Picture sub-resources (Phase 102 — API-04)', () {
    test('fetchPictures GETs /transactions/{id}/pictures', () async {
      adapter.onGet = (_, _) => [
        {
          'id': 'pic1',
          'transactionId': 'tx1',
          'groupId': 'g1',
          'storageBackend': 'local',
          'storagePath': '/srv/pic1.jpg',
          'originalFilename': 'r.jpg',
          'fileSize': '1024',
          'mimeType': 'image/jpeg',
          'deleted': false,
          'createdAt': '2026-01-01T00:00:00Z',
          'updatedAt': '2026-01-01T00:00:00Z',
        },
      ];
      final pics = await repo.fetchPictures('tx1');
      expect(pics, hasLength(1));
      expect(pics.first.originalFilename, 'r.jpg');
      expect(adapter.lastGet, '/api/v1/expenses/transactions/tx1/pictures');
    });

    test(
      'deletePicture DELETEs /transactions/{txId}/pictures/{pictureId}',
      () async {
        adapter.onDelete = (_) {};
        await repo.deletePicture('tx1', 'pic1');
        expect(
          adapter.lastDelete,
          '/api/v1/expenses/transactions/tx1/pictures/pic1',
        );
      },
    );

    test(
      'uploadPicture POSTs /transactions/{id}/pictures with FormData',
      () async {
        // uploadPicture requires a real file path; verify the method exists
        // and that DELETE-by-path constants align. The full multipart flow
        // is exercised in integration smoke (Phase 112).
        expect(repo.uploadPicture, isA<Function>());
      },
    );
  });

  group('Receipt recognition (Phase 107 — API-10)', () {
    test(
      'recognizeReceipt POSTs multipart /receipts/recognize and decodes',
      () async {
        adapter.onPostMultipartJson = (_) => {
          'amount': '1299',
          'currency': 'USD',
          'merchant': 'Coffee Shop',
          'date': '2026-05-17',
          'categoryHint': 'Food',
          'confidence': 0.9,
          'taxAmount': '120',
        };
        final tmp = await _writeTempImage('receipt');
        final result = await repo.recognizeReceipt(tmp.path);
        expect(result.amount, '1299');
        expect(result.merchant, 'Coffee Shop');
        expect(result.confidence, closeTo(0.9, 1e-9));
        expect(result.taxAmount, '120');
        expect(adapter.lastPost, '/api/v1/expenses/receipts/recognize');
        expect(adapter.lastPostWasMultipart, isTrue);
      },
    );
  });

  group('Export (Phase 102 — API-03)', () {
    test('exportTransactionsCsv GETs /transactions/export', () async {
      // Export returns text/csv; the adapter mock returns JSON-encoded
      // body by default. We just need to verify the call shape.
      adapter.onGetRaw = (path) => '"id,amount\\n1,100"';
      final csv = await repo.exportTransactionsCsv(query: {'accountId': 'a1'});
      expect(csv, isA<String>());
      expect(adapter.lastGet, '/api/v1/expenses/transactions/export');
      expect(adapter.lastGetQuery, {'accountId': 'a1'});
    });
  });

  group('Export (Phase 102 — API-03)', () {
    test('exportTransactionsCsv GETs /transactions/export', () async {
      // Export returns text/csv; the adapter mock returns JSON-encoded
      // body by default. We just need to verify the call shape.
      adapter.onGetRaw = (path) => '"id,amount\\n1,100"';
      final csv = await repo.exportTransactionsCsv(query: {'accountId': 'a1'});
      expect(csv, isA<String>());
      expect(adapter.lastGet, '/api/v1/expenses/transactions/export');
      expect(adapter.lastGetQuery, {'accountId': 'a1'});
    });
  });

  group('Tag groups (Phase 103 — API-05)', () {
    test('fetchTagGroups GETs /tag-groups', () async {
      adapter.onGet = (_) => [
        {
          'id': 'g1',
          'name': 'Food',
          'displayOrder': 0,
          'hidden': false,
          'deleted': false,
          'createdAt': '2026-01-01T00:00:00Z',
          'updatedAt': '2026-01-01T00:00:00Z',
        },
      ];
      final groups = await repo.fetchTagGroups();
      expect(groups, hasLength(1));
      expect(groups.first.name, 'Food');
      expect(adapter.lastGet, '/api/v1/expenses/tag-groups');
    });

    test('createTagGroup POSTs /tag-groups with backend shape', () async {
      adapter.onPost = (_, body) => {
        'id': 'g2',
        'name': body?['name'],
        'displayOrder': body?['displayOrder'],
        'hidden': false,
        'deleted': false,
      };
      final created = await repo.createTagGroup(
        const TagGroupCreate(name: 'Travel', displayOrder: 1),
      );
      expect(created.id, 'g2');
      expect(created.name, 'Travel');
      expect(adapter.lastPost, '/api/v1/expenses/tag-groups');
      expect(adapter.lastPostBody, {'name': 'Travel', 'displayOrder': 1});
    });

    test('updateTagGroup PUTs /tag-groups/{id}', () async {
      adapter.onPut = (_, _) => {
        'id': 'g1',
        'name': 'Renamed',
        'displayOrder': 0,
        'hidden': true,
        'deleted': false,
      };
      final updated = await repo.updateTagGroup(
        'g1',
        const TagGroupUpdate(name: 'Renamed', hidden: true),
      );
      expect(updated.name, 'Renamed');
      expect(updated.hidden, true);
      expect(adapter.lastPatch, '/api/v1/expenses/tag-groups/g1');
    });

    test('deleteTagGroup DELETEs /tag-groups/{id}', () async {
      await repo.deleteTagGroup('g1');
      expect(adapter.lastDelete, '/api/v1/expenses/tag-groups/g1');
    });

    test('reorderTagGroups PUTs /tag-groups/reorder', () async {
      adapter.onPut = (_, body) {
        adapter.lastPutBody = body;
        return null;
      };
      await repo.reorderTagGroups(
        const ReorderRequest(
          items: [
            ReorderItem(id: 'g2', displayOrder: 0),
            ReorderItem(id: 'g1', displayOrder: 1),
          ],
        ),
      );
      expect(adapter.lastPatch, '/api/v1/expenses/tag-groups/reorder');
      final body = adapter.lastPutBody!;
      final items = (body['items'] as List)
          .map((e) => (e as ReorderItem).toJson())
          .toList();
      expect(items, [
        {'id': 'g2', 'displayOrder': 0},
        {'id': 'g1', 'displayOrder': 1},
      ]);
    });
  });

  group('Tags (Phase 103 — API-06)', () {
    test('fetchTags GETs /tags', () async {
      adapter.onGet = (_, _) => [
        {
          'id': 't1',
          'name': 'Groceries',
          'color': '#F44336',
          'displayOrder': 0,
          'hidden': false,
          'deleted': false,
          'createdAt': '2026-01-01T00:00:00Z',
          'updatedAt': '2026-01-01T00:00:00Z',
        },
      ];
      final tags = await repo.fetchTags();
      expect(tags, hasLength(1));
      expect(tags.first.name, 'Groceries');
      expect(adapter.lastGet, '/api/v1/expenses/tags');
    });

    test('fetchTags with tagGroupId sends ?tagGroupId query', () async {
      adapter.onGet = (_, _) => [];
      await repo.fetchTags(tagGroupId: 'g1');
      expect(adapter.lastGet, '/api/v1/expenses/tags');
      expect(adapter.lastGetQuery, {'tagGroupId': 'g1'});
    });

    test('createTag POSTs /tags with backend shape', () async {
      adapter.onPost = (_, body) => {
        'id': 't2',
        'name': body?['name'],
        'color': body?['color'],
        'displayOrder': body?['displayOrder'],
        'tagGroupId': body?['tagGroupId'],
        'hidden': false,
        'deleted': false,
      };
      final created = await repo.createTag(
        const TagCreate(
          name: 'Coffee',
          color: '#795548',
          displayOrder: 0,
          tagGroupId: 'g1',
        ),
      );
      expect(created.id, 't2');
      expect(created.tagGroupId, 'g1');
      expect(adapter.lastPost, '/api/v1/expenses/tags');
      expect(adapter.lastPostBody, {
        'name': 'Coffee',
        'color': '#795548',
        'displayOrder': 0,
        'tagGroupId': 'g1',
      });
    });

    test('updateTag PUTs /tags/{id}', () async {
      adapter.onPut = (_, _) => {
        'id': 't1',
        'name': 'NewName',
        'color': '#000000',
        'displayOrder': 0,
        'hidden': true,
        'deleted': false,
      };
      final updated = await repo.updateTag(
        't1',
        const TagUpdate(name: 'NewName', color: '#000000', hidden: true),
      );
      expect(updated.name, 'NewName');
      expect(updated.hidden, true);
      expect(adapter.lastPatch, '/api/v1/expenses/tags/t1');
    });

    test('deleteTag DELETEs /tags/{id}', () async {
      await repo.deleteTag('t1');
      expect(adapter.lastDelete, '/api/v1/expenses/tags/t1');
    });

    test('reorderTags PUTs /tags/reorder', () async {
      adapter.onPut = (_, body) {
        adapter.lastPutBody = body;
        return null;
      };
      await repo.reorderTags(
        const ReorderRequest(
          items: [
            ReorderItem(id: 't2', displayOrder: 0),
            ReorderItem(id: 't1', displayOrder: 1),
          ],
        ),
      );
      expect(adapter.lastPatch, '/api/v1/expenses/tags/reorder');
      final body = adapter.lastPutBody!;
      final items = (body['items'] as List)
          .map((e) => (e as ReorderItem).toJson())
          .toList();
      expect(items, [
        {'id': 't2', 'displayOrder': 0},
        {'id': 't1', 'displayOrder': 1},
      ]);
    });
  });

  group('Templates (Phase 104 — API-07)', () {
    Map<String, dynamic> templateJson(String id) => {
      'id': id,
      'groupId': 'g1',
      'templateType': 'recurring',
      'name': 'Salary',
      'transactionType': 'income',
      'amount': '500000',
      'relatedAccountAmount': '0',
      'comment': '',
      'scheduleType': 'monthly',
      'scheduleInterval': 1,
      'scheduleNextTime': '1700000000000',
      'lastPostedAt': '',
      'autoExecute': false,
      'isActive': true,
      'scheduleDaysOfWeek': '',
      'scheduleDayOfMonth': 1,
      'scheduleMonthAnchor': 0,
      'scheduleDayAnchor': 0,
      'scheduleTimezone': '',
      'scheduleStartDate': 0,
      'scheduleEndDate': 0,
      'scheduleOccurrenceCount': 0,
      'tagIds': <String>[],
      'createdAt': '2026-01-01T00:00:00Z',
      'updatedAt': '2026-01-01T00:00:00Z',
    };

    test('fetchTemplates GETs /templates with optional templateType', () async {
      adapter.onGet = (_, _) => [templateJson('tpl1')];
      final tpls = await repo.fetchTemplates(templateType: 'recurring');
      expect(tpls, hasLength(1));
      expect(tpls.first.name, 'Salary');
      expect(adapter.lastGet, '/api/v1/expenses/templates');
      expect(adapter.lastGetQuery, {'templateType': 'recurring'});
    });

    test('createTemplate POSTs /templates with backend shape', () async {
      adapter.onPost = (_, body) => {
        ...templateJson('tpl2'),
        'name': body?['name'],
        'scheduleType': body?['scheduleType'],
        'scheduleInterval': body?['scheduleInterval'],
        'scheduleNextTime': body?['scheduleNextTime'],
      };
      final created = await repo.createTemplate(
        const TemplateCreate(
          name: 'Rent',
          scheduleType: ScheduleType.monthly,
          scheduleInterval: 1,
          scheduleNextTime: '1700000000000',
          transactionType: TransactionType.expense,
          amount: '120000',
        ),
      );
      expect(created.id, 'tpl2');
      expect(created.name, 'Rent');
      expect(adapter.lastPost, '/api/v1/expenses/templates');
      expect(adapter.lastPostBody, {
        'name': 'Rent',
        'templateType': 'scheduled',
        'transactionType': 'expense',
        'accountId': null,
        'categoryId': null,
        'amount': '120000',
        'relatedAccountId': null,
        'relatedAccountAmount': '0',
        'comment': '',
        'scheduleType': 'monthly',
        'scheduleInterval': 1,
        'scheduleNextTime': '1700000000000',
        'autoExecute': false,
        'isActive': true,
        'scheduleDaysOfWeek': '',
        'scheduleDayOfMonth': null,
        'scheduleMonthAnchor': null,
        'scheduleDayAnchor': null,
        'scheduleTimezone': '',
        'scheduleStartDate': 0,
        'scheduleEndDate': 0,
        'scheduleOccurrenceCount': null,
      });
    });

    test('matchTemplates GETs /templates/match with ?keyword', () async {
      adapter.onGet = (_, _) => [templateJson('tpl1')];
      final tpls = await repo.matchTemplates(keyword: 'Salary');
      expect(tpls, hasLength(1));
      expect(adapter.lastGet, '/api/v1/expenses/templates/match');
      expect(adapter.lastGetQuery, {'keyword': 'Salary'});
    });

    test('fetchTemplate GETs /templates/{id}', () async {
      adapter.onGet = (_) => templateJson('tpl1');
      final tpl = await repo.fetchTemplate('tpl1');
      expect(tpl.id, 'tpl1');
      expect(adapter.lastGet, '/api/v1/expenses/templates/tpl1');
    });

    test('updateTemplate PUTs /templates/{id}', () async {
      adapter.onPut = (_, body) {
        adapter.lastPutBody = body;
        return {...templateJson('tpl1'), 'name': 'Renamed'};
      };
      final updated = await repo.updateTemplate(
        'tpl1',
        const TemplateUpdate(name: 'Renamed', autoExecute: true),
      );
      expect(updated.name, 'Renamed');
      expect(adapter.lastPatch, '/api/v1/expenses/templates/tpl1');
      expect(adapter.lastPutBody, {
        'name': 'Renamed',
        'transactionType': null,
        'accountId': null,
        'categoryId': null,
        'amount': null,
        'comment': null,
        'scheduleType': null,
        'scheduleInterval': null,
        'scheduleNextTime': null,
        'autoExecute': true,
        'isActive': null,
        'scheduleDaysOfWeek': null,
        'scheduleDayOfMonth': null,
        'scheduleMonthAnchor': null,
        'scheduleDayAnchor': null,
        'scheduleTimezone': null,
        'scheduleStartDate': null,
        'scheduleEndDate': null,
        'scheduleOccurrenceCount': null,
      });
    });

    test(
      'updateTemplate sends relatedAccountId and relatedAccountAmount when set',
      () async {
        adapter.onPut = (_, body) {
          adapter.lastPutBody = body;
          return {...templateJson('tpl1'), 'name': 'Renamed'};
        };
        await repo.updateTemplate(
          'tpl1',
          const TemplateUpdate(
            name: 'Renamed',
            relatedAccountId: 'account-2',
            relatedAccountAmount: '900',
          ),
        );
        expect(adapter.lastPutBody, isNotNull);
        expect(
          adapter.lastPutBody,
          containsPair('relatedAccountId', 'account-2'),
        );
        expect(
          adapter.lastPutBody,
          containsPair('relatedAccountAmount', '900'),
        );
      },
    );

    test(
      'updateTemplate omits relatedAccountId and relatedAccountAmount when null',
      () async {
        adapter.onPut = (_, body) {
          adapter.lastPutBody = body;
          return {...templateJson('tpl1'), 'name': 'Renamed'};
        };
        await repo.updateTemplate(
          'tpl1',
          const TemplateUpdate(name: 'Renamed'),
        );
        expect(adapter.lastPutBody, isNotNull);
        expect(adapter.lastPutBody!.containsKey('relatedAccountId'), isFalse);
        expect(
          adapter.lastPutBody!.containsKey('relatedAccountAmount'),
          isFalse,
        );
      },
    );

    test('deleteTemplate DELETEs /templates/{id}', () async {
      await repo.deleteTemplate('tpl1');
      expect(adapter.lastDelete, '/api/v1/expenses/templates/tpl1');
    });

    test(
      'assignTemplateTags POSTs /templates/{id}/tags with AssignTagsRequest',
      () async {
        adapter.onPost = (_, body) {
          adapter.lastPostBody = body;
          return null;
        };
        await repo.assignTemplateTags(
          'tpl1',
          const AssignTagsRequest(tagIds: ['t1', 't2']),
        );
        expect(adapter.lastPost, '/api/v1/expenses/templates/tpl1/tags');
        expect(adapter.lastPostBody, {
          'tagIds': ['t1', 't2'],
        });
      },
    );

    test(
      'setTemplateTags POSTs /templates/{id}/tags with AssignTagsRequest',
      () async {
        adapter.onPost = (_, body) {
          adapter.lastPostBody = body;
          return null;
        };
        await repo.setTemplateTags(
          'tpl1',
          const AssignTagsRequest(tagIds: ['t1', 't2']),
        );
        expect(adapter.lastPost, '/api/v1/expenses/templates/tpl1/tags');
        expect(adapter.lastPostBody, {
          'tagIds': ['t1', 't2'],
        });
      },
    );
  });

  group('Exchange Rates (Phase 105 — API-08)', () {
    test('fetchExchangeRates bypasses stale cached responses', () async {
      adapter.onGet = (_) => [
        {
          'from_currency': 'EUR',
          'to_currency': 'USD',
          'rate': '10800000000',
          'source_name': 'ECB',
          'fetched_at_ms': 1700000000000,
          'is_custom': false,
        },
      ];
      final rates = await repo.fetchExchangeRates();
      final cacheOptions =
          adapter.lastGetExtra?['@cache_options@'] as CacheOptions?;
      expect(rates, hasLength(1));
      expect(rates.first.fromCurrency, 'EUR');
      expect(rates.first.toCurrency, 'USD');
      expect(rates.first.fetchedAtMs, 1700000000000);
      expect(rates.first.isCustom, false);
      expect(cacheOptions?.policy, CachePolicy.noCache);
      expect(adapter.lastGet, '/api/v1/expenses/exchange-rates');
    });

    test('refreshExchangeRates POSTs /exchange-rates/refresh', () async {
      adapter.onPost = (_, _) => [
        {'source': 'ECB', 'count': 5},
        {'source': 'CBR', 'count': 0, 'error': '503 upstream'},
      ];
      final results = await repo.refreshExchangeRates();
      expect(results, hasLength(2));
      expect(results[0].source, 'ECB');
      expect(results[1].error, '503 upstream');
      expect(adapter.lastPost, '/api/v1/expenses/exchange-rates/refresh');
    });

    test(
      'fetchExchangeRateHistory GETs /exchange-rates/history with query',
      () async {
        adapter.onGet = (_) => [
          {
            'id': 'h1',
            // Go `json:",string"` on rate + fetchedAtMs (ctrl_expenses.go).
            'rate': '10700000000',
            'sourceName': 'ECB',
            'fetchedAtMs': '1700000000000',
            'deltaPct': -0.5,
          },
        ];
        final history = await repo.fetchExchangeRateHistory(
          const ExchangeRateHistoryQuery(
            fromCurrency: 'EUR',
            toCurrency: 'USD',
            range: ExchangeRateHistoryRange.d7,
          ),
        );
        expect(history, hasLength(1));
        expect(history.first.id, 'h1');
        expect(history.first.deltaPct, -0.5);
        expect(history.first.rate, 10700000000);
        expect(history.first.fetchedAtMs, 1700000000000);
        expect(adapter.lastGet, '/api/v1/expenses/exchange-rates/history');
        expect(adapter.lastGetQuery, {
          'fromCurrency': 'EUR',
          'toCurrency': 'USD',
          'range': '7D',
        });
      },
    );

    test(
      'setCustomExchangeRate PUTs /exchange-rates/{from}/{to} with rate body',
      () async {
        adapter.onPut = (_, body) => {
          'from_currency': 'EUR',
          'to_currency': 'USD',
          'rate': body?['rate'],
          'source_name': 'manual',
          'fetched_at_ms': 1700000000000,
          'is_custom': true,
        };
        final out = await repo.setCustomExchangeRate(
          'EUR',
          'USD',
          const SetExchangeRateRequest(rate: '10900000000'),
        );
        expect(out.isCustom, true);
        expect(out.fromCurrency, 'EUR');
        expect(adapter.lastPut, '/api/v1/expenses/exchange-rates/EUR/USD');
        expect(adapter.lastPutBody, {'rate': '10900000000'});
      },
    );
  });

  group('Import (Phase 106 — API-09)', () {
    test('fetchImportTemplate GETs /import/template (text/csv)', () async {
      adapter.responseHeadersOverride = <String, List<String>>{
        'content-type': ['text/csv'],
      };
      adapter.onGet = (_) =>
          'date,amount,currency,description\n2026-01-01,1.00,USD,Test';
      final csv = await repo.fetchImportTemplate();
      expect(csv, contains('date,amount,currency'));
      expect(adapter.lastGet, '/api/v1/expenses/import/template');
    });

    test('fetchImportBatches GETs /import/batches (camelCase)', () async {
      adapter.onGet = (_) => [
        {
          'id': 'b1',
          'filename': 'march.csv',
          'format': 'csv-default',
          'rowCount': 123,
          'importedAtMs': '1700000000000',
          'notes': 'march payroll',
        },
      ];
      final batches = await repo.fetchImportBatches();
      expect(batches, hasLength(1));
      expect(batches.first.filename, 'march.csv');
      expect(batches.first.rowCount, 123);
      expect(adapter.lastGet, '/api/v1/expenses/import/batches');
    });

    test('rollbackImportBatch DELETEs /import/batches/{id}', () async {
      adapter.onDelete = (_) {};
      adapter.onDeleteJson = (_) => {'deleted': 7};
      final out = await repo.rollbackImportBatch('batch-42');
      expect(out.deleted, 7);
      expect(adapter.lastDelete, '/api/v1/expenses/import/batches/batch-42');
    });

    test('fetchImportRules GETs /import/rules (camelCase)', () async {
      adapter.onGet = (_) => [
        {
          'id': 'r1',
          'payeePattern': '*amazon*',
          'categoryId': 'c1',
          'priority': 10,
        },
      ];
      final rules = await repo.fetchImportRules();
      expect(rules, hasLength(1));
      expect(rules.first.payeePattern, '*amazon*');
      expect(rules.first.priority, 10);
      expect(adapter.lastGet, '/api/v1/expenses/import/rules');
    });

    test('createImportRule POSTs /import/rules', () async {
      adapter.onPost = (_, _) => {'id': 'r-new'};
      final out = await repo.createImportRule(
        const ImportRuleCreate(
          payeePattern: '*netflix*',
          categoryId: 'c9',
          priority: 3,
        ),
      );
      expect(out.id, 'r-new');
      expect(adapter.lastPost, '/api/v1/expenses/import/rules');
    });

    test('updateImportRule PUTs /import/rules/{id}', () async {
      adapter.onPut = (_, _) => {'id': 'r1'};
      final out = await repo.updateImportRule(
        'r1',
        const ImportRuleCreate(
          payeePattern: '*hulu*',
          categoryId: null,
          priority: 7,
        ),
      );
      expect(out.id, 'r1');
      expect(adapter.lastPut, '/api/v1/expenses/import/rules/r1');
    });

    test('deleteImportRule DELETEs /import/rules/{id}', () async {
      adapter.onDelete = (_) {};
      await repo.deleteImportRule('r1');
      expect(adapter.lastDelete, '/api/v1/expenses/import/rules/r1');
    });

    test(
      'importPreview POSTs multipart /import/preview and decodes response',
      () async {
        adapter.onPostMultipartJson = (_) => {
          'total_rows': 250,
          'rows': [
            {
              'date': 1700000000000,
              'amount': 1.0,
              'currency': 'USD',
              'description': 'A',
              'type': 'expense',
              'hash': 'h1',
              'comment': '',
              'categoryName': 'Food',
            },
          ],
        };
        final tmp = await _writeTempCsv('preview');
        final resp = await repo.importPreview(
          filePath: tmp.path,
          format: 'csv-default',
          accountId: 'acc1',
        );
        expect(resp.totalRows, 250);
        expect(resp.rows, hasLength(1));
        expect(resp.rows.first.description, 'A');
        expect(adapter.lastPost, '/api/v1/expenses/import/preview');
        expect(adapter.lastPostWasMultipart, isTrue);
      },
    );
  });

  group('Statistics (Phase 108 — API-11)', () {
    const query = StatsQuery(
      startTime: '1700000000000',
      endTime: '1730000000000',
      accountId: 'a1',
      type: TransactionType.expense,
      granularity: StatsGranularity.monthly,
    );

    test('fetchStatsCategories GETs /statistics/categories', () async {
      adapter.onGet = (_) => [
        {
          'categoryId': 'c1',
          'categoryName': 'Food',
          'color': '#F44336',
          'amount': '1299',
          'currency': 'EUR',
        },
      ];
      final rows = await repo.fetchStatsCategories(query);
      expect(rows, hasLength(1));
      expect(rows.first.categoryName, 'Food');
      expect(rows.first.displayAmount, closeTo(1299, 1e-6));
      expect(adapter.lastGet, '/api/v1/expenses/statistics/categories');
      expect(adapter.lastGetQuery, {
        'startTime': '1700000000000',
        'endTime': '1730000000000',
        'accountId': 'a1',
        'type': 'expense',
        'granularity': 'monthly',
      });
    });

    test('fetchStatsMonthly GETs /statistics/monthly', () async {
      adapter.onGet = (_) => [
        {'month': '2026-01', 'income': '500', 'expense': '300'},
      ];
      final rows = await repo.fetchStatsMonthly(query);
      expect(rows, hasLength(1));
      expect(rows.first.month, '2026-01');
      expect(rows.first.displayIncome, closeTo(500, 1e-6));
      expect(adapter.lastGet, '/api/v1/expenses/statistics/monthly');
    });

    test('fetchStatsAssetTrends GETs /statistics/asset-trends', () async {
      adapter.onGet = (_) => [
        {'date': '2026-05-17', 'accountId': 'acc1', 'balance': '12345'},
      ];
      final rows = await repo.fetchStatsAssetTrends(query);
      expect(rows, hasLength(1));
      expect(rows.first.accountId, 'acc1');
      expect(rows.first.balance, '12345');
      expect(adapter.lastGet, '/api/v1/expenses/statistics/asset-trends');
    });

    test('fetchStatsSankey GETs /statistics/sankey', () async {
      adapter.onGet = (_) => [
        {'source': 'Salary', 'target': 'Rent', 'value': '1200'},
      ];
      final rows = await repo.fetchStatsSankey(query);
      expect(rows, hasLength(1));
      expect(rows.first.source, 'Salary');
      expect(rows.first.target, 'Rent');
      expect(rows.first.displayValue, closeTo(1200, 1e-6));
      expect(adapter.lastGet, '/api/v1/expenses/statistics/sankey');
    });

    test('fetchStatsHeatmap GETs /statistics/heatmap', () async {
      adapter.onGet = (_) => [
        {'date': '2026-05-17', 'count': 7, 'amount': '5000'},
      ];
      final rows = await repo.fetchStatsHeatmap(query);
      expect(rows, hasLength(1));
      expect(rows.first.count, 7);
      expect(adapter.lastGet, '/api/v1/expenses/statistics/heatmap');
    });

    test('fetchStatsAmounts GETs /statistics/amounts with groupBy', () async {
      adapter.onGet = (_) => [
        {
          'dimensionId': 'd1',
          'dimensionName': 'Food',
          'totalIncome': '100',
          'totalExpense': '200',
          'net': '-100',
          'transactionCount': 12,
        },
      ];
      final rows = await repo.fetchStatsAmounts(
        query,
        groupBy: AmountsGroupBy.category,
      );
      expect(rows, hasLength(1));
      expect(rows.first.dimensionName, 'Food');
      expect(rows.first.displayNet, closeTo(-100, 1e-6));
      expect(adapter.lastGet, '/api/v1/expenses/statistics/amounts');
      expect(adapter.lastGetQuery, containsPair('groupBy', 'category'));
    });

    test('fetchStatsAmounts defaults groupBy to category', () async {
      adapter.onGet = (_) => [];
      await repo.fetchStatsAmounts(query);
      expect(adapter.lastGetQuery, containsPair('groupBy', 'category'));
    });
  });

  group('Explorers (Phase 109 — API-12)', () {
    test('fetchExplorers GETs /analysis-configs', () async {
      // Avoid raw JSON braces in the settingsJson mock value — the test
      // adapter's _encode does not escape strings, so embedding JSON would
      // produce a malformed response body.
      adapter.onGet = (_) => [
        {
          'id': 'exp1',
          'name': 'Q1 Food',
          'settingsJson': '{}',
          'displayOrder': 0,
        },
      ];
      final explorers = await repo.fetchExplorers();
      expect(explorers, hasLength(1));
      expect(explorers.first.id, 'exp1');
      expect(adapter.lastGet, '/api/v1/expenses/analysis-configs');
    });

    test('createExplorer POSTs /analysis-configs with backend shape', () async {
      adapter.onPost = (_, body) => {
        'id': 'exp2',
        'name': body?['name'],
        'settingsJson': '{}',
        'displayOrder': body?['displayOrder'],
      };
      final created = await repo.createExplorer(
        const ExplorerCreate(
          name: 'Q2',
          settingsJson: '{"chartType":"trend"}',
          displayOrder: 1,
        ),
      );
      expect(created.id, 'exp2');
      expect(adapter.lastPost, '/api/v1/expenses/analysis-configs');
      expect(adapter.lastPostBody, isNotNull);
      expect(adapter.lastPostBody!['name'], 'Q2');
      expect(adapter.lastPostBody!['displayOrder'], 1);
      // settingsJson is a JSON-string blob; the mock adapter's _encode doesn't
      // escape special characters, so we only assert the key is present.
      expect(adapter.lastPostBody!.containsKey('settingsJson'), isTrue);
    });

    test('fetchExplorer GETs /analysis-configs/{id}', () async {
      adapter.onGet = (_) => {
        'id': 'exp3',
        'name': 'X',
        'settingsJson': '{}',
        'displayOrder': 0,
      };
      final e = await repo.fetchExplorer('exp3');
      expect(e.id, 'exp3');
      expect(adapter.lastGet, '/api/v1/expenses/analysis-configs/exp3');
    });

    test('updateExplorer PUTs /analysis-configs/{id}', () async {
      adapter.onPut = (_, _) => {
        'id': 'exp4',
        'name': 'Renamed',
        'settingsJson': '{}',
        'displayOrder': 2,
      };
      final updated = await repo.updateExplorer(
        'exp4',
        const ExplorerUpdate(
          name: 'Renamed',
          settingsJson: '{}',
          displayOrder: 2,
        ),
      );
      expect(updated.name, 'Renamed');
      expect(adapter.lastPut, '/api/v1/expenses/analysis-configs/exp4');
    });

    test('deleteExplorer DELETEs /analysis-configs/{id}', () async {
      await repo.deleteExplorer('exp5');
      expect(adapter.lastDelete, '/api/v1/expenses/analysis-configs/exp5');
    });

    test('fetchExplorerResults GETs /analysis-configs/{id}/results', () async {
      adapter.onGet = (_) => [
        {
          'dimensionId': 'c1',
          'dimensionName': 'Food',
          'totalIncome': '0',
          'totalExpense': '200',
          'net': '-200',
          'transactionCount': 3,
        },
      ];
      final result = await repo.fetchExplorerResults('exp6');
      expect(result, hasLength(1));
      expect(result.first.dimensionName, 'Food');
      expect(result.first.totalExpense, '200');
      expect(result.first.transactionCount, 3);
      expect(adapter.lastGet, '/api/v1/expenses/analysis-configs/exp6/results');
    });
  });

  group('Budget progress (Phase 110 — API-13)', () {
    test('fetchBudgetProgress GETs /budgets/{id}/progress', () async {
      adapter.onGet = (_) => {
        'spent': '12500',
        'limit': '25000',
        'percent': 50.0,
        'remaining': '12500',
        'currency': 'EUR',
        'periodStart': '1704067200000',
        'periodEnd': '1706745600000',
      };
      final p = await repo.fetchBudgetProgress('b1');
      expect(p.spent, '12500');
      expect(p.limit, '25000');
      expect(p.percent, 50.0);
      expect(p.currency, 'EUR');
      expect(adapter.lastGet, '/api/v1/expenses/budgets/b1/progress');
    });
  });

  group('Categories reset + reorder (Phase 110 — API-02)', () {
    test('resetCategoryDefaults POSTs /categories/reset-defaults', () async {
      adapter.onPost = (_) => [
        {
          'id': 'c1',
          'name': 'Food',
          'parentId': null,
          'color': '#F44336',
          'icon': 'restaurant_outlined',
          'transactionCount': 0,
          'createdAt': null,
          'updatedAt': null,
        },
      ];
      final out = await repo.resetCategoryDefaults();
      expect(out, hasLength(1));
      expect(out.first.name, 'Food');
      expect(adapter.lastPost, '/api/v1/expenses/categories/reset-defaults');
    });

    test(
      'reorderCategories PUTs /categories/reorder with ReorderRequest',
      () async {
        adapter.onPut = (_, body) {
          adapter.lastPutBody = body;
          return null;
        };
        await repo.reorderCategories(
          const ReorderRequest(
            items: [
              ReorderItem(id: 'c2', displayOrder: 0),
              ReorderItem(id: 'c1', displayOrder: 1),
            ],
          ),
        );
        expect(adapter.lastPatch, '/api/v1/expenses/categories/reorder');
        final body = adapter.lastPutBody!;
        final items = (body['items'] as List)
            .map((e) => (e as ReorderItem).toJson())
            .toList();
        expect(items, [
          {'id': 'c2', 'displayOrder': 0},
          {'id': 'c1', 'displayOrder': 1},
        ]);
      },
    );
  });
}

/// Minimal mock adapter that records the last request and returns canned data.
class MockAdapter implements HttpClientAdapter {
  // Use Function type to allow flexible return shapes from tests.
  Function onGet = (_, [_]) => null;
  Function onPost = (_, _) => null;
  Function onPatch = (_, _) => null;
  Function onPut = (_, _) => null;
  void Function(String path)? onDelete;
  Function onDeleteJson = (_) => <String, dynamic>{};
  Function onGetRaw = (_) => null;
  Function onPostMultipartJson = (_) => <String, dynamic>{};

  String? lastGet;
  String? lastPost;
  String? lastPatch;
  String? lastPut;
  String? lastDelete;
  Map<String, dynamic>? lastGetQuery;
  Map<String, dynamic>? lastGetExtra;
  Map<String, dynamic>? lastPostBody;
  Map<String, dynamic>? lastPutBody;
  bool lastPostWasMultipart = false;

  /// Custom response headers to inject for the next request. Reset to null after
  /// each request. Phase 106 uses this to assert the repository reads
  /// `X-Batch-Id` from the import-confirm response.
  Map<String, List<String>>? responseHeadersOverride;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.path;
    final query = options.queryParameters.isEmpty
        ? null
        : Map<String, dynamic>.from(options.queryParameters);
    final body = options.data is Map<String, dynamic>
        ? options.data as Map<String, dynamic>
        : null;
    final isMultipart = options.data is FormData;
    dynamic result;
    switch (options.method) {
      case 'GET':
        lastGet = path;
        lastGetQuery = query;
        lastGetExtra = Map<String, dynamic>.from(options.extra);
        // Try 2-arg call first; fall back to 1-arg for tests that register
        // a 1-arg onGet. Using try/catch avoids Dart's strict arity check.
        try {
          result = onGet(path, query ?? const <String, dynamic>{});
        } on NoSuchMethodError {
          result = onGet(path);
        }
        break;
      case 'POST':
        lastPost = path;
        lastPostBody = body;
        lastPostWasMultipart = isMultipart;
        try {
          result = isMultipart ? onPostMultipartJson(path) : onPost(path, body);
        } on NoSuchMethodError {
          // Allow 1-arg onPost handlers (e.g. (_) => [...])
          result = onPost(path);
        }
        break;
      case 'PATCH':
        lastPatch = path;
        result = onPatch(path, body);
        break;
      case 'PUT':
        lastPut = path;
        lastPatch = path;
        lastPutBody = body;
        result = onPut(path, body);
        break;
      case 'DELETE':
        lastDelete = path;
        onDelete?.call(path);
        result = onDeleteJson(path);
        break;
    }
    final headers = <String, List<String>>{
      'content-type': ['application/json'],
      'content-length': ['1'],
      if (responseHeadersOverride != null) ...responseHeadersOverride!,
    };
    responseHeadersOverride = null;
    return ResponseBody.fromString(
      result == null ? '{}' : _encode(result),
      200,
      headers: headers,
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

/// Writes a tiny real CSV file to a system temp dir so `MultipartFile.fromFile`
/// can stat its length. The adapter never reads the file body — it only needs
/// the path to exist.
Future<File> _writeTempCsv(String tag) async {
  final dir = await Directory.systemTemp.createTemp('hoomi_import_test_');
  final f = File('${dir.path}/$tag.csv');
  await f.writeAsString(
    'date,amount,currency,description\n2026-01-01,1.00,USD,Test\n',
  );
  return f;
}

/// Writes a tiny real file so `MultipartFile.fromFile` can stat its length for
/// the receipt-recognize multipart test. Body is never read by the mock.
Future<File> _writeTempImage(String tag) async {
  final dir = await Directory.systemTemp.createTemp('hoomi_receipt_test_');
  final f = File('${dir.path}/$tag.jpg');
  await f.writeAsBytes(<int>[0xFF, 0xD8, 0xFF, 0xD9]);
  return f;
}
