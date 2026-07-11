import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_weight_history_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

class _FakeRepo implements PrintingRepository {
  List<WeightHistoryEntry> firstPageResult = const [];
  List<WeightHistoryEntry> secondPageResult = const [];
  DioException? error;
  bool stopAfterFirstPage = false;
  final List<Map<String, dynamic>> calls = [];

  @override
  Future<List<WeightHistoryEntry>> fetchSpoolWeightHistory(
    String spoolId, {
    int page = 1,
    int limit = kPrintingDefaultPageSize,
    CancelToken? cancelToken,
  }) async {
    calls.add({'spoolId': spoolId, 'page': page, 'limit': limit});
    if (error != null) throw error!;
    if (page == 1) return firstPageResult;
    return secondPageResult;
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

WeightHistoryEntry _entry(String id) {
  return WeightHistoryEntry(
    id: id,
    delta: 10.0,
    resultingWeight: 500.0,
    createdAt: DateTime(2026, 1, 1),
  );
}

PrintingWeightHistoryController _controller(_FakeRepo repo) {
  return PrintingWeightHistoryController(
    spoolId: 'spool-1',
    repository: repo,
    cancelToken: CancelToken(),
  );
}

void main() {
  test('load() fetches first page and reaches loaded status', () async {
    final repo = _FakeRepo()
      ..firstPageResult = [_entry('a'), _entry('b')];
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.status, PrintingWeightHistoryStatus.loaded);
    expect(controller.state.entries, hasLength(2));
    expect(controller.state.page, 1);
    expect(controller.state.hasMore, false); // 2 < pageSize (20)
  });

  test('load() sets hasMore=true when full pageSize returned', () async {
    final repo = _FakeRepo()
      ..firstPageResult = List.generate(
        20,
        (i) => _entry('e-$i'),
      );
    final controller = _controller(repo);
    await controller.load();

    expect(controller.state.hasMore, true);
  });

  test('loadMore() appends entries and increments page', () async {
    final repo = _FakeRepo()
      ..firstPageResult = List.generate(20, (i) => _entry('first-$i'))
      ..secondPageResult = [_entry('second-1'), _entry('second-2')];
    final controller = _controller(repo);
    await controller.load();
    await controller.loadMore();

    expect(controller.state.page, 2);
    expect(controller.state.entries, hasLength(22));
    expect(controller.state.hasMore, false);
    expect(repo.calls.last['page'], 2);
  });

  test('loadMore() noops when already loading or hasMore=false', () async {
    final repo = _FakeRepo()..firstPageResult = [_entry('a')];
    final controller = _controller(repo);
    await controller.load();
    final callsBefore = repo.calls.length;
    await controller.loadMore();

    expect(repo.calls.length, callsBefore);
    expect(controller.state.entries, hasLength(1));
  });
}
