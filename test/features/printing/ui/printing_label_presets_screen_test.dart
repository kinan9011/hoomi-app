// ignore_for_file: prefer_const_constructors
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_label_presets_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_label_presets_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements PrintingRepository {}

class _Repo implements PrintingRepository {
  final List<LabelPreset> Function() _build;
  final bool _throw;
  _Repo({List<LabelPreset> Function()? build, bool throwOnFetch = false})
      : _build = build ?? (() => const []),
        _throw = throwOnFetch;
  @override
  Future<List<LabelPreset>> fetchLabelPresets({
    int page = 1,
    int limit = 50,
    CancelToken? cancelToken,
  }) async {
    if (_throw) {
      throw DioException(
        requestOptions: RequestOptions(path: ''),
        type: DioExceptionType.connectionError,
      );
    }
    return _build();
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ProviderContainer _container(_MockRepo repo) {
  final c = ProviderContainer(
    overrides: [
      printingLabelPresetsControllerProvider.overrideWith(
        (ref) => PrintingLabelPresetsController(repo),
      ),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

Widget _wrap(Widget child, {required ProviderContainer container}) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

LabelPreset _preset({String id = 'p1', String name = 'Drawer'}) => LabelPreset(
      id: id,
      name: name,
      paperSize: PaperSize.custom,
      widthMm: 70.0,
      heightMm: 50.0,
      createdAt: DateTime.utc(2026, 7, 18),
      updatedAt: DateTime.utc(2026, 7, 18),
    );

void main() {
  testWidgets('renders loading view while initial fetch pending', (tester) async {
    final repo = _MockRepo();
    final pending = Completer<List<LabelPreset>>();
    when(() => repo.fetchLabelPresets(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) => pending.future);

    await tester.pumpWidget(_wrap(
      const PrintingLabelPresetsScreen(),
      container: _container(repo),
    ));

    expect(find.byType(CircularProgressIndicator), findsWidgets);
  });

  testWidgets('renders empty state when list is empty', (tester) async {
    final repo = _Repo();
    await tester.pumpWidget(_wrap(
      const PrintingLabelPresetsScreen(),
      container: ProviderContainer(
        overrides: [
          printingLabelPresetsControllerProvider.overrideWith(
            (ref) => PrintingLabelPresetsController(repo),
          ),
        ],
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('No presets yet — create one to get started.'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsWidgets);
  });

  testWidgets('renders error state with retry when fetch fails', (tester) async {
    final repo = _Repo(throwOnFetch: true);
    await tester.pumpWidget(_wrap(
      const PrintingLabelPresetsScreen(),
      container: ProviderContainer(
        overrides: [
          printingLabelPresetsControllerProvider.overrideWith(
            (ref) => PrintingLabelPresetsController(repo),
          ),
        ],
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load label presets."), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Retry'), findsOneWidget);
  });

  testWidgets('renders list rows when loaded', (tester) async {
    final repo = _Repo(build: () => [
          _preset(id: 'p1', name: 'Drawer Labels'),
          _preset(id: 'p2', name: 'A4 Sheet'),
        ]);
    await tester.pumpWidget(_wrap(
      const PrintingLabelPresetsScreen(),
      container: ProviderContainer(
        overrides: [
          printingLabelPresetsControllerProvider.overrideWith(
            (ref) => PrintingLabelPresetsController(repo),
          ),
        ],
      ),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Drawer Labels'), findsOneWidget);
    expect(find.text('A4 Sheet'), findsOneWidget);
  });
}