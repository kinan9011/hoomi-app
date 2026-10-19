// Contract tests for Wave 6's WardrobeTransferRepository: staged import
// (paste/barcode/url/spreadsheet), synchronous CSV export, and owner shares.

import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/interceptors/group_header_interceptor.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_transfer_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_transfer_models.dart';

class _CapturedRequest {
  const _CapturedRequest({
    required this.path,
    required this.method,
    required this.headers,
    this.body,
  });

  final String path;
  final String method;
  final Map<String, dynamic> headers;
  final Object? body;
}

class _RecordingAdapter implements HttpClientAdapter {
  _CapturedRequest? lastRequest;
  int statusCode = 200;
  Object? responseJson;
  String? rawBody;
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
      body: options.data,
    );

    if (throwError != null) {
      throw throwError!;
    }

    final payload =
        rawBody ?? (responseJson == null ? '' : jsonEncode(responseJson));

    return ResponseBody.fromString(
      payload,
      statusCode,
      headers: {
        Headers.contentTypeHeader: [
          rawBody != null ? 'text/csv' : Headers.jsonContentType,
        ],
      },
    );
  }
}

void main() {
  late Dio dio;
  late _RecordingAdapter adapter;
  late WardrobeTransferRepository repo;

  setUp(() {
    dio = Dio();
    adapter = _RecordingAdapter();
    dio.httpClientAdapter = adapter;
    dio.interceptors.add(
      GroupHeaderInterceptor(readGroupId: () => 'group-123'),
    );
    repo = WardrobeTransferRepository(dio);
  });

  group('capabilities', () {
    test('unwraps the envelope and reads email as reported', () async {
      adapter.responseJson = {
        'capabilities': {
          'paste': true,
          'screenshot': false,
          'invoice': false,
          'receipt': false,
          'email': true,
          'barcode': true,
          'url': true,
        },
      };

      final caps = await repo.capabilities();
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/import/capabilities');
      expect(caps.paste, isTrue);
      expect(caps.barcode, isTrue);
      expect(caps.url, isTrue);
      // WR57: the host reports email from its crypto availability.
      expect(caps.email, isTrue);
      expect(caps.screenshot, isFalse);
    });
  });

  group('staging', () {
    test('stagePaste posts {text} and parses a preview', () async {
      adapter.responseJson = {
        'source_id': '5b1c2e2a-0000-0000-0000-000000000001',
        'source_type': 'paste',
        'source_ref': 'paste',
        'fetched_at': '2026-09-28T10:00:00Z',
        'fields': [
          {
            'field_key': 'brand',
            'value': 'H&M',
            'kind': 'paste',
            'status': 'pending',
          },
        ],
      };

      final preview = await repo.stagePaste('Brand: H&M');
      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/import/paste');
      expect(adapter.lastRequest?.body, {'text': 'Brand: H&M'});
      expect(preview.fields.single.fieldKey, 'brand');
      expect(preview.hasSource, isTrue);
    });

    test('a zero source_id preview is not hasSource', () async {
      adapter.responseJson = {
        'source_id': wardrobeZeroSourceId,
        'source_type': 'url',
        'source_ref': 'https://example.com',
        'fetched_at': '0001-01-01T00:00:00Z',
        'fields': [],
        'url_diagnostics': {
          'contributors': [],
          'fields_filled': 0,
          'fields_supported': 14,
          'coverage_pct': 0,
          'sparse': true,
          'outcome': 'blocked',
        },
      };

      final preview = await repo.stageUrl('https://example.com');
      expect(preview.hasSource, isFalse);
      expect(preview.urlDiagnostics?.outcome, 'blocked');
    });

    test('preview is a pure GET, never mutates', () async {
      adapter.responseJson = {
        'source_id': '5b1c2e2a-0000-0000-0000-000000000001',
        'source_type': 'paste',
        'source_ref': 'paste',
        'fetched_at': '2026-09-28T10:00:00Z',
        'fields': [],
      };

      await repo.preview('5b1c2e2a-0000-0000-0000-000000000001');
      expect(adapter.lastRequest?.method, 'GET');
      expect(
        adapter.lastRequest?.path,
        '/api/v1/wardrobe/import/preview/5b1c2e2a-0000-0000-0000-000000000001',
      );
    });
  });

  group('apply / reject', () {
    test('apply sends only field_key/status per decision', () async {
      adapter.responseJson = {'item_id': 'item-9'};

      final itemId = await repo.apply('source-1', const [
        WardrobeImportDecision(fieldKey: 'name', status: 'accepted'),
        WardrobeImportDecision(fieldKey: 'price', status: 'rejected'),
      ]);

      expect(itemId, 'item-9');
      final body = adapter.lastRequest?.body as Map<String, dynamic>;
      expect(body['source_id'], 'source-1');
      expect(body['decisions'], [
        {'field_key': 'name', 'status': 'accepted'},
        {'field_key': 'price', 'status': 'rejected'},
      ]);
    });

    test('reject posts source_id and expects 204 with no body', () async {
      adapter.statusCode = 204;
      adapter.responseJson = null;

      await repo.reject('source-1');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/import/reject');
      expect(adapter.lastRequest?.body, {'source_id': 'source-1'});
    });
  });

  group('spreadsheet', () {
    test('importSpreadsheet uploads file + meta multipart', () async {
      adapter.responseJson = {
        'import_source_id': 'src-1',
        'items': [
          {'profile_id': 'p1', 'item_id': 'i1', 'name': 'Jacket'},
        ],
        'errors': <Map<String, dynamic>>[],
        'skipped_rows': <int>[],
      };

      final result = await repo.importSpreadsheet(
        utf8.encode('name,color\nJacket,navy'),
        'closet.csv',
        mapping: {'name': 'name', 'color': 'color'},
        hasHeader: true,
      );

      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/import/spreadsheet');
      expect(adapter.lastRequest?.body, isA<FormData>());
      expect(result.items.single.name, 'Jacket');
    });
  });

  group('export', () {
    test('exportCsvToFile streams bytes to disk unmodified', () async {
      final tmp = File(
        '${Directory.systemTemp.path}/wardrobe_export_test_${DateTime.now().microsecondsSinceEpoch}.csv',
      );
      addTearDown(() {
        if (tmp.existsSync()) tmp.deleteSync();
      });

      adapter.rawBody = 'name,price\n\'\t=SUM(A1:A9),100\n';

      final file = await repo.exportCsvToFile(tmp.path);
      expect(adapter.lastRequest?.method, 'POST');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/export');
      final written = await file.readAsString();
      expect(written, "name,price\n'\t=SUM(A1:A9),100\n");
    });

    test(
      'a rejected export request surfaces as ValidationException (422, WR56)',
      () async {
        final tmp = File(
          '${Directory.systemTemp.path}/wardrobe_export_err_${DateTime.now().microsecondsSinceEpoch}.csv',
        );
        addTearDown(() {
          if (tmp.existsSync()) tmp.deleteSync();
        });

        adapter.statusCode = 422;
        adapter.rawBody = jsonEncode({'error': 'unsupported field "x"'});

        await expectLater(
          repo.exportCsvToFile(tmp.path),
          throwsA(isA<ValidationException>()),
        );
        expect(tmp.existsSync(), isFalse);
      },
    );
  });

  group('shares', () {
    test(
      'createShare sends a strict (all-true) policy by default construction',
      () async {
        adapter.statusCode = 201;
        adapter.responseJson = {
          'id': 'share-1',
          'share_token': 'tok-1',
          'recipient_label': 'Mom',
          'item_count': 2,
          'created_at': '2026-09-28T10:00:00Z',
        };

        final share = await repo.createShare(
          WardrobeShareCreateRequest(
            itemIds: const ['item-1', 'item-2'],
            recipientLabel: 'Mom',
            policy: WardrobeSharePolicy.strict(viewerLabel: 'Mom'),
          ),
        );

        expect(share.shareToken, 'tok-1');
        final body = adapter.lastRequest?.body as Map<String, dynamic>;
        final policy = body['policy'] as Map<String, dynamic>;
        for (final key in const [
          'redact_purchase',
          'redact_private_photos',
          'redact_internal_notes',
          'redact_ai_suggestions',
          'redact_sell_data',
          'redact_lend_data',
          'redact_exact_timestamps',
        ]) {
          expect(
            policy[key],
            isTrue,
            reason: '$key must default true (no server default-deny)',
          );
        }
      },
    );

    test('listShares reads the shares[] envelope', () async {
      adapter.responseJson = {
        'shares': [
          {
            'id': 'share-1',
            'share_token': 'tok-1',
            'recipient_label': 'Mom',
            'item_count': 0,
            'created_at': '2026-09-28T10:00:00Z',
          },
        ],
      };

      final shares = await repo.listShares();
      expect(shares.single.recipientLabel, 'Mom');
    });

    test('revokeShare deletes by share id', () async {
      adapter.statusCode = 200;
      adapter.responseJson = {'revoked': true, 'id': 'share-1'};

      await repo.revokeShare('share-1');
      expect(adapter.lastRequest?.method, 'DELETE');
      expect(adapter.lastRequest?.path, '/api/v1/wardrobe/shares/share-1');
    });
  });
}
