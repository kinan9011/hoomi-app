import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/expenses_api_paths.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_v23_models.dart';

/// TDD RED baseline for v2.3 backend alignment (Phases 22 / 23 / 24).
///
/// Each test exercises a single repository method against a mocked Dio
/// adapter. While Phase 0 (TDD RED) is the only executed phase, these tests
/// fail with `UnimplementedError` — proving the surface compiles and the
/// expected wire shape is captured. Phases 1-4 will replace each
/// `throw UnimplementedError(...)` with the real Dio call; the test then
/// flips from RED to GREEN.
void main() {
  late MockAdapter adapter;
  late ExpensesRepository repo;

  setUp(() {
    adapter = MockAdapter();
    final dio = Dio(BaseOptions(baseUrl: 'https://test.local'))
      ..httpClientAdapter = adapter;
    repo = ExpensesRepository(dio);
  });

  group('Phase 22 — async imports (v2.3 §2)', () {
    test(
      'enqueueImport POSTs multipart /import and reads {job_id} (202)',
      () async {
        adapter.onPostMultipartJson = (_) => {'job_id': 'job-abc'};
        final tmp = await _writeTempCsv('enqueue');
        final out = await repo.enqueueImport(
          filePath: tmp.path,
          format: 'csv-default',
          accountId: 'acc-1',
          notes: 'trial',
        );
        expect(out.jobId, 'job-abc');
        expect(adapter.lastPost, ExpensesApiPaths.importEnqueue);
        expect(adapter.lastPostWasMultipart, isTrue);
      },
    );

    test('fetchImportJob GETs /import/jobs/{id}', () async {
      adapter.onGet = (_) => {
        'job_id': 'job-abc',
        'job_type': 'import.transactions',
        'status': 'processing',
        'retry_count': 0,
        'error_message': '',
        'rows_processed': 10,
        'total_rows': 100,
        'inserted': 8,
        'skipped': 1,
        'failed': 1,
        'created_at_ms': 1753603200000,
        'updated_at_ms': 1753603209500,
      };
      final job = await repo.fetchImportJob('job-abc');
      expect(job.jobId, 'job-abc');
      expect(job.status, 'processing');
      expect(job.rowsProcessed, 10);
      expect(adapter.lastGet, '/api/v1/expenses/import/jobs/job-abc');
    });

    test('retryImportJob POSTs /import/jobs/{id}/retry', () async {
      adapter.onPost = (_, _) => {
        'job_id': 'job-abc',
        'job_type': 'import.transactions',
        'status': 'pending',
        'retry_count': 0,
        'error_message': '',
        'rows_processed': 0,
        'total_rows': 100,
        'inserted': 0,
        'skipped': 0,
        'failed': 0,
        'created_at_ms': 0,
        'updated_at_ms': 0,
      };
      final job = await repo.retryImportJob('job-abc');
      expect(job.status, 'pending');
      expect(adapter.lastPost, '/api/v1/expenses/import/jobs/job-abc/retry');
    });
  });

  group('Phase 23 — merchant clustering (v2.3 §3)', () {
    test('fetchClusters GETs /clusters with status filter', () async {
      adapter.onGet = (_) => [
        {
          'id': 'cl-1',
          'batch_id': 'b-1',
          'canonical_name': 'Starbucks',
          'member_count': 4,
          'transaction_count': 17,
          'sample_merchants': ['STARBUCKS #1234', 'STARBUCKS #5678'],
          'status': 'pending',
          'created_at': '2026-07-27T10:15:00Z',
          'updated_at': '2026-07-27T10:15:00Z',
        },
      ];
      final clusters = await repo.fetchClusters(status: 'pending');
      expect(clusters, hasLength(1));
      expect(clusters.first.canonicalName, 'Starbucks');
      expect(clusters.first.sampleMerchants, hasLength(2));
      expect(adapter.lastGet, '/api/v1/expenses/clusters');
      expect(adapter.lastGetQuery, {'status': 'pending'});
    });

    test(
      'acceptCluster POSTs /clusters/{id}/accept with canonical_name',
      () async {
        adapter.onPost = (_, body) => {
          'id': 'cl-1',
          'batch_id': 'b-1',
          'canonical_name': body?['canonical_name'] ?? 'Starbucks',
          'member_count': 4,
          'transaction_count': 17,
          'sample_merchants': [],
          'status': 'accepted',
          'created_at': '2026-07-27T10:15:00Z',
          'updated_at': '2026-07-27T10:15:00Z',
        };
        final out = await repo.acceptCluster(
          'cl-1',
          const ClusterAcceptRequest(
            canonicalName: 'Starbucks',
            categoryId: 'cat-1',
          ),
        );
        expect(out.status, 'accepted');
        expect(adapter.lastPost, '/api/v1/expenses/clusters/cl-1/accept');
        expect(adapter.lastPostBody?['canonical_name'], 'Starbucks');
        expect(adapter.lastPostBody?['category_id'], 'cat-1');
      },
    );

    test('rejectCluster POSTs /clusters/{id}/reject', () async {
      adapter.onPost = (_, _) => {
        'id': 'cl-1',
        'batch_id': 'b-1',
        'canonical_name': 'Starbucks',
        'member_count': 4,
        'transaction_count': 17,
        'sample_merchants': [],
        'status': 'rejected',
        'created_at': '2026-07-27T10:15:00Z',
        'updated_at': '2026-07-27T10:15:00Z',
      };
      final out = await repo.rejectCluster('cl-1');
      expect(out.status, 'rejected');
      expect(adapter.lastPost, '/api/v1/expenses/clusters/cl-1/reject');
    });

    test(
      'fetchNormalizationRules GETs /clusters/rules with active filter',
      () async {
        adapter.onGet = (_) => [
          {
            'id': 'r-1',
            'batch_id': 'b-1',
            'cluster_id': 'cl-1',
            'pattern': ['STARBUCKS #1234', 'STARBUCKS #5678'],
            'replacement': 'Starbucks',
            'target_field': 'merchant',
            'category_id': 'cat-1',
            'status': 'active',
            'active': true,
            'created_at': '2026-07-27T10:20:00Z',
            'updated_at': '2026-07-27T10:20:00Z',
          },
        ];
        final rules = await repo.fetchNormalizationRules(active: true);
        expect(rules, hasLength(1));
        expect(rules.first.replacement, 'Starbucks');
        expect(rules.first.active, isTrue);
        expect(adapter.lastGet, '/api/v1/expenses/clusters/rules');
        expect(adapter.lastGetQuery, {'active': 'true'});
      },
    );
  });

  group('Phase 24 — envelope budgeting (v2.3 §4)', () {
    test('fetchEnvelopes GETs /envelopes with status filter', () async {
      adapter.onGet = (_) => [
        {
          'id': 'env-1',
          'groupId': 'g-1',
          'name': 'Vacation',
          'kind': 'expense',
          'targetAmount': '200000',
          'currency': 'EUR',
          'fundingAccountId': 'acc-1',
          'currentBalance': '60000',
          'dueDate': '2026-07-01',
          'status': 'active',
          'cadence': 'monthly',
          'amountPerOccurrence': '20000',
          'startDate': '2026-07-01',
          'rolloverSurplus': true,
          'rolloverBalance': '0',
          'notes': '',
          'createdAt': '2026-06-10T08:00:00Z',
          'updatedAt': '2026-06-10T08:00:00Z',
        },
      ];
      final envs = await repo.fetchEnvelopes(status: 'active');
      expect(envs, hasLength(1));
      expect(envs.first.kind, 'expense');
      expect(envs.first.cadence, 'monthly');
      expect(adapter.lastGet, '/api/v1/expenses/envelopes');
      expect(adapter.lastGetQuery, {'status': 'active'});
    });

    test('createEnvelope POSTs /envelopes with full body', () async {
      adapter.onPost = (_, body) => {
        'id': 'env-2',
        'groupId': 'g-1',
        'name': body?['name'],
        'kind': body?['kind'],
        'targetAmount': body?['targetAmount'],
        'currency': body?['currency'],
        'fundingAccountId': body?['fundingAccountId'],
        'currentBalance': '0',
        'dueDate': body?['dueDate'],
        'status': 'active',
        'cadence': body?['cadence'],
        'amountPerOccurrence': body?['amountPerOccurrence'],
        'startDate': body?['startDate'],
        'rolloverSurplus': body?['rolloverSurplus'] ?? false,
        'rolloverBalance': '0',
        'notes': body?['notes'] ?? '',
        'createdAt': '2026-07-28T00:00:00Z',
        'updatedAt': '2026-07-28T00:00:00Z',
      };
      final out = await repo.createEnvelope(
        EnvelopeCreate(
          name: 'Vacation',
          kind: 'expense',
          targetAmount: '200000',
          currency: 'EUR',
          fundingAccountId: 'acc-1',
          dueDate: DateTime.utc(2026, 7, 1),
          cadence: 'monthly',
          amountPerOccurrence: '20000',
          startDate: DateTime.utc(2026, 6, 1),
          rolloverSurplus: true,
          notes: 'Summer trip',
        ),
      );
      expect(out.id, 'env-2');
      expect(out.status, 'active');
      expect(adapter.lastPost, '/api/v1/expenses/envelopes');
    });

    test('fetchEnvelope GETs /envelopes/{id}', () async {
      adapter.onGet = (_) => {
        'id': 'env-1',
        'groupId': 'g-1',
        'name': 'Vacation',
        'kind': 'expense',
        'targetAmount': '200000',
        'currency': 'EUR',
        'fundingAccountId': 'acc-1',
        'currentBalance': '60000',
        'dueDate': '2026-07-01',
        'status': 'active',
        'cadence': 'monthly',
        'amountPerOccurrence': '20000',
        'startDate': '2026-07-01',
        'rolloverSurplus': true,
        'rolloverBalance': '0',
        'notes': '',
        'createdAt': '2026-06-10T08:00:00Z',
        'updatedAt': '2026-06-10T08:00:00Z',
      };
      final env = await repo.fetchEnvelope('env-1');
      expect(env.id, 'env-1');
      expect(adapter.lastGet, '/api/v1/expenses/envelopes/env-1');
    });

    test('updateEnvelope PATCHes /envelopes/{id}', () async {
      adapter.onPatch = (_, _) => {
        'id': 'env-1',
        'groupId': 'g-1',
        'name': 'Vacation',
        'kind': 'expense',
        'targetAmount': '250000',
        'currency': 'EUR',
        'fundingAccountId': 'acc-1',
        'currentBalance': '60000',
        'dueDate': '2026-07-01',
        'status': 'active',
        'cadence': 'monthly',
        'amountPerOccurrence': '20000',
        'startDate': '2026-07-01',
        'rolloverSurplus': true,
        'rolloverBalance': '0',
        'notes': '',
        'createdAt': '2026-06-10T08:00:00Z',
        'updatedAt': '2026-07-28T00:00:00Z',
      };
      final env = await repo.updateEnvelope(
        'env-1',
        const EnvelopeUpdate(targetAmount: '250000'),
      );
      expect(env.targetAmount, '250000');
      expect(adapter.lastPatch, '/api/v1/expenses/envelopes/env-1');
    });

    test(
      'archiveEnvelope DELETEs /envelopes/{id} and returns archived row',
      () async {
        adapter.onDeleteJson = (_) => {
          'id': 'env-1',
          'groupId': 'g-1',
          'name': 'Vacation',
          'kind': 'expense',
          'targetAmount': '200000',
          'currency': 'EUR',
          'fundingAccountId': 'acc-1',
          'currentBalance': '60000',
          'dueDate': '2026-07-01',
          'status': 'archived',
          'cadence': 'monthly',
          'amountPerOccurrence': '20000',
          'startDate': '2026-07-01',
          'rolloverSurplus': true,
          'rolloverBalance': '0',
          'notes': '',
          'createdAt': '2026-06-10T08:00:00Z',
          'updatedAt': '2026-07-28T00:00:00Z',
        };
        final env = await repo.archiveEnvelope('env-1');
        expect(env.status, 'archived');
        expect(adapter.lastDelete, '/api/v1/expenses/envelopes/env-1');
      },
    );

    test('fetchEnvelopeForecast GETs /envelopes/{id}/forecast', () async {
      adapter.onGet = (_) => {
        'envelopeId': 'env-1',
        'projectionDate': '2026-07-01',
        'projectedBalance': '215400',
        'projectedStatus': 'on_track',
        'computedAt': '2026-06-27T12:00:00Z',
      };
      final f = await repo.fetchEnvelopeForecast('env-1');
      expect(f.projectedStatus, 'on_track');
      expect(f.projectedBalance, '215400');
      expect(adapter.lastGet, '/api/v1/expenses/envelopes/env-1/forecast');
    });

    test('fetchFundingEvents GETs /envelopes/{id}/funding-events', () async {
      adapter.onGet = (_) => [
        {
          'id': 'fe-1',
          'envelopeId': 'env-1',
          'scheduleId': 'sc-1',
          'accountId': 'acc-1',
          'amount': '20000',
          'occurredAt': '2026-06-01T08:00:00Z',
          'status': 'applied',
          'allocationTxId': null,
          'createdAt': '2026-06-01T08:00:01Z',
        },
      ];
      final events = await repo.fetchFundingEvents('env-1');
      expect(events, hasLength(1));
      expect(events.first.status, 'applied');
      expect(events.first.allocationTxId, isNull);
      expect(
        adapter.lastGet,
        '/api/v1/expenses/envelopes/env-1/funding-events',
      );
    });
  });
}

