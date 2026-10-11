// Repository contract tests for WardrobePlanningRepository (looks, rules,
// sets, calendar/plans, reports).

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/interceptors/group_header_interceptor.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';

class _CapturedRequest {
  const _CapturedRequest({
    required this.path,
    required this.method,
    required this.headers,
    required this.queryParameters,
    this.body,
  });

  final String path;
  final String method;
  final Map<String, dynamic> headers;
  final Map<String, dynamic> queryParameters;
  final Object? body;
}

class _RecordingAdapter implements HttpClientAdapter {
  _CapturedRequest? lastRequest;
  int statusCode = 200;
  Object? responseData;
  DioException? throwError;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = _CapturedRequest(
      path: options.path,
      method: options.method,
      headers: Map<String, dynamic>.from(options.headers),
      queryParameters: Map<String, dynamic>.from(options.queryParameters),
      body: options.data,
    );

    if (throwError != null) {
      throw throwError!;
    }

    final payload = responseData == null ? '' : jsonEncode(responseData);

    return ResponseBody.fromString(
      payload,
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

DioException _errorResponse(String path, int statusCode, Object? data) {
  final options = RequestOptions(path: path);
  return DioException(
    requestOptions: options,
    response: Response(
      requestOptions: options,
      statusCode: statusCode,
      data: data,
    ),
    type: DioExceptionType.badResponse,
  );
}

void main() {
  late Dio dio;
  late _RecordingAdapter adapter;
  late WardrobePlanningRepository repository;

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    dio.interceptors.add(
      GroupHeaderInterceptor(readGroupId: () => 'group-123'),
    );
    repository = WardrobePlanningRepository(dio);
  });

