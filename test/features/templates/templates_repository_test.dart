// Request shapes checked against backend
// app/api/handlers/v1/v1_ctrl_item_templates.go and
// internal/data/repo/repo_item_templates.go.
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/items_api_paths.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/templates/data/templates_repository.dart';

class _Recorder implements HttpClientAdapter {
  _Recorder(this.response, {this.status = 200});

  final Object? response;
  final int status;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromBytes(
      utf8.encode(json.encode(response)),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

const _stamp = '2026-01-01T00:00:00Z';

void main() {
  test(
    'duplicate is one POST /templates/{id}/duplicate with the name',
    () async {
      final rec = _Recorder({
        'id': 'tpl-2',
        'name': 'Drill (copy)',
        'createdAt': _stamp,
        'updatedAt': _stamp,
      });
      final copy = await TemplatesRepository(
        Dio(BaseOptions(baseUrl: 'https://test.local'))
          ..httpClientAdapter = rec,
      ).duplicateTemplate('tpl', name: 'Drill (copy)');

      expect(copy.id, 'tpl-2');
      final req = rec.requests.single;
      expect(req.method, 'POST');
      expect(req.path, ItemsApiPaths.templateDuplicate('tpl'));
      expect(req.data, {'name': 'Drill (copy)'});
    },
  );

  test('a 422 for a foreign location/tag is a stale reference', () async {
    final rec = _Recorder({
      'error': 'Validation Error',
      'fields': {'locationId': 'location not found in this group'},
    }, status: 422);
    Object? error;
    try {
      await TemplatesRepository(
        Dio(BaseOptions(baseUrl: 'https://test.local'))
          ..httpClientAdapter = rec,
      ).createItemFromTemplate('tpl', name: 'Drill', locationId: 'loc');
    } catch (e) {
      error = e;
    }

    expect(error, isA<ValidationException>());
    expect(isStaleTemplateReference(error!), isTrue);
    expect(
      isStaleTemplateReference(
        const ValidationException(
          message: 'x',
          fieldErrors: {
            'name': ['required'],
          },
        ),
      ),
      isFalse,
    );
  });

  test('create-item sends the fields the backend requires', () async {
    final rec = _Recorder({
      'id': 'item-1',
      'assetId': '000-001',
      'name': 'Drill',
      'quantity': 2,
      'createdAt': _stamp,
      'updatedAt': _stamp,
    });
    final repo = TemplatesRepository(
      Dio(BaseOptions(baseUrl: 'https://test.local'))..httpClientAdapter = rec,
    );

    final item = await repo.createItemFromTemplate(
      'tpl',
      name: 'Drill',
      locationId: 'loc',
      tagIds: const ['t1'],
      quantity: 2,
    );

    expect(item.id, 'item-1');
    final req = rec.requests.single;
    expect(req.method, 'POST');
    expect(req.path, ItemsApiPaths.templateCreateItem('tpl'));
    expect(req.data, {
      'name': 'Drill',
      'description': '',
      'locationId': 'loc',
      'tagIds': ['t1'],
      'quantity': 2,
    });
  });

  test('create-item omits quantity so the template default applies', () async {
    final rec = _Recorder({
      'id': 'item-1',
      'assetId': '000-001',
      'name': 'Drill',
      'quantity': 1,
      'createdAt': _stamp,
      'updatedAt': _stamp,
    });
    await TemplatesRepository(
      Dio(BaseOptions(baseUrl: 'https://test.local'))..httpClientAdapter = rec,
    ).createItemFromTemplate('tpl', name: 'Drill', locationId: 'loc');

    expect((rec.requests.single.data as Map).containsKey('quantity'), isFalse);
  });

  test('update body round-trips every column the PUT replaces', () {
    final t = ItemTemplateOut.fromJson({
      'id': 'tpl',
      'name': 'Laptop',
      'description': 'd',
      'notes': 'n',
      'createdAt': _stamp,
      'updatedAt': _stamp,
      'defaultQuantity': 3,
      'defaultInsured': true,
      'defaultName': 'Work laptop',
      'defaultDescription': 'dd',
      'defaultManufacturer': 'Lenovo',
      'defaultModelNumber': 'X1',
      'defaultLifetimeWarranty': true,
      'defaultWarrantyDetails': 'w',
      'defaultLocation': {'id': 'loc', 'name': 'Office'},
      'defaultTags': [
        {'id': 't1', 'name': 'IT'},
      ],
      'includeWarrantyFields': true,
      'includePurchaseFields': true,
      'includeSoldFields': true,
      'fields': [
        {'id': 'f1', 'type': 'text', 'name': 'Serial', 'textValue': 'x'},
      ],
    });

    final body = jsonDecode(
      jsonEncode(TemplateCreateBody.fromTemplate(t).toJson()),
    );

    expect(body, {
      'name': 'Laptop',
      'description': 'd',
      'notes': 'n',
      'defaultQuantity': 3,
      'defaultInsured': true,
      'defaultName': 'Work laptop',
      'defaultDescription': 'dd',
      'defaultManufacturer': 'Lenovo',
      'defaultModelNumber': 'X1',
      'defaultLifetimeWarranty': true,
      'defaultWarrantyDetails': 'w',
      'defaultLocationId': 'loc',
      'defaultTagIds': ['t1'],
      'includeWarrantyFields': true,
      'includePurchaseFields': true,
      'includeSoldFields': true,
      'fields': [
        {'id': 'f1', 'type': 'text', 'name': 'Serial', 'textValue': 'x'},
      ],
    });
  });

  test('a template without a location sends no location id', () {
    final body = const TemplateCreateBody(name: 'x').toJson();
    expect(body.containsKey('defaultLocationId'), isFalse);
  });

  test('TPL7: usageCount parses on summary and detail (0 when absent)', () {
    final base = {
      'id': 't',
      'name': 'T',
      'createdAt': '2026-05-01T00:00:00Z',
      'updatedAt': '2026-05-01T00:00:00Z',
    };
    expect(
      ItemTemplateSummary.fromJson({...base, 'usageCount': 4}).usageCount,
      4,
    );
    expect(ItemTemplateOut.fromJson({...base, 'usageCount': 2}).usageCount, 2);
    expect(ItemTemplateSummary.fromJson(base).usageCount, 0);
  });
}