// ─── Test fixtures ─────────────────────────────────────────────────────────

class MockAdapter implements HttpClientAdapter {
  Function onGet = (_, [_]) => null;
  Function onPost = (_, _) => null;
  Function onPatch = (_, _) => null;
  Function onPut = (_, _) => null;
  void Function(String path)? onDelete;
  Function onDeleteJson = (_) => <String, dynamic>{};
  Function onPostMultipartJson = (_) => <String, dynamic>{};

  String? lastGet;
  String? lastPost;
  String? lastPatch;
  String? lastPut;
  String? lastDelete;
  Map<String, dynamic>? lastGetQuery;
  Map<String, dynamic>? lastPostBody;
  Map<String, dynamic>? lastPutBody;
  bool lastPostWasMultipart = false;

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
          result = onPost(path);
        }
        break;
      case 'PATCH':
        lastPatch = path;
        result = onPatch(path, body);
        break;
      case 'PUT':
        lastPut = path;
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
    };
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

Future<File> _writeTempCsv(String tag) async {
  final dir = await Directory.systemTemp.createTemp('hoomi_v23_test_');
  final f = File('${dir.path}/$tag.csv');
  await f.writeAsString(
    'date,amount,currency,description\n2026-01-01,1.00,USD,Test\n',
  );
  return f;
}
