import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_extra_field_defs_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _FakeRepo implements PrintingRepository {
  List<ExtraFieldDefOut> result = const [];
  List<ExtraFieldDefOut> spoolResult = const [];
  List<ExtraFieldDefOut> manufacturerResult = const [];
  List<ExtraFieldDefOut> filamentResult = const [];
  DioException? error;
  int fetchCalls = 0;
  int createCalls = 0;
  int updateCalls = 0;
  int deleteCalls = 0;
  Completer<void>? spoolGate;

  @override
  Future<List<ExtraFieldDefOut>> fetchExtraFieldDefs({
    String? entity,
    CancelToken? cancelToken,
  }) async {
    fetchCalls += 1;
    if (error != null) throw error!;
    if (entity == 'spool' && spoolGate != null) await spoolGate!.future;
    switch (entity) {
      case 'spool':
        return spoolResult;
      case 'manufacturer':
        return manufacturerResult;
      case 'filament':
        return filamentResult;
      default:
        return result;
    }
  }

  @override
  Future<ExtraFieldDefOut> createExtraFieldDef(
    ExtraFieldDefCreate request, {
    CancelToken? cancelToken,
  }) async {
    createCalls += 1;
    return ExtraFieldDefOut(
      id: 'def-new-$createCalls',
      entityType: request.entityType,
      name: request.name,
      fieldType: request.fieldType,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<ExtraFieldDefOut> updateExtraFieldDef(
    String id,
    ExtraFieldDefUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updateCalls += 1;
    return ExtraFieldDefOut(
      id: id,
      entityType: 'spool',
      name: request.name,
      fieldType: request.fieldType,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  @override
  Future<void> deleteExtraFieldDef(
    String id, {
    CancelToken? cancelToken,
  }) async {
    deleteCalls += 1;
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingExtraFieldDefsController _controller(_FakeRepo repo) {
  return PrintingExtraFieldDefsController(
    repository: repo,
    cancelToken: CancelToken(),
  );
}

ExtraFieldDefOut _def(String name, {String entityType = 'spool'}) {
  return ExtraFieldDefOut(
    id: 'def-$name',
    entityType: entityType,
    name: name,
    fieldType: 'text',
    createdAt: DateTime(2026),
    updatedAt: DateTime(2026),
  );
}

void main() {
  test('a late response for the previous entity is dropped', () async {
    final repo = _FakeRepo()
      ..spoolResult = [_def('Old')]
      ..manufacturerResult = [_def('Country', entityType: 'manufacturer')]
      ..spoolGate = Completer<void>();
    final controller = _controller(repo);
    final slow = controller.load(); // entity = spool, held
    await controller.setEntityType('manufacturer');
    repo.spoolGate!.complete();
    await slow;

    expect(controller.state.entityType, 'manufacturer');
    expect(controller.state.defs.single.name, 'Country');
  });

  test('load() reaches loaded status with list', () async {
    final repo = _FakeRepo()..spoolResult = [_def('Storage'), _def('Color')];
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingExtraFieldDefsStatus.loaded);
    expect(controller.state.defs, hasLength(2));
  });

  test('load() transitions to empty when []', () async {
    final repo = _FakeRepo()..spoolResult = const [];
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingExtraFieldDefsStatus.empty);
  });

  test('load() sets failure on DioException', () async {
    final repo = _FakeRepo()
      ..error = DioException(
        requestOptions: RequestOptions(path: '/extra-field-defs'),
        type: DioExceptionType.badResponse,
      );
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingExtraFieldDefsStatus.failure);
  });

  test('setEntityType switches entity and refetches defs', () async {
    final repo = _FakeRepo()
      ..spoolResult = [_def('Storage')]
      ..manufacturerResult = [_def('Country', entityType: 'manufacturer')];
    final controller = _controller(repo);
    await controller.load();
    expect(controller.state.entityType, 'spool');

    await controller.setEntityType('manufacturer');

    expect(controller.state.entityType, 'manufacturer');
    expect(controller.state.defs.first.name, 'Country');
  });

  test('setEntityType noop when entity unchanged', () async {
    final repo = _FakeRepo()..result = [_def('Storage')];
    final controller = _controller(repo);
    await controller.load();
    final callsBefore = repo.fetchCalls;
    await controller.setEntityType('spool');
    // No fetch happens when entity is unchanged.
    expect(repo.fetchCalls, callsBefore);
  });

  test('createExtraFieldDef reloads and sets success mutation', () async {
    final repo = _FakeRepo()..result = [_def('Storage')];
    final controller = _controller(repo);
    await controller.load();
    await controller.createExtraFieldDef(
      const ExtraFieldDefCreate(
        entityType: 'spool',
        name: 'Color code',
        fieldType: 'text',
      ),
    );

    expect(repo.createCalls, 1);
    expect(
      controller.state.mutationStatus,
      PrintingExtraFieldDefsMutationStatus.success,
    );
  });
}
