import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_settings_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _FakeRepo implements PrintingRepository {
  SettingsOut result = const SettingsOut();
  DioException? error;
  int fetchCalls = 0;
  int updateCalls = 0;

  @override
  Future<SettingsOut> fetchSettings({CancelToken? cancelToken}) async {
    fetchCalls += 1;
    if (error != null) throw error!;
    return result;
  }

  @override
  Future<SettingsOut> updateSettings(
    SettingsUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updateCalls += 1;
    return SettingsOut(
      lowStockThreshold: request.lowStockThreshold ?? result.lowStockThreshold,
      analyticsWindowMonths:
          request.analyticsWindowMonths ?? result.analyticsWindowMonths,
      historyRetentionMonths:
          request.historyRetentionMonths ?? result.historyRetentionMonths,
      autoArchiveEmpty: request.autoArchiveEmpty ?? result.autoArchiveEmpty,
    );
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingSettingsController _controller(_FakeRepo repo) {
  return PrintingSettingsController(
    repository: repo,
    cancelToken: CancelToken(),
  );
}

void main() {
  test('load() reaches loaded status with settings', () async {
    final repo = _FakeRepo()
      ..result = const SettingsOut(
        lowStockThreshold: 0.15,
        analyticsWindowMonths: 6,
        historyRetentionMonths: 24,
      );
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingSettingsStatus.loaded);
    expect(controller.state.settings?.lowStockThreshold, 0.15);
  });

  test('load() sets failure on DioException', () async {
    final repo = _FakeRepo()
      ..error = DioException(
        requestOptions: RequestOptions(path: '/settings'),
        type: DioExceptionType.badResponse,
      );
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingSettingsStatus.failure);
  });

  test('save() updates settings and sets mutationStatus success', () async {
    final repo = _FakeRepo()..result = const SettingsOut();
    final controller = _controller(repo);
    await controller.load();
    await controller.save(const SettingsUpdate(lowStockThreshold: 0.20));

    expect(repo.updateCalls, 1);
    expect(controller.state.settings?.lowStockThreshold, 0.20);
    expect(
      controller.state.mutationStatus,
      PrintingSettingsMutationStatus.success,
    );
  });

  test('save() persists autoArchiveEmpty toggle', () async {
    final repo = _FakeRepo()
      ..result = const SettingsOut(autoArchiveEmpty: true);
    final controller = _controller(repo);
    await controller.load();
    await controller.save(const SettingsUpdate(autoArchiveEmpty: false));

    expect(repo.updateCalls, 1);
    expect(controller.state.settings?.autoArchiveEmpty, false);
    expect(
      controller.state.mutationStatus,
      PrintingSettingsMutationStatus.success,
    );
  });

  test('save() sets mutationStatus failure on error', () async {
    // Override updateSettings in a subclass-like way using the fake.
    final repo = _FakeRepo();
    repo.updateCalls = 0;
    // Stub: cause failure by making the fake throw on updateSettings.
    final controller = PrintingSettingsController(
      repository: _ThrowingUpdateRepo(_FakeRepo()),
      cancelToken: CancelToken(),
    );
    await controller.load();
    await expectLater(
      controller.save(const SettingsUpdate(lowStockThreshold: 0.20)),
      throwsA(isA<DioException>()),
    );
    expect(
      controller.state.mutationStatus,
      PrintingSettingsMutationStatus.failure,
    );
  });
}

class _ThrowingUpdateRepo extends _FakeRepo {
  _ThrowingUpdateRepo(_FakeRepo _) : super();
  @override
  Future<SettingsOut> updateSettings(
    SettingsUpdate request, {
    CancelToken? cancelToken,
  }) async {
    throw DioException(
      requestOptions: RequestOptions(path: '/settings'),
      type: DioExceptionType.badResponse,
    );
  }
}
