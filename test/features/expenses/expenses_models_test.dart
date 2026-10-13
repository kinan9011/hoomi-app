import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  group('AccountOut JSON parsing (v7.4 — backend OpenAPI alignment)', () {
    test('parses required fields correctly', () {
      final json = {
        'id': 'a1',
        'name': 'Main',
        'category': 'Cash',
        'accountType': 'cash',
        'currency': 'USD',
        'balance': '1000',
        'icon': '12',
        'color': '#F44336',
        'comment': 'Daily spending',
        'displayOrder': 1,
        'hidden': false,
        'deleted': false,
        'status': 'active',
      };
      final account = AccountOut.fromJson(json);
      expect(account.id, 'a1');
      expect(account.name, 'Main');
      expect(account.category, 'Cash');
      expect(account.accountType, 'cash');
      expect(account.currency, 'USD');
      expect(account.balance, '1000');
      expect(account.color, '#F44336');
      expect(account.comment, 'Daily spending');
      expect(account.status, AccountStatus.active);
    });

    test('status=archived maps to AccountStatus.archived', () {
      final json = {
        'id': 'a2',
        'name': 'Old',
        'category': '',
        'accountType': 'bank',
        'currency': 'EUR',
        'balance': '0',
        'icon': '0',
        'color': '#9E9E9E',
        'comment': '',
        'displayOrder': 0,
        'hidden': false,
        'deleted': false,
        'status': 'archived',
      };
      final account = AccountOut.fromJson(json);
      expect(account.status, AccountStatus.archived);
    });

    test('status=closed maps to AccountStatus.closed', () {
      final json = {
        'id': 'a3',
        'name': 'Closed',
        'category': '',
        'accountType': 'bank',
        'currency': 'EUR',
        'balance': '0',
        'icon': '0',
        'color': '#9E9E9E',
        'comment': '',
        'displayOrder': 0,
        'hidden': false,
        'deleted': false,
        'status': 'closed',
      };
      final account = AccountOut.fromJson(json);
      expect(account.status, AccountStatus.closed);
    });

    test('missing balance defaults to "0"', () {
      final json = {
        'id': 'a4',
        'name': 'Empty',
        'category': '',
        'accountType': 'cash',
        'currency': 'SYP',
        'icon': '0',
        'color': '#9E9E9E',
        'comment': '',
        'displayOrder': 0,
        'hidden': false,
        'deleted': false,
        'status': 'active',
      };
      final account = AccountOut.fromJson(json);
      expect(account.balance, '0');
    });

    test('AccountCreate serializes to backend expected shape', () {
      final req = AccountCreate(
        name: 'Test',
        category: 'Cash',
        accountType: 'cash',
        currency: 'eur',
        initialBalance: '500',
      );
      final json = req.toJson();
      expect(json['name'], 'Test');
      expect(json['category'], 'Cash');
      expect(json['accountType'], 'cash');
      expect(json['currency'], 'eur');
      expect(json['initialBalance'], '500');
    });
  });

  group('AccountBalanceOut JSON parsing', () {
    test('parses accountId and balance', () {
      final json = {'accountId': 'a1', 'balance': '12345'};
      final out = AccountBalanceOut.fromJson(json);
      expect(out.accountId, 'a1');
      expect(out.balance, '12345');
    });
  });

  group('MoveTransactionsRequest JSON', () {
    test('serializes targetAccountId', () {
      final req = MoveTransactionsRequest(targetAccountId: 'target-id');
      expect(req.toJson()['targetAccountId'], 'target-id');
    });
  });

  group('ReconciliationStatement JSON parsing', () {
    test('parses accountId and rows', () {
      final json = {
        'accountId': 'a1',
        'rows': [
          {
            'id': 'tx1',
            'transactionTime': '1700000000000',
            'amount': '100',
            'runningBalance': '1100',
            'comment': 'Salary',
          },
        ],
      };
      final stmt = ReconciliationStatement.fromJson(json);
      expect(stmt.accountId, 'a1');
      expect(stmt.rows.length, 1);
      expect(stmt.rows.first.id, 'tx1');
      expect(stmt.rows.first.amount, '100');
      expect(stmt.rows.first.runningBalance, '1100');
      expect(stmt.rows.first.comment, 'Salary');
    });
  });

  group('TransactionOut JSON parsing (v7.4 — Phase 102 backend shape)', () {
    test('parses required fields correctly', () {
      final json = {
        'id': 'tx1',
        'type': 'expense',
        'accountId': 'a1',
        'amount': '1500',
        'destAmount': '1500',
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
        'createdAt': '2026-01-01T00:00:00Z',
        'updatedAt': '2026-01-01T00:00:00Z',
      };
      final tx = TransactionOut.fromJson(json);
      expect(tx.id, 'tx1');
      expect(tx.type, TransactionType.expense);
      expect(tx.accountId, 'a1');
      expect(tx.amount, '1500');
      expect(tx.destAmount, '1500');
      expect(tx.transactionTime, '1700000000000');
      expect(tx.timezoneUtcOffset, 0);
      expect(tx.comment, 'Lunch');
      expect(tx.hideAmount, false);
      expect(tx.scheduledCreated, false);
      expect(tx.merchant, 'Acme');
      expect(tx.status, TransactionStatus.cleared);
      expect(tx.exchangeRate, '1');
      expect(tx.referenceId, isNull);
      expect(tx.tags, isEmpty);
      expect(tx.createdAt, isNotNull);
      expect(tx.updatedAt, isNotNull);
    });

    test('status=pending maps to TransactionStatus.pending', () {
      final json = _minimalTransactionOut(status: 'pending');
      expect(TransactionOut.fromJson(json).status, TransactionStatus.pending);
    });

    test('status=reconciled maps to TransactionStatus.reconciled', () {
      final json = _minimalTransactionOut(status: 'reconciled');
      expect(
        TransactionOut.fromJson(json).status,
        TransactionStatus.reconciled,
      );
    });

    test('type=modify_balance maps to TransactionType.modifyBalance', () {
      final json = _minimalTransactionOut(type: 'modify_balance');
      expect(TransactionOut.fromJson(json).type, TransactionType.modifyBalance);
    });

    test('transfer parses destAccountId + destAmount', () {
      final json = _minimalTransactionOut(
        type: 'transfer',
        extra: {
          'destAccountId': 'a2',
          'destAmount': '1450',
          'exchangeRate': '0.9667',
        },
      );
      final tx = TransactionOut.fromJson(json);
      expect(tx.type, TransactionType.transfer);
      expect(tx.destAccountId, 'a2');
      expect(tx.destAmount, '1450');
      expect(tx.exchangeRate, '0.9667');
    });

    test('geo fields + merchant + status optional', () {
      final json = _minimalTransactionOut(
        extra: {
          'geoLongitude': 12.5,
          'geoLatitude': 41.9,
          'locationName': 'Rome',
          'merchant': 'Café Roma',
          'status': 'pending',
          'referenceId': 'receipt-uuid',
        },
      );
      final tx = TransactionOut.fromJson(json);
      expect(tx.geoLongitude, 12.5);
      expect(tx.geoLatitude, 41.9);
      expect(tx.locationName, 'Rome');
      expect(tx.merchant, 'Café Roma');
      expect(tx.status, TransactionStatus.pending);
      expect(tx.referenceId, 'receipt-uuid');
    });

    test('tags array parses to TagOut list', () {
      final json = _minimalTransactionOut(
        extra: {
          'tags': [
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
          ],
        },
      );
      final tx = TransactionOut.fromJson(json);
      expect(tx.tags, hasLength(1));
      expect(tx.tags.first.id, 't1');
      expect(tx.tags.first.name, 'Groceries');
    });

    test('date getter derives DateTime from transactionTime Int64String', () {
      final json = _minimalTransactionOut(
        extra: {'transactionTime': '1700000000000'},
      );
      final tx = TransactionOut.fromJson(json);
      expect(tx.date, isNotNull);
      expect(tx.date!.millisecondsSinceEpoch, 1700000000000);
    });

    test('date getter returns null on empty transactionTime', () {
      final json = _minimalTransactionOut(extra: {'transactionTime': '0'});
      final tx = TransactionOut.fromJson(json);
      // Empty/zero transactionTime should yield null (matches existing helper).
      expect(tx.date, isNull);
    });
  });

  group('TransactionCreate JSON (Phase 102 — backend required fields)', () {
    test('serializes required backend fields', () {
      final req = TransactionCreate(
        type: TransactionType.expense,
        accountId: 'a1',
        amount: '1500',
        destAmount: '1500',
        transactionTime: '1700000000000',
        timezoneUtcOffset: 0,
        comment: 'Lunch',
        hideAmount: false,
        scheduledCreated: false,
      );
      final json = req.toJson();
      expect(json['type'], 'expense');
      expect(json['accountId'], 'a1');
      expect(json['amount'], '1500');
      expect(json['destAmount'], '1500');
      expect(json['transactionTime'], '1700000000000');
      expect(json['timezoneUtcOffset'], 0);
      expect(json['comment'], 'Lunch');
      expect(json['hideAmount'], false);
      expect(json['scheduledCreated'], false);
    });

    test('optional fields serialize when set', () {
      final req = TransactionCreate(
        type: TransactionType.transfer,
        accountId: 'a1',
        destAccountId: 'a2',
        amount: '1500',
        destAmount: '1450',
        transactionTime: '1700000000000',
        timezoneUtcOffset: 0,
        comment: '',
        hideAmount: false,
        scheduledCreated: false,
        merchant: 'Acme',
        status: TransactionStatus.pending,
        geoLongitude: 12.5,
        geoLatitude: 41.9,
        locationName: 'Rome',
        referenceId: 'ref-1',
      );
      final json = req.toJson();
      expect(json['destAccountId'], 'a2');
      expect(json['merchant'], 'Acme');
      expect(json['status'], 'pending');
      expect(json['geoLongitude'], 12.5);
      expect(json['geoLatitude'], 41.9);
      expect(json['locationName'], 'Rome');
      expect(json['referenceId'], 'ref-1');
    });
  });

  group('TransactionSplitLine + TransactionCreateWithSplits JSON', () {
    test('TransactionSplitLine serializes categoryId + amount', () {
      final line = TransactionSplitLine(categoryId: 'c1', amount: '500');
      final json = line.toJson();
      expect(json['categoryId'], 'c1');
      expect(json['amount'], '500');
    });

    test('TransactionCreateWithSplits includes splits list', () {
      final req = TransactionCreateWithSplits(
        type: TransactionType.expense,
        accountId: 'a1',
        amount: '1500',
        destAmount: '1500',
        transactionTime: '1700000000000',
        timezoneUtcOffset: 0,
        comment: '',
        hideAmount: false,
        scheduledCreated: false,
        splits: [
          TransactionSplitLine(categoryId: 'c1', amount: '1000'),
          TransactionSplitLine(categoryId: 'c2', amount: '500'),
        ],
      );
      final json = req.toJson();
      expect(json['splits'], isA<List<dynamic>>());
      expect((json['splits'] as List).length, 2);
    });
  });

  group('CalendarOut JSON parsing', () {
    test('parses days map of date-string to TransactionOut list', () {
      final txJson = {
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
      };
      final json = {
        'days': {
          '2026-01-15': [txJson],
        },
      };
      final cal = CalendarOut.fromJson(json);
      expect(cal.days.containsKey('2026-01-15'), isTrue);
      expect(cal.days['2026-01-15'], hasLength(1));
      expect(cal.days['2026-01-15']!.first.amount, '100');
    });

    test('empty days map parses to empty map', () {
      final cal = CalendarOut.fromJson({'days': <String, dynamic>{}});
      expect(cal.days, isEmpty);
    });
  });

  group('TransactionMapPoint JSON parsing', () {
    test('parses backend snake_case category_name', () {
      final json = {
        'id': 'p1',
        'transactionTime': '1700000000000',
        'amount': '100',
        'comment': 'Coffee',
        'geoLongitude': 12.5,
        'geoLatitude': 41.9,
        'locationName': 'Rome',
        'type': 'expense',
        'category_name': 'Food',
      };
      final p = TransactionMapPoint.fromJson(json);
      expect(p.id, 'p1');
      expect(p.amount, '100');
      expect(p.comment, 'Coffee');
      expect(p.geoLongitude, 12.5);
      expect(p.geoLatitude, 41.9);
      expect(p.locationName, 'Rome');
      expect(p.type, TransactionType.expense);
      expect(p.categoryName, 'Food');
    });
  });

  group('DuplicateCheckOut JSON parsing', () {
    test('isDuplicate=true with existingTransactionId', () {
      final json = {'isDuplicate': true, 'existingTransactionId': 'tx9'};
      final out = DuplicateCheckOut.fromJson(json);
      expect(out.isDuplicate, true);
      expect(out.existingTransactionId, 'tx9');
    });

    test('isDuplicate=false with null existingTransactionId', () {
      final json = {'isDuplicate': false, 'existingTransactionId': null};
      final out = DuplicateCheckOut.fromJson(json);
      expect(out.isDuplicate, false);
      expect(out.existingTransactionId, isNull);
    });
  });

  group('SetLocationRequest JSON', () {
    test('serializes geo + locationName', () {
      final req = SetLocationRequest(
        geoLongitude: 12.5,
        geoLatitude: 41.9,
        locationName: 'Rome',
      );
      final json = req.toJson();
      expect(json['geoLongitude'], 12.5);
      expect(json['geoLatitude'], 41.9);
      expect(json['locationName'], 'Rome');
    });
  });

  group('BatchDeleteRequest JSON', () {
    test('serializes ids list', () {
      final req = BatchDeleteRequest(ids: ['t1', 't2', 't3']);
      expect(req.toJson()['ids'], ['t1', 't2', 't3']);
    });
  });

  group('PictureOut JSON parsing', () {
    test('parses full backend shape', () {
      final json = {
        'id': 'pic1',
        'transactionId': 'tx1',
        'groupId': 'g1',
        'storageBackend': 'local',
        'storagePath': '/srv/pic1.jpg',
        'originalFilename': 'receipt.jpg',
        'fileSize': '102400',
        'mimeType': 'image/jpeg',
        'deleted': false,
        'createdAt': '2026-01-01T00:00:00Z',
        'updatedAt': '2026-01-01T00:00:00Z',
      };
      final pic = PictureOut.fromJson(json);
      expect(pic.id, 'pic1');
      expect(pic.transactionId, 'tx1');
      expect(pic.groupId, 'g1');
      expect(pic.storageBackend, 'local');
      expect(pic.originalFilename, 'receipt.jpg');
      expect(pic.fileSize, '102400');
      expect(pic.mimeType, 'image/jpeg');
      expect(pic.deleted, false);
      expect(pic.createdAt, isNotNull);
    });
  });

  group('ReceiptResult JSON parsing (Phase 107 — MOD-10)', () {
    test('parses full backend shape', () {
      final json = {
        'amount': '1299',
        'currency': 'USD',
        'merchant': 'Coffee Shop',
        'date': '2026-05-17',
        'categoryHint': 'Food',
        'confidence': 0.87,
        'taxAmount': '120',
      };
      final r = ReceiptResult.fromJson(json);
      expect(r.amount, '1299');
      expect(r.currency, 'USD');
      expect(r.merchant, 'Coffee Shop');
      expect(r.date, '2026-05-17');
      expect(r.categoryHint, 'Food');
      expect(r.confidence, closeTo(0.87, 1e-9));
      expect(r.taxAmount, '120');
    });

    test('taxAmount is optional', () {
      final r = ReceiptResult.fromJson({
        'amount': '500',
        'currency': 'EUR',
        'merchant': 'X',
        'date': '2026-01-01',
        'categoryHint': '',
        'confidence': 0.5,
      });
      expect(r.taxAmount, isNull);
    });
  });

  group('TagOut + AssignTagsRequest JSON (Phase 102 dependency)', () {
    test('TagOut parses required fields', () {
      final json = {
        'id': 't1',
        'name': 'Groceries',
        'color': '#F44336',
        'displayOrder': 0,
        'hidden': false,
        'deleted': false,
        'createdAt': '2026-01-01T00:00:00Z',
        'updatedAt': '2026-01-01T00:00:00Z',
      };
      final tag = TagOut.fromJson(json);
      expect(tag.id, 't1');
      expect(tag.name, 'Groceries');
      expect(tag.color, '#F44336');
      expect(tag.tagGroupId, isNull);
    });

    test('AssignTagsRequest serializes tagIds list', () {
      final req = AssignTagsRequest(tagIds: ['t1', 't2']);
      expect(req.toJson()['tagIds'], ['t1', 't2']);
    });
  });

  group('TagGroup* JSON (Phase 103 — full model family)', () {
    test('TagGroupCreate serializes required name + displayOrder', () {
      final req = const TagGroupCreate(name: 'Trip', displayOrder: 2);
      final json = req.toJson();
      expect(json['name'], 'Trip');
      expect(json['displayOrder'], 2);
    });

    test('TagGroupUpdate serializes set fields + null for unset', () {
      const req = TagGroupUpdate(name: 'Travel', hidden: true);
      final json = req.toJson();
      expect(json['name'], 'Travel');
      expect(json['hidden'], true);
      // displayOrder is nullable + serialized as null when unset (default
      // freezed behavior; backend ignores null fields in PATCH).
      expect(json['displayOrder'], isNull);
    });

    test('TagGroupOut parses required + nullable DateTime fields', () {
      final json = {
        'id': 'g1',
        'name': 'Food',
        'displayOrder': 1,
        'hidden': false,
        'deleted': false,
        'createdAt': '2026-01-01T00:00:00Z',
        'updatedAt': '2026-01-02T00:00:00Z',
      };
      final g = TagGroupOut.fromJson(json);
      expect(g.id, 'g1');
      expect(g.name, 'Food');
      expect(g.displayOrder, 1);
      expect(g.hidden, false);
      expect(g.deleted, false);
      expect(g.createdAt, isNotNull);
      expect(g.updatedAt, isNotNull);
    });
  });

  group('TagCreate + TagUpdate JSON (Phase 103)', () {
    test('TagCreate serializes required fields + optional tagGroupId', () {
      const req = TagCreate(
        name: 'Coffee',
        color: '#795548',
        displayOrder: 3,
        tagGroupId: 'g1',
      );
      final json = req.toJson();
      expect(json['name'], 'Coffee');
      expect(json['color'], '#795548');
      expect(json['displayOrder'], 3);
      expect(json['tagGroupId'], 'g1');
    });

    test('TagUpdate partial — only set fields are non-null', () {
      const req = TagUpdate(color: '#000000', hidden: true);
      final json = req.toJson();
      expect(json['color'], '#000000');
      expect(json['hidden'], true);
      // Unset optional fields serialize as null (backend ignores null in PATCH).
      expect(json['name'], isNull);
      expect(json['displayOrder'], isNull);
      expect(json['tagGroupId'], isNull);
    });
  });

  group('ReorderItem + ReorderRequest JSON (Phase 103)', () {
    test('ReorderItem serializes id + displayOrder', () {
      const item = ReorderItem(id: 'g1', displayOrder: 0);
      final json = item.toJson();
      expect(json['id'], 'g1');
      expect(json['displayOrder'], 0);
    });

    test('ReorderRequest serializes items list', () {
      const req = ReorderRequest(
        items: [
          ReorderItem(id: 'g1', displayOrder: 1),
          ReorderItem(id: 'g2', displayOrder: 0),
        ],
      );
      final json = req.toJson();
      final items = (json['items'] as List)
          .map((e) => (e as ReorderItem).toJson())
          .toList();
      expect(items, hasLength(2));
      expect(items[0], {'id': 'g1', 'displayOrder': 1});
      expect(items[1], {'id': 'g2', 'displayOrder': 0});
    });

    test('empty ReorderRequest serializes empty items list', () {
      final json = const ReorderRequest().toJson();
      expect(json['items'], isA<List<dynamic>>());
      expect(json['items'], isEmpty);
    });
  });

  group('ScheduleType enum (Phase 103 — defined for Phase 104 templates)', () {
    test('every-n-days maps to everyNdays', () {
      expect(ScheduleType.everyNdays.name, 'everyNdays');
    });
  });

  group('Template* JSON (Phase 104 — backend OpenAPI alignment)', () {
    test('TemplateCreate serializes required backend fields', () {
      const req = TemplateCreate(
        name: 'Monthly Rent',
        scheduleType: ScheduleType.monthly,
        scheduleInterval: 1,
        scheduleNextTime: '1700000000000',
        transactionType: TransactionType.expense,
        amount: '120000',
      );
      final json = req.toJson();
      expect(json['name'], 'Monthly Rent');
      expect(json['scheduleType'], 'monthly');
      expect(json['scheduleInterval'], 1);
      expect(json['scheduleNextTime'], '1700000000000');
      expect(json['transactionType'], 'expense');
      expect(json['amount'], '120000');
    });

    test('TemplateUpdate serializes only set fields + null for unset', () {
      const req = TemplateUpdate(name: 'Renamed', autoExecute: true);
      final json = req.toJson();
      expect(json['name'], 'Renamed');
      expect(json['autoExecute'], true);
      // Unset optional fields serialize as null (backend ignores null in PUT).
      expect(json['scheduleType'], isNull);
      expect(json['scheduleInterval'], isNull);
      expect(json['amount'], isNull);
    });

    test('TemplateOut parses required + tagIds + lastPostedAt', () {
      final json = {
        'id': 'tpl1',
        'groupId': 'g1',
        'templateType': 'recurring',
        'name': 'Salary',
        'transactionType': 'income',
        'amount': '500000',
        'relatedAccountAmount': '0',
        'comment': 'Monthly salary',
        'scheduleType': 'monthly',
        'scheduleInterval': 1,
        'scheduleNextTime': '1700000000000',
        'lastPostedAt': '1699000000000',
        'autoExecute': false,
        'isActive': true,
        'scheduleDaysOfWeek': 'monday',
        'scheduleDayOfMonth': 1,
        'scheduleMonthAnchor': 1,
        'scheduleDayAnchor': 1,
        'scheduleTimezone': 'Europe/Berlin',
        'scheduleStartDate': 1700000000000,
        'scheduleEndDate': 0,
        'scheduleOccurrenceCount': 12,
        'tagIds': ['t1', 't2'],
        'createdAt': '2026-01-01T00:00:00Z',
        'updatedAt': '2026-02-01T00:00:00Z',
      };
      final tpl = TemplateOut.fromJson(json);
      expect(tpl.id, 'tpl1');
      expect(tpl.groupId, 'g1');
      expect(tpl.templateType, 'recurring');
      expect(tpl.name, 'Salary');
      expect(tpl.transactionType, TransactionType.income);
      expect(tpl.amount, '500000');
      expect(tpl.relatedAccountAmount, '0');
      expect(tpl.scheduleType, ScheduleType.monthly);
      expect(tpl.lastPostedAt, '1699000000000');
      expect(tpl.scheduleDayOfMonth, 1);
      expect(tpl.scheduleOccurrenceCount, 12);
      expect(tpl.tagIds, ['t1', 't2']);
      expect(tpl.isActive, true);
      expect(tpl.createdAt, isNotNull);
    });

    test('TemplateOut missing tagIds defaults to empty list', () {
      final json = {
        'id': 'tpl2',
        'groupId': 'g1',
        'templateType': 'recurring',
        'name': 'X',
        'transactionType': 'expense',
        'amount': '0',
        'relatedAccountAmount': '0',
        'comment': '',
        'scheduleType': 'daily',
        'scheduleInterval': 1,
        'scheduleNextTime': '0',
        'autoExecute': false,
        'isActive': true,
        'createdAt': '2026-01-01T00:00:00Z',
        'updatedAt': '2026-01-01T00:00:00Z',
      };
      final tpl = TemplateOut.fromJson(json);
      expect(tpl.tagIds, isEmpty);
    });
  });

  group('CategoryOut JSON parsing (kept shape)', () {
    test('parses required fields correctly', () {
      final json = {
        'id': 'c1',
        'name': 'Food',
        'color': '#F44336',
        'icon': 'restaurant_outlined',
      };
      final category = CategoryOut.fromJson(json);
      expect(category.id, 'c1');
      expect(category.name, 'Food');
      expect(category.color, '#F44336');
      expect(category.icon, 'restaurant_outlined');
      expect(category.parentId, isNull);
    });

    test('parentCategoryId set parses as non-null parentId', () {
      // Backend CategoryOutV2 uses camelCase `parentCategoryId`.
      final json = {
        'id': 'c2',
        'name': 'Fast Food',
        'parentCategoryId': 'c1',
        'color': '#F44336',
        'icon': 'fastfood_outlined',
      };
      final category = CategoryOut.fromJson(json);
      expect(category.parentId, 'c1');
    });

    test('missing transaction_count defaults to 0', () {
      final json = {
        'id': 'c3',
        'name': 'Transport',
        'color': '#2196F3',
        'icon': 'directions_car_outlined',
      };
      final category = CategoryOut.fromJson(json);
      expect(category.transactionCount, 0);
    });
  });

  group('ExchangeRate JSON (Phase 105, MOD-08)', () {
    test('ExchangeRateOut parses backend fields verbatim', () {
      final out = ExchangeRateOut.fromJson(<String, dynamic>{
        'from_currency': 'EUR',
        'to_currency': 'USD',
        'rate': '10800000000',
        'source_name': 'ECB',
        'fetched_at_ms': 1700000000000,
        'is_custom': false,
      });
      expect(out.fromCurrency, 'EUR');
      expect(out.toCurrency, 'USD');
      expect(out.rate, '10800000000');
      expect(out.sourceName, 'ECB');
      expect(out.fetchedAtMs, 1700000000000);
      expect(out.isCustom, false);
    });

    test('RateFetchResult parses required + nullable error', () {
      final ok = RateFetchResult.fromJson(<String, dynamic>{
        'source': 'ECB',
        'count': 5,
      });
      expect(ok.source, 'ECB');
      expect(ok.count, 5);
      expect(ok.error, isNull);

      final failed = RateFetchResult.fromJson(<String, dynamic>{
        'source': 'CBR',
        'count': 0,
        'error': '503 from upstream',
      });
      expect(failed.count, 0);
      expect(failed.error, '503 from upstream');
    });

    test('SetExchangeRateRequest serializes rate Int64String', () {
      const req = SetExchangeRateRequest(rate: '10800000000');
      expect(req.toJson(), <String, dynamic>{'rate': '10800000000'});
    });

    test('RateHistoryOut parses backend camelCase JSON', () {
      final out = RateHistoryOut.fromJson(<String, dynamic>{
        'id': 'h1',
        'rate': 10700000000,
        'sourceName': 'ECB',
        'fetchedAtMs': 1700000000000,
        'deltaPct': -0.5,
      });
      expect(out.id, 'h1');
      expect(out.rate, 10700000000);
      expect(out.sourceName, 'ECB');
      expect(out.fetchedAtMs, 1700000000000);
      expect(out.deltaPct, -0.5);
    });

    test('ExchangeRateHistoryQuery serializes range + pair', () {
      const q = ExchangeRateHistoryQuery(
        fromCurrency: 'EUR',
        toCurrency: 'USD',
        range: ExchangeRateHistoryRange.d7,
      );
      expect(q.fromCurrency, 'EUR');
      expect(q.toCurrency, 'USD');
      expect(q.range, ExchangeRateHistoryRange.d7);
      expect(q.range.wireValue, '7D');
    });
  });

  group('Statistics JSON (Phase 108 — MOD-11)', () {
    test('StatsQuery serialises start/end + filters', () {
      const q = StatsQuery(
        startTime: '1700000000000',
        endTime: '1730000000000',
        accountId: 'a1',
        categoryId: 'c1',
        tagIds: ['t1', 't2'],
        type: TransactionType.expense,
        granularity: StatsGranularity.monthly,
      );
      final params = q.toQueryParameters();
      expect(params['startTime'], '1700000000000');
      expect(params['endTime'], '1730000000000');
      expect(params['accountId'], 'a1');
      expect(params['categoryId'], 'c1');
      expect(params['tagIds'], ['t1', 't2']);
      expect(params['type'], 'expense');
      expect(params['granularity'], 'monthly');
    });

    test('StatsQuery omits empty optional fields', () {
      const q = StatsQuery(startTime: '0', endTime: '0');
      final params = q.toQueryParameters();
      expect(params.containsKey('accountId'), isFalse);
      expect(params.containsKey('categoryId'), isFalse);
      expect(params.containsKey('tagIds'), isFalse);
      expect(params.containsKey('type'), isFalse);
      expect(params.containsKey('granularity'), isFalse);
    });

    test('StatsQuery cacheKey differs on filter changes', () {
      const base = StatsQuery(startTime: '0', endTime: '1');
      const withAccount = StatsQuery(
        startTime: '0',
        endTime: '1',
        accountId: 'a1',
      );
      expect(base.cacheKey == withAccount.cacheKey, isFalse);
    });

    test('StatsGranularity wireValue round-trips', () {
      expect(StatsGranularity.daily.wireValue, 'daily');
      expect(StatsGranularity.weekly.wireValue, 'weekly');
      expect(StatsGranularity.monthly.wireValue, 'monthly');
    });

    test('CategoryStatRow parses required fields', () {
      final r = CategoryStatRow.fromJson(<String, dynamic>{
        'categoryId': 'c1',
        'categoryName': 'Food',
        'color': '#F44336',
        'amount': '1299',
        'currency': 'EUR',
      });
      expect(r.categoryId, 'c1');
      expect(r.categoryName, 'Food');
      expect(r.color, '#F44336');
      expect(r.amount, '1299');
      expect(r.currency, 'EUR');
      expect(r.displayAmount, closeTo(1299, 1e-6));
    });

    test('MonthlyTrendRow parses month + Int64 incomes', () {
      final r = MonthlyTrendRow.fromJson(<String, dynamic>{
        'month': '2026-01',
        'income': '500000',
        'expense': '300000',
      });
      expect(r.month, '2026-01');
      expect(r.income, '500000');
      expect(r.expense, '300000');
      expect(r.displayIncome, closeTo(500000, 1e-6));
      expect(r.displayExpense, closeTo(300000, 1e-6));
    });

    test('AssetTrendPoint parses date + accountId + balance', () {
      final r = AssetTrendPoint.fromJson(<String, dynamic>{
        'date': '2026-05-17',
        'accountId': 'acc1',
        'balance': '12345',
      });
      expect(r.date, '2026-05-17');
      expect(r.accountId, 'acc1');
      expect(r.balance, '12345');
      expect(r.displayBalance, closeTo(12345, 1e-6));
    });

    test('SankeyFlowRow parses source/target/value', () {
      final r = SankeyFlowRow.fromJson(<String, dynamic>{
        'source': 'Salary',
        'target': 'Rent',
        'value': '120000',
      });
      expect(r.source, 'Salary');
      expect(r.target, 'Rent');
      expect(r.value, '120000');
      expect(r.displayValue, closeTo(120000, 1e-6));
    });

    test('HeatmapDayRow parses date + count + amount', () {
      final r = HeatmapDayRow.fromJson(<String, dynamic>{
        'date': '2026-05-17',
        'count': 7,
        'amount': '5000',
      });
      expect(r.date, '2026-05-17');
      expect(r.count, 7);
      expect(r.amount, '5000');
      expect(r.displayAmount, closeTo(5000, 1e-6));
    });

    test('AmountsQueryRow parses all required + transactionCount', () {
      final r = AmountsQueryRow.fromJson(<String, dynamic>{
        'dimensionId': 'd1',
        'dimensionName': 'Food',
        'totalIncome': '1000',
        'totalExpense': '2000',
        'net': '-1000',
        'transactionCount': 12,
      });
      expect(r.dimensionId, 'd1');
      expect(r.dimensionName, 'Food');
      expect(r.totalIncome, '1000');
      expect(r.totalExpense, '2000');
      expect(r.net, '-1000');
      expect(r.transactionCount, 12);
      expect(r.displayIncome, closeTo(1000, 1e-6));
      expect(r.displayExpense, closeTo(2000, 1e-6));
      expect(r.displayNet, closeTo(-1000, 1e-6));
    });

    test('AmountsGroupBy wireValue round-trips', () {
      expect(AmountsGroupBy.account.wireValue, 'account');
      expect(AmountsGroupBy.category.wireValue, 'category');
      expect(AmountsGroupBy.tag.wireValue, 'tag');
    });

    test('TransactionType wireValue mapping', () {
      expect(TransactionType.expense.wireValue, 'expense');
      expect(TransactionType.income.wireValue, 'income');
      expect(TransactionType.transfer.wireValue, 'transfer');
      expect(TransactionType.modifyBalance.wireValue, 'modify_balance');
    });
  });

  group('Explorer JSON (Phase 109 — MOD-12)', () {
    test('ExplorerChartType wireValue round-trips', () {
      expect(ExplorerChartType.category.wireValue, 'category');
      expect(ExplorerChartType.trend.wireValue, 'trend');
      expect(ExplorerChartType.asset.wireValue, 'asset');
      expect(ExplorerChartType.sankey.wireValue, 'sankey');
      expect(ExplorerChartType.heatmap.wireValue, 'heatmap');
    });

    test('ExplorerSettings.encode → JSON-string round-trips via decode', () {
      const settings = ExplorerSettings(
        chartType: ExplorerChartType.category,
        description: 'Food breakdown',
        startTime: 1700000000000,
        endTime: 1730000000000,
        accountIds: ['a1'],
        categoryIds: ['c1'],
        tagIds: ['t1', 't2'],
        type: TransactionType.expense,
        isFavorite: true,
        isPinned: false,
        isShared: true,
        accountScope: ['a2'],
      );
      final encoded = settings.encode();
      // The wire field is a string, not an object.
      expect(encoded, isA<String>());
      final decoded = ExplorerSettings.decode(encoded);
      expect(decoded.chartType, ExplorerChartType.category);
      expect(decoded.description, 'Food breakdown');
      expect(decoded.startTime, 1700000000000);
      expect(decoded.endTime, 1730000000000);
      expect(decoded.accountIds, ['a1']);
      expect(decoded.categoryIds, ['c1']);
      expect(decoded.tagIds, ['t1', 't2']);
      expect(decoded.type, TransactionType.expense);
      expect(decoded.isFavorite, isTrue);
      expect(decoded.isPinned, isFalse);
      expect(decoded.isShared, isTrue);
      expect(decoded.accountScope, ['a2']);
    });

    test('ExplorerSettings encode uses snake-case wire keys for flags', () {
      const settings = ExplorerSettings(
        chartType: ExplorerChartType.trend,
        isFavorite: true,
        isPinned: true,
      );
      final encoded = settings.encode();
      expect(encoded, contains('"favorite":true'));
      expect(encoded, contains('"pinned":true'));
      expect(encoded, isNot(contains('isFavorite')));
    });

    test('ExplorerCreate serialises name + settingsJson + displayOrder', () {
      const c = ExplorerCreate(
        name: 'Q1 Food',
        settingsJson: '{"chartType":"category"}',
        displayOrder: 1,
      );
      final j = c.toJson();
      expect(j['name'], 'Q1 Food');
      expect(j['settingsJson'], '{"chartType":"category"}');
      expect(j['displayOrder'], 1);
    });

    test('ExplorerUpdate serializes only set fields + null for unset', () {
      const u = ExplorerUpdate(name: 'Renamed');
      final j = u.toJson();
      expect(j['name'], 'Renamed');
      // Unset optional fields serialize as null (backend ignores null in PUT).
      expect(j['settingsJson'], isNull);
      expect(j['displayOrder'], isNull);
    });

    test(
      'ExplorerOut parses id/name/settingsJson/displayOrder + timestamps',
      () {
        final r = ExplorerOut.fromJson(<String, dynamic>{
          'id': 'exp-1',
          'name': 'Q1 Food',
          'settingsJson': '{"chartType":"category"}',
          'displayOrder': 2,
          'createdAt': '2026-01-01T00:00:00Z',
          'updatedAt': '2026-02-01T00:00:00Z',
        });
        expect(r.id, 'exp-1');
        expect(r.name, 'Q1 Food');
        expect(r.settingsJson, '{"chartType":"category"}');
        expect(r.displayOrder, 2);
        expect(r.createdAt, isA<DateTime>());
        expect(r.updatedAt, isA<DateTime>());
      },
    );

    test('ExplorerOut.decodedSettings returns ExplorerSettings', () {
      final r = ExplorerOut.fromJson(<String, dynamic>{
        'id': 'exp-2',
        'name': 'Trend',
        'settingsJson': '{"chartType":"trend","startTime":100}',
        'displayOrder': 0,
      });
      final s = r.decodedSettings;
      expect(s.chartType, ExplorerChartType.trend);
      expect(s.startTime, 100);
    });

    test('ExplorerOut tolerates null/empty createdAt + updatedAt', () {
      final r = ExplorerOut.fromJson(<String, dynamic>{
        'id': 'exp-3',
        'name': 'X',
        'settingsJson': '{}',
        'displayOrder': 0,
        'createdAt': null,
        'updatedAt': null,
      });
      expect(r.createdAt, isNull);
      expect(r.updatedAt, isNull);
    });
  });

  group('RepeatCycle enum (Phase 110 — MOD-13)', () {
    test('wireValue round-trips all 5 cases', () {
      expect(RepeatCycle.none.wireValue, 'none');
      expect(RepeatCycle.weekly.wireValue, 'weekly');
      expect(RepeatCycle.monthly.wireValue, 'monthly');
      expect(RepeatCycle.quarterly.wireValue, 'quarterly');
      expect(RepeatCycle.yearly.wireValue, 'yearly');
    });
  });

  group(
    'BudgetCreate / BudgetUpdate / BudgetOut JSON (Phase 110 — MOD-13)',
    () {
      test('BudgetCreate serializes all required + optional fields', () {
        const c = BudgetCreate(
          name: 'Groceries',
          amount: 250.0,
          currency: 'EUR',
          periodStart: '2026-01-01',
          periodEnd: '2026-01-31',
          repeatCycle: RepeatCycle.monthly,
          rollover: false,
          categoryId: 'cat-1',
          walletId: 'acc-1',
        );
        final j = c.toJson();
        expect(j['name'], 'Groceries');
        expect(j['amount'], 250.0);
        expect(j['currency'], 'EUR');
        expect(j['periodStart'], '2026-01-01');
        expect(j['periodEnd'], '2026-01-31');
        expect(j['repeatCycle'], 'monthly');
        expect(j['rollover'], false);
        expect(j['categoryId'], 'cat-1');
        expect(j['walletId'], 'acc-1');
      });

      test('BudgetUpdate emits null for unset optional fields', () {
        const u = BudgetUpdate(name: 'Renamed', amount: 300.0);
        final j = u.toJson();
        expect(j['name'], 'Renamed');
        expect(j['amount'], 300.0);
        expect(j['currency'], isNull);
        expect(j['periodStart'], isNull);
        expect(j['periodEnd'], isNull);
        expect(j['repeatCycle'], isNull);
        expect(j['rollover'], isNull);
        expect(j['categoryId'], isNull);
        expect(j['walletId'], isNull);
      });

      test(
        'BudgetOut parses full backend shape including nullable categoryId',
        () {
          final r = BudgetOut.fromJson(<String, dynamic>{
            'id': 'b1',
            'groupId': 'g1',
            'name': 'Groceries',
            'amount': 250.0,
            'currency': 'EUR',
            'periodStart': '2026-01-01',
            'periodEnd': '2026-01-31',
            'repeatCycle': 'monthly',
            'rollover': false,
            'categoryId': 'cat-1',
            'walletId': null,
            'createdAt': '2026-01-01T00:00:00Z',
            'updatedAt': '2026-02-01T00:00:00Z',
          });
          expect(r.id, 'b1');
          expect(r.groupId, 'g1');
          expect(r.name, 'Groceries');
          expect(r.amount, 250.0);
          expect(r.currency, 'EUR');
          expect(r.periodStart, '2026-01-01');
          expect(r.periodEnd, '2026-01-31');
          expect(r.repeatCycle, RepeatCycle.monthly);
          expect(r.rollover, false);
          expect(r.categoryId, 'cat-1');
          expect(r.walletId, isNull);
          expect(r.createdAt, isA<DateTime>());
          expect(r.updatedAt, isA<DateTime>());
        },
      );

      test('BudgetProgressOut parses Int64String fields + percent', () {
        final p = BudgetProgressOut.fromJson(<String, dynamic>{
          'spent': '12500',
          'limit': '25000',
          'percent': 50.0,
          'remaining': '12500',
          'currency': 'EUR',
          'periodStart': '1704067200000',
          'periodEnd': '1706745600000',
        });
        expect(p.spent, '12500');
        expect(p.limit, '25000');
        expect(p.percent, 50.0);
        expect(p.remaining, '12500');
        expect(p.currency, 'EUR');
        expect(p.displaySpent, closeTo(12500.0, 1e-9));
        expect(p.displayLimit, closeTo(25000.0, 1e-9));
        expect(p.displayRemaining, closeTo(12500.0, 1e-9));
      });
    },
  );
}

/// Builds a minimal TransactionOut JSON for tests. Pass `extra` to override
/// or add fields; pass `status` to override status; pass `type` to override type.
Map<String, dynamic> _minimalTransactionOut({
  String type = 'expense',
  String status = 'cleared',
  Map<String, dynamic> extra = const <String, dynamic>{},
}) {
  return <String, dynamic>{
    'id': 'tx1',
    'type': type,
    'accountId': 'a1',
    'amount': '100',
    'destAmount': '100',
    'transactionTime': '1700000000000',
    'timezoneUtcOffset': 0,
    'comment': '',
    'hideAmount': false,
    'scheduledCreated': false,
    'merchant': '',
    'status': status,
    'exchangeRate': '1',
    'referenceId': null,
    'tags': <Map<String, dynamic>>[],
    'createdAt': '2026-01-01T00:00:00Z',
    'updatedAt': '2026-01-01T00:00:00Z',
    ...extra,
  };
}
