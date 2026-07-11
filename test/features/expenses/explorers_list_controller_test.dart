import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/explorers_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

void main() {
  ExplorerOut makeExp({
    required String id,
    required String name,
    int displayOrder = 0,
  }) {
    return ExplorerOut(
      id: id,
      name: name,
      settingsJson: '{}',
      displayOrder: displayOrder,
    );
  }

  group('ExplorersListState', () {
    test('initial has empty list + initial status', () {
      const s = ExplorersListState.initial();
      expect(s.status, ExplorersListStatus.initial);
      expect(s.explorers, isEmpty);
      expect(s.error, isNull);
    });

    test('copyWith preserves untouched fields', () {
      const s = ExplorersListState.initial();
      final next = s.copyWith(status: ExplorersListStatus.loading);
      expect(next.status, ExplorersListStatus.loading);
      expect(next.explorers, s.explorers);
    });

    test('copyWith clearError wipes error', () {
      final s = const ExplorersListState.initial().copyWith(
        status: ExplorersListStatus.error,
        error: 'boom',
      );
      expect(s.error, 'boom');
      final cleared = s.copyWith(clearError: true);
      expect(cleared.error, isNull);
    });
  });

  group('ExplorersListController', () {
    test('create appends returned explorer to state on success', () async {
      final fake = _FakeRepo();
      final controller = ExplorersListController(
        repository: fake,
        cancelToken: CancelToken(),
      );
      await controller.create(
        const ExplorerCreate(
          name: 'Q2 Food',
          settingsJson: '{}',
          displayOrder: 1,
        ),
      );
      expect(fake.lastCreate, isNotNull);
      expect(fake.lastCreate!.name, 'Q2 Food');
      expect(controller.state.explorers, hasLength(1));
      expect(controller.state.explorers.first.name, 'Q2 Food');
    });

    test('update replaces existing explorer in state', () async {
      final fake = _FakeRepo();
      final controller = ExplorersListController(
        repository: fake,
        cancelToken: CancelToken(),
      );
      // Seed with an existing explorer.
      controller.state = ExplorersListState(
        status: ExplorersListStatus.loaded,
        explorers: [makeExp(id: 'e1', name: 'Original')],
      );
      await controller.update(
        'e1',
        const ExplorerUpdate(name: 'Renamed'),
      );
      expect(fake.lastUpdateId, 'e1');
      expect(controller.state.explorers, hasLength(1));
      expect(controller.state.explorers.first.name, 'Renamed');
    });

    test('delete removes explorer from state', () async {
      final fake = _FakeRepo();
      final controller = ExplorersListController(
        repository: fake,
        cancelToken: CancelToken(),
      );
      controller.state = ExplorersListState(
        status: ExplorersListStatus.loaded,
        explorers: [
          makeExp(id: 'e1', name: 'A'),
          makeExp(id: 'e2', name: 'B'),
        ],
      );
      await controller.delete('e1');
      expect(fake.lastDeleteId, 'e1');
      expect(controller.state.explorers, hasLength(1));
      expect(controller.state.explorers.first.id, 'e2');
    });
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo() : super(Dio());

  ExplorerCreate? lastCreate;
  String? lastUpdateId;
  ExplorerUpdate? lastUpdate;
  String? lastDeleteId;

  @override
  Future<ExplorerOut> createExplorer(
    ExplorerCreate request, {
    CancelToken? cancelToken,
  }) async {
    lastCreate = request;
    return ExplorerOut(
      id: 'new',
      name: request.name,
      settingsJson: request.settingsJson,
      displayOrder: request.displayOrder,
    );
  }

  @override
  Future<ExplorerOut> updateExplorer(
    String id,
    ExplorerUpdate request, {
    CancelToken? cancelToken,
  }) async {
    lastUpdateId = id;
    lastUpdate = request;
    return ExplorerOut(
      id: id,
      name: request.name ?? 'Unchanged',
      settingsJson: request.settingsJson ?? '{}',
      displayOrder: request.displayOrder ?? 0,
    );
  }

  @override
  Future<void> deleteExplorer(String id, {CancelToken? cancelToken}) async {
    lastDeleteId = id;
  }
}