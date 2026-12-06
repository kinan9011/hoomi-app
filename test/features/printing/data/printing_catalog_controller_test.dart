import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_catalog_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _Repo implements PrintingRepository {
  final calls = <String>[];
  final responses = <String, Completer<ExternalFilamentPage>>{};
  @override
  Future<ExternalFilamentPage> browseCatalog({
    String? q,
    int page = 1,
    int limit = 20,
    String? sourceId,
    String? material,
    String? manufacturer,
    double? diameter,
    double? densityMin,
    double? densityMax,
    String? color,
    CancelToken? cancelToken,
  }) {
    final key = '${q ?? ''}:$page';
    calls.add(key);
    return responses
        .putIfAbsent(key, Completer<ExternalFilamentPage>.new)
        .future;
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ExternalFilamentPage _page(String name) => ExternalFilamentPage(
  items: [
    ExternalFilament(id: name, name: name, manufacturer: 'M', material: 'PLA'),
  ],
  total: 1,
  page: 1,
  totalPages: 1,
);

void main() {
  test('search debounce issues only latest query', () async {
    final repo = _Repo();
    final controller = PrintingCatalogController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    controller.setSearchQuery('a');
    controller.setSearchQuery('ab');
    controller.setSearchQuery('abc');
    await Future<void>.delayed(const Duration(milliseconds: 450));
    repo.responses['abc:1']!.complete(_page('abc'));
    await Future<void>.delayed(Duration.zero);
    expect(repo.calls, ['abc:1']);
    expect(controller.state.items.single.name, 'abc');
  });

  test('late response cannot overwrite newer query', () async {
    final repo = _Repo();
    final controller = PrintingCatalogController(
      repository: repo,
      cancelToken: CancelToken(),
    );
    final first = controller.setSearchQuery('a');
    await Future<void>.delayed(const Duration(milliseconds: 410));
    final second = controller.setSearchQuery('ab');
    await Future<void>.delayed(const Duration(milliseconds: 410));
    repo.responses['ab:1']!.complete(_page('fresh'));
    await second;
    repo.responses['a:1']?.complete(_page('stale'));
    await first.catchError((_) {});
    expect(controller.state.items.single.name, 'fresh');
  });
}
