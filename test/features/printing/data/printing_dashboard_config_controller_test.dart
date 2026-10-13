import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_dashboard_config_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _FakeRepo implements PrintingRepository {
  DashboardConfigOut result = DashboardConfigOut(
    widgets: [
      WidgetConfig(id: 'low_stock', visible: true, order: 0),
      WidgetConfig(id: 'recent_jobs', visible: true, order: 1),
    ],
  );
  DioException? persistError;
  int fetchCalls = 0;
  int persistCalls = 0;

  @override
  Future<DashboardConfigOut> fetchDashboardConfig({
    CancelToken? cancelToken,
  }) async {
    fetchCalls += 1;
    return result;
  }

  @override
  Future<DashboardConfigOut> updateDashboardConfig(
    DashboardConfigUpdate request, {
    CancelToken? cancelToken,
  }) async {
    persistCalls += 1;
    if (persistError != null) throw persistError!;
    return DashboardConfigOut(widgets: request.widgets);
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PrintingDashboardConfigController _controller(_FakeRepo repo) {
  return PrintingDashboardConfigController(
    repository: repo,
    cancelToken: CancelToken(),
  );
}

void main() {
  test('load() reaches loaded status with widgets', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingDashboardConfigStatus.loaded);
    expect(controller.state.widgets, hasLength(2));
  });

  test('setVisible() toggles widget visibility and persists', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);
    await controller.load();
    await controller.setVisible('low_stock', false);

    expect(controller.state.widgets.first.visible, false);
    expect(repo.persistCalls, 1);
  });

  test('reorder() moves widget and persists renumbered list', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);
    await controller.load();
    await controller.reorder(0, 2);

    expect(controller.state.widgets.first.id, 'recent_jobs');
    expect(controller.state.widgets.first.order, 0);
    expect(repo.persistCalls, 1);
  });

  test('revert on persist failure restores previous widgets', () async {
    final repo = _FakeRepo()
      ..persistError = DioException(
        requestOptions: RequestOptions(path: '/dashboard-config'),
        type: DioExceptionType.badResponse,
      );
    final controller = _controller(repo);
    await controller.load();
    final originalFirstId = controller.state.widgets.first.id;
    await controller.setVisible('low_stock', false);

    expect(controller.state.widgets.first.id, originalFirstId);
    // The optimistic toggle is rolled back (the snapshot used to be taken
    // after the write, so this stayed false).
    expect(controller.state.widgets.first.visible, isTrue);
    expect(controller.state.error, isA<DioException>());
  });

  test('load() orders widgets by `order` so reorder indices match', () async {
    final repo = _FakeRepo()
      ..result = DashboardConfigOut(
        widgets: [
          WidgetConfig(id: 'b', order: 1),
          WidgetConfig(id: 'a', order: 0),
        ],
      );
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.widgets.map((w) => w.id), ['a', 'b']);
  });

  test('reorder noop when oldIndex == adjustedNew', () async {
    final repo = _FakeRepo();
    final controller = _controller(repo);
    await controller.load();
    final callsBefore = repo.persistCalls;
    await controller.reorder(0, 0);

    expect(repo.persistCalls, callsBefore);
    expect(controller.state.widgets.first.id, 'low_stock');
  });
}
