import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/features/migration/data/live_import_controller.dart';
import 'package:hoomi_app/features/migration/data/live_source.dart';
import 'package:hoomi_app/features/migration/data/migration_providers.dart';
import 'package:hoomi_app/features/migration/data/migration_repository.dart';
import 'package:hoomi_app/features/migration/models/migration_models.dart';
import 'package:hoomi_app/features/migration/ui/live_import_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../core/widgets/glass/glass_test_app.dart';

class _Source implements LiveSource {
  String? seenBase;
  String? seenKey;

  @override
  Future<Object> read(SourceCtx ctx) async {
    seenBase = ctx.base;
    seenKey = ctx.key;
    return 3;
  }

  @override
  Map<LiveKind, int> counts(Object data) => {LiveKind.recipes: data as int};

  @override
  Future<ImportSummary> write(
    Object data,
    MigrationRepository repo,
    SourceCtx ctx,
  ) async =>
      ImportSummary(imported: data as int, skipped: 1, errors: ['x: bad']);
}

Future<_Source> _pump(WidgetTester tester, LiveSourceId id) async {
  tester.view.physicalSize = const Size(390, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final source = _Source();
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => LiveImportScreen(source: id),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        liveImportControllerProvider.overrideWith(
          (ref, id) => LiveImportController(
            source: source,
            repository: MigrationRepository(Dio()),
            sourceDio: Dio.new,
            modules: () => const {},
          ),
        ),
      ],
      child: MaterialApp.router(
        theme: glassTheme(),
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return source;
}

void main() {
  testWidgets('validates, reads the server, previews, then imports', (
    tester,
  ) async {
    final source = await _pump(tester, LiveSourceId.mealie);
    final fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(2));

    // Empty form: nothing is read.
    await tester.tap(find.byKey(const ValueKey('live-read-mealie')));
    await tester.pumpAndSettle();
    expect(source.seenBase, isNull);

    await tester.enterText(fields.at(0), 'https://mealie.example.com/api');
    await tester.enterText(fields.at(1), ' tok ');
    await tester.tap(find.byKey(const ValueKey('live-read-mealie')));
    await tester.pumpAndSettle();
    expect(source.seenBase, 'https://mealie.example.com');
    expect(source.seenKey, 'tok');

    expect(find.text('3 recipes'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('live-run-import')));
    await tester.pumpAndSettle();

    expect(find.text('x: bad'), findsOneWidget);
    expect(find.byKey(const ValueKey('live-view')), findsOneWidget);
    expect(find.text('View recipes'), findsOneWidget);
  });

  testWidgets('asks before sending a key over plain http', (tester) async {
    final source = await _pump(tester, LiveSourceId.wallos);
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), '192.168.1.5:8282');
    await tester.enterText(fields.at(1), 'k');
    await tester.tap(find.byKey(const ValueKey('live-read-wallos')));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
    expect(source.seenBase, isNull);

    await tester.tap(find.byIcon(Icons.lock_open_rounded));
    await tester.pumpAndSettle();
    expect(source.seenBase, 'http://192.168.1.5:8282');
  });

  testWidgets('Firefly also offers its CSV export', (tester) async {
    await _pump(tester, LiveSourceId.firefly);
    expect(find.byKey(const ValueKey('live-firefly-file')), findsOneWidget);
    await _pump(tester, LiveSourceId.grocy);
    expect(find.byKey(const ValueKey('live-firefly-file')), findsNothing);
  });
}