  group('Looks', () {
    test(
      'createLook posts to /looks and decodes lowercase SaveResult keys',
      () async {
        adapter.statusCode = 201;
        adapter.responseData = {
          'look': {'id': 'look-1'},
          'items': [
            {
              'item_id': 'item-1',
              'role': 'top',
              'position': 0,
              'required': true,
            },
          ],
          'warnings': [],
          'blocks': [],
        };

        final result = await repository.createLook(
          const WardrobeLookWriteRequest(name: 'Casual Friday'),
        );

        expect(adapter.lastRequest?.method, 'POST');
        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/looks');
        expect(adapter.lastRequest?.headers['X-Group-Id'], 'group-123');
        expect(result.items.single.isRequired, isTrue);
        expect(result.items.single.role, 'top');
      },
    );

    test(
      'createLook sends `required` on the wire even though the Dart field '
      'is named isRequired (avoids the `required` keyword collision)',
      () async {
        adapter.responseData = {
          'look': null,
          'items': [],
          'warnings': [],
          'blocks': [],
        };

        await repository.createLook(
          const WardrobeLookWriteRequest(
            name: 'Casual Friday',
            items: [WardrobeLookItemInput(itemId: 'item-1', isRequired: true)],
          ),
        );

        final body = adapter.lastRequest?.body as Map<String, dynamic>;
        final items = body['items'] as List;
        expect((items.single as Map)['required'], true);
        expect((items.single as Map).containsKey('is_required'), isFalse);
      },
    );

    test('createLook blocked-by-rule 422 throws WardrobeLookBlockedException '
        'with PascalCase Finding fields parsed (looks.md blocker)', () async {
      adapter.throwError = _errorResponse('/api/v1/wardrobe/looks', 422, {
        'error': 'would_be_blocked',
        'message': 'save blocked by rule; pass force_save=true to override',
        'blocks': [
          {
            'severity': 'block',
            'rule_id': 'rule-1',
            'subject_summary': 'summary',
            'explanation': 'explanation',
            'forced': false,
          },
        ],
      });

      try {
        await repository.createLook(
          const WardrobeLookWriteRequest(name: 'Casual Friday'),
        );
        fail('expected WardrobeLookBlockedException');
      } on WardrobeLookBlockedException catch (e) {
        expect(e.blocks.single.severity, 'block');
        expect(e.blocks.single.ruleId, 'rule-1');
        expect(e.blocks.single.forced, isFalse);
      }
    });

    test(
      'a generic look-write 422 still maps to a plain ValidationException',
      () async {
        adapter.throwError = _errorResponse('/api/v1/wardrobe/looks', 422, {
          'error': 'looksvc: look name required',
        });

        await expectLater(
          repository.createLook(const WardrobeLookWriteRequest(name: '')),
          throwsA(isA<ValidationException>()),
        );
      },
    );

    test(
      'fetchLooks decodes the {"looks": [...]} envelope as raw rows',
      () async {
        adapter.responseData = {
          'looks': [
            {'id': 'look-1', 'name': 'Casual Friday'},
          ],
        };

        final result = await repository.fetchLooks();

        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/looks');
        expect(result.looks.single['id'], 'look-1');
      },
    );

    test(
      'fetchLook decodes PascalCase Look/Items keys (looks.md blocker)',
      () async {
        adapter.responseData = {
          'Look': {'id': 'look-1', 'name': 'Casual Friday'},
          'Items': [
            {
              'item_id': 'item-1',
              'role': 'top',
              'position': 0,
              'required': false,
            },
          ],
        };

        final detail = await repository.fetchLook('look-1');

        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/looks/look-1');
        expect(detail.look, isA<Map>());
        expect((detail.look as Map)['id'], 'look-1');
        expect(detail.items.single.itemId, 'item-1');
      },
    );

    test(
      'deleteLook decodes a 200 body, not a 204 (unlike Items/Media)',
      () async {
        adapter.responseData = {'deleted': true, 'id': 'look-1'};
        final result = await repository.deleteLook('look-1');
        expect(adapter.lastRequest?.method, 'DELETE');
        expect(result.deleted, isTrue);
      },
    );

    test(
      'cloneLook decodes PascalCase NewLookID/Items keys (looks.md blocker)',
      () async {
        adapter.statusCode = 201;
        adapter.responseData = {
          'NewLookID': 'look-2',
          'Items': [
            {
              'item_id': 'item-1',
              'role': 'top',
              'position': 0,
              'required': false,
            },
          ],
        };

        final result = await repository.cloneLook('look-1');

        expect(
          adapter.lastRequest?.path,
          '/api/v1/wardrobe/looks/look-1/clone',
        );
        expect(result.newLookId, 'look-2');
      },
    );

    test('swapLookItem puts to /looks/{id}/items/{itemID}', () async {
      adapter.responseData = {
        'swapped': true,
        'look_id': 'look-1',
        'old_item_id': 'item-1',
        'new_item_id': 'item-2',
      };

      await repository.swapLookItem(
        'look-1',
        'item-1',
        const WardrobeLookItemInput(itemId: 'item-2'),
      );

      expect(adapter.lastRequest?.method, 'PUT');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/looks/look-1/items/item-1',
      );
    });

    test(
      'swapLookItem "item not in look" surfaces as 422, not 404 (looks.md)',
      () async {
        adapter.throwError = _errorResponse(
          '/api/v1/wardrobe/looks/look-1/items/missing',
          422,
          {'error': 'looksvc: old look item not found'},
        );

        await expectLater(
          repository.swapLookItem(
            'look-1',
            'missing',
            const WardrobeLookItemInput(itemId: 'item-2'),
          ),
          throwsA(isA<ValidationException>()),
        );
      },
    );

    test('removeLookItem calls DELETE on /looks/{id}/items/{itemID}', () async {
      adapter.responseData = {
        'removed': true,
        'look_id': 'look-1',
        'item_id': 'item-1',
      };

      await repository.removeLookItem('look-1', 'item-1');

      expect(adapter.lastRequest?.method, 'DELETE');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/looks/look-1/items/item-1',
      );
    });
  });

  group('Rules', () {
    test(
      'createRule posts to /rules with British "colour" spelling preserved',
      () async {
        adapter.statusCode = 201;
        adapter.responseData = {
          'id': 'rule-1',
          'group_id': 'g',
          'kind': 'clashes_with',
          'subject_kind': 'colour',
          'subject_value': 'red',
          'target_kind': 'colour',
          'target_value': 'orange',
          'severity': 'warning',
          'reason': 'clash',
          'enabled': true,
        };

        final rule = await repository.createRule(
          const WardrobeRuleWriteRequest(
            kind: 'clashes_with',
            subjectKind: 'colour',
            subjectValue: 'red',
            targetKind: 'colour',
            targetValue: 'orange',
            severity: 'warning',
            reason: 'clash',
          ),
        );

        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/rules');
        expect(rule.subjectKind, 'colour');
        expect((adapter.lastRequest?.body as Map)['subject_kind'], 'colour');
      },
    );

    test('fetchRules decodes {"rules": [...]}', () async {
      adapter.responseData = {'rules': []};
      await repository.fetchRules();
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/rules');
    });

    test('updateRule puts to /rules/{id}', () async {
      adapter.responseData = {
        'id': 'rule-1',
        'group_id': 'g',
        'kind': 'excludes',
        'subject_kind': 'category',
        'subject_value': 'formal',
        'target_kind': 'category',
        'target_value': 'activewear',
        'severity': 'block',
        'reason': 'r',
        'enabled': true,
      };

      await repository.updateRule(
        'rule-1',
        const WardrobeRuleWriteRequest(
          kind: 'excludes',
          subjectKind: 'category',
          subjectValue: 'formal',
          targetKind: 'category',
          targetValue: 'activewear',
          severity: 'block',
          reason: 'r',
        ),
      );

      expect(adapter.lastRequest?.method, 'PUT');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/rules/rule-1');
    });

    test(
      'updateRule 404 for a genuinely missing rule (correctly mapped)',
      () async {
        adapter.throwError = _errorResponse(
          '/api/v1/wardrobe/rules/missing',
          404,
          {'error': 'rulesvc: rule not found'},
        );

        await expectLater(
          repository.updateRule(
            'missing',
            const WardrobeRuleWriteRequest(
              kind: 'excludes',
              subjectKind: 'category',
              subjectValue: 'formal',
              targetKind: 'category',
              targetValue: 'activewear',
              severity: 'block',
              reason: 'r',
            ),
          ),
          throwsA(isA<NotFoundException>()),
        );
      },
    );

    test('deleteRule calls DELETE', () async {
      adapter.responseData = {'deleted': true, 'id': 'rule-1'};
      await repository.deleteRule('rule-1');
      expect(adapter.lastRequest?.method, 'DELETE');
    });

    test('fetchRulesForItem hits GET /items/{id}/rules', () async {
      adapter.responseData = {'rules': []};
      await repository.fetchRulesForItem('item-1');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/items/item-1/rules');
    });
  });

  group('Sets — non-functional stub (typed transport only)', () {
    test('fetchSets always decodes an empty list + note', () async {
      adapter.responseData = {
        'sets': [],
        'note':
            'Set list reads from host Items.parent_item_id; landing in a host-side follow-up',
      };

      final result = await repository.fetchSets();

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/sets');
      expect(result.sets, isEmpty);
      expect(result.note, isNotNull);
    });

    test('moveSet decodes the fake 202 accept body', () async {
      adapter.statusCode = 202;
      adapter.responseData = {
        'accepted': true,
        'parent_id': 'item-1',
        'pending_host': 'locationsvc.MoveItem fan-out lands via host follow-up',
      };

      final result = await repository.moveSet('item-1');

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/sets/item-1/move');
      expect(result.accepted, isTrue);
    });

    test('wearSet decodes the fake 202 accept body', () async {
      adapter.statusCode = 202;
      adapter.responseData = {
        'accepted': true,
        'parent_id': 'item-1',
        'pending_host': 'wearsvc.LogWear fan-out lands via host follow-up',
      };

      final result = await repository.wearSet('item-1');

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/sets/item-1/wear');
      expect(result.accepted, isTrue);
    });
  });

  group('Calendar / plans', () {
    test('fetchMonth sends the month query param only when provided', () async {
      adapter.responseData = {
        'month': '2026-08',
        'coverage': {'logged_fraction': 0.83},
        'days': [],
      };

      await repository.fetchMonth();
      expect(adapter.lastRequest?.queryParameters, isEmpty);

      await repository.fetchMonth(month: '2026-08');
      expect(adapter.lastRequest?.queryParameters, {'month': '2026-08'});
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/calendar');
    });

    test(
      'fetchMonth decodes date-only day cells alongside RFC3339 plan timestamps',
      () async {
        adapter.responseData = {
          'month': '2026-08',
          'coverage': {'logged_fraction': 0.5},
          'days': [
            {
              'date': '2026-08-04',
              'plans': [
                {
                  'id': 'plan-1',
                  'look_id': 'look-1',
                  'created_at': '2026-07-20T10:00:00Z',
                },
              ],
              'actuals': [],
              'plan_states': [
                {'plan_id': 'plan-1', 'state': 'matched'},
              ],
            },
          ],
        };

        final result = await repository.fetchMonth(month: '2026-08');

        expect(result.days.single.date, DateTime(2026, 8, 4));
        expect(
          result.days.single.plans.single.createdAt,
          DateTime.parse('2026-07-20T10:00:00Z'),
        );
        expect(result.days.single.planStates.single.state, 'matched');
      },
    );

    test('plan_states with an empty state string decode to "" (future / '
        'not-yet-evaluated), never coerced to "not_logged"', () async {
      adapter.responseData = {
        'month': '2026-08',
        'coverage': {'logged_fraction': 0.5},
        'days': [
          {
            'date': '2026-08-20',
            'plans': [],
            'actuals': [],
            'plan_states': [
              {'plan_id': 'plan-2', 'state': ''},
            ],
          },
        ],
      };

      final result = await repository.fetchMonth(month: '2026-08');

      expect(result.days.single.planStates.single.state, '');
      expect(result.days.single.planStates.single.state, isNot('not_logged'));
    });

    test('createPlan posts date-only plannedOn', () async {
      adapter.statusCode = 201;
      adapter.responseData = {
        'id': 'plan-1',
        'look_id': 'look-1',
        'created_at': '2026-07-20T10:00:00Z',
      };

      await repository.createPlan(
        WardrobePlanCreateRequest(
          lookId: 'look-1',
          plannedOn: DateTime(2026, 8, 4),
        ),
      );

      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/plans');
      expect((adapter.lastRequest?.body as Map)['planned_on'], '2026-08-04');
    });

    test('updatePlan puts to /plans/{id}', () async {
      adapter.responseData = {
        'id': 'plan-1',
        'look_id': 'look-1',
        'created_at': '2026-07-20T10:00:00Z',
      };

      await repository.updatePlan(
        'plan-1',
        const WardrobePlanUpdateRequest(note: 'ignored server-side'),
      );

      expect(adapter.lastRequest?.method, 'PUT');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/plans/plan-1');
    });

    test(
      'deletePlan calls DELETE (genuine hard delete, unlike most Wardrobe deletes)',
      () async {
        adapter.responseData = {'deleted': true, 'id': 'plan-1'};
        await repository.deletePlan('plan-1');
        expect(adapter.lastRequest?.method, 'DELETE');
        expect(adapter.lastRequest?.path, '/api/v1/wardrobe/plans/plan-1');
      },
    );
  });

  group('Reports', () {
    test('fetchReport hits GET /reports/{verb}', () async {
      adapter.responseData = {
        'verb': 'sell',
        'coverage': {'logged_fraction': 0.84},
        'candidates': [
          {
            'item_id': 'item-1',
            'name': 'Wool Overcoat',
            'reason': 'stale',
            'days_owned': 412,
            'wears': 3,
            'cost_per_wear_minor': 2840,
          },
        ],
      };

      final report = await repository.fetchReport('sell');

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/reports/sell');
      expect(report.verb, 'sell');
      expect(report.candidates.single.costPerWearMinor, 2840);
    });

    test('a never-worn candidate has no costPerWearMinor/metric, not zero '
        '(reports.md omitempty distinction)', () async {
      adapter.responseData = {
        'verb': 'sell',
        'coverage': {'logged_fraction': 0.1},
        'candidates': [
          {
            'item_id': 'item-2',
            'name': 'Unworn Coat',
            'reason': 'never worn',
            'days_owned': 90,
            'wears': 0,
          },
        ],
      };

      final report = await repository.fetchReport('sell');

      expect(report.candidates.single.costPerWearMinor, isNull);
      expect(report.candidates.single.metric, isNull);
    });

    test('an unknown verb 400 maps to ValidationException', () async {
      adapter.throwError = _errorResponse(
        '/api/v1/wardrobe/reports/bogus',
        400,
        {'error': 'unknown report verb: bogus'},
      );

      await expectLater(
        repository.fetchReport('bogus'),
        throwsA(isA<ValidationException>()),
      );
    });
  });
}
