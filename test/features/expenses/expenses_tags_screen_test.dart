import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/tag_groups_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/tags_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_tag_groups_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_tags_screen.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  TagOut makeTag({
    required String id,
    required String name,
    String? tagGroupId,
    String color = '#9E9E9E',
  }) {
    return TagOut(
      id: id,
      name: name,
      color: color,
      displayOrder: 0,
      tagGroupId: tagGroupId,
      createdAt: null,
      updatedAt: null,
    );
  }

  TagGroupOut makeGroup({
    required String id,
    required String name,
    int order = 0,
  }) {
    return TagGroupOut(
      id: id,
      name: name,
      displayOrder: order,
      createdAt: null,
      updatedAt: null,
    );
  }

  Widget _wrapRouter(GoRouter router, List<Override> overrides) {
    return ProviderScope(
      overrides: overrides,
      child: MaterialApp.router(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        routerConfig: router,
      ),
    );
  }

  Widget _wrap(Widget child, List<Override> overrides) {
    return ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: child,
      ),
    );
  }

  GoRouter _stubRouter({required Widget home, String drilldownPath = '/x'}) {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(path: '/', builder: (c, s) => home),
        GoRoute(path: drilldownPath, builder: (c, s) => const Scaffold(body: Text('drill'))),
      ],
    );
  }

  group('ExpensesTagGroupsScreen', () {
    testWidgets('renders group rows + tag counts', (tester) async {
      final state = TagGroupsListState(
        status: TagGroupsListStatus.loaded,
        groups: [
          makeGroup(id: 'g1', name: 'Food', order: 0),
          makeGroup(id: 'g2', name: 'Travel', order: 1),
        ],
        tags: [
          makeTag(id: 't1', name: 'a', tagGroupId: 'g1'),
          makeTag(id: 't2', name: 'b', tagGroupId: 'g1'),
          makeTag(id: 't3', name: 'c', tagGroupId: 'g2'),
          makeTag(id: 't4', name: 'orphan'),
        ],
      );

      await tester.pumpWidget(
        _wrapRouter(
          _stubRouter(home: const ExpensesTagGroupsScreen()),
          [
            tagGroupsListControllerProvider.overrideWith(
              (ref) => _FakeTagGroupsController(state),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Food'), findsOneWidget);
      expect(find.text('Travel'), findsOneWidget);
      expect(find.text('2 tags'), findsOneWidget);
      expect(find.text('1 tag'), findsOneWidget);
    });

    testWidgets('renders empty state when groups list is empty', (tester) async {
      const state = TagGroupsListState(
        status: TagGroupsListStatus.loaded,
        groups: [],
        tags: [],
      );

      await tester.pumpWidget(
        _wrapRouter(
          _stubRouter(home: const ExpensesTagGroupsScreen()),
          [
            tagGroupsListControllerProvider.overrideWith(
              (ref) => _FakeTagGroupsController(state),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('No tag groups yet'), findsOneWidget);
      expect(find.byIcon(Icons.label_outline), findsOneWidget);
    });
  });

  group('ExpensesTagsScreen', () {
    testWidgets('renders tag rows with drag handles', (tester) async {
      final state = TagsListState(
        status: TagsListStatus.loaded,
        tags: [
          makeTag(id: 't1', name: 'Coffee', color: '#795548'),
          makeTag(id: 't2', name: 'Lunch', color: '#FF9800'),
        ],
        groupId: 'g1',
      );

      await tester.pumpWidget(
        _wrap(
          const ExpensesTagsScreen(groupId: 'g1'),
          [
            tagsListControllerProvider('g1').overrideWith(
              (ref) => _FakeTagsController(state),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Coffee'), findsOneWidget);
      expect(find.text('Lunch'), findsOneWidget);
      expect(find.byIcon(Icons.drag_handle), findsNWidgets(2));
    });

    testWidgets('renders empty state when tags list is empty', (tester) async {
      const state = TagsListState(
        status: TagsListStatus.loaded,
        tags: [],
        groupId: 'g1',
      );

      await tester.pumpWidget(
        _wrap(
          const ExpensesTagsScreen(groupId: 'g1'),
          [
            tagsListControllerProvider('g1').overrideWith(
              (ref) => _FakeTagsController(state),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('No tags yet'), findsOneWidget);
      expect(find.byIcon(Icons.tag), findsOneWidget);
    });
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo() : super(Dio());
}

class _FakeTagGroupsController extends TagGroupsListController {
  _FakeTagGroupsController(this._initial)
    : super(repository: _FakeRepo(), cancelToken: CancelToken()) {
    state = _initial;
  }

  final TagGroupsListState _initial;

  @override
  Future<void> load() async {}
}

class _FakeTagsController extends TagsListController {
  _FakeTagsController(this._initial)
    : super(
        repository: _FakeRepo(),
        groupId: _initial.groupId,
        cancelToken: CancelToken(),
      ) {
    state = _initial;
  }

  final TagsListState _initial;

  @override
  Future<void> load() async {}
}