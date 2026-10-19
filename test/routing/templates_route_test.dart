import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/screen_factories.dart';
import 'package:hoomi_app/features/templates/ui/template_detail_screen.dart';
import 'package:hoomi_app/features/templates/ui/templates_screen.dart';
import 'package:mocktail/mocktail.dart';

import 'helpers.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(<String, String>{});
  });

  test('RTE-6a: /templates route constant exists', () {
    expect(Routes.templatesRoot.path, equals('/templates'));
    expect(Routes.templatesRoot_, equals('/templates'));
  });

  test('RTE-6b: /templates/:id route constant exists with id param', () {
    expect(Routes.templateDetail.path, equals('/templates/:id'));
    expect(Routes.templateDetail_(id: 'abc-123'), equals('/templates/abc-123'));
  });

  testWidgets('screenFactories templatesRoot builds TemplatesScreen', (
    tester,
  ) async {
    final ctx = await _pumpContext(tester);
    final factory = screenFactories['templatesRoot'];
    expect(factory, isNotNull, reason: 'templatesRoot must be registered');
    expect(factory!(ctx, MockGoRouterState()), isA<TemplatesScreen>());
  });

  testWidgets(
    'screenFactories templateDetail passes parsed id into TemplateDetailScreen',
    (tester) async {
      final ctx = await _pumpContext(tester);
      final factory = screenFactories['templateDetail'];
      expect(factory, isNotNull, reason: 'templateDetail must be registered');
      final state = MockGoRouterState();
      when(() => state.pathParameters).thenReturn({'id': 'tpl-42'});
      final widget = factory!(ctx, state);
      expect(widget, isA<TemplateDetailScreen>());
      expect((widget as TemplateDetailScreen).templateId, equals('tpl-42'));
    },
  );

  test('routeManifest exposes templatesRoot and templateDetail', () {
    final ids = routeManifest.map((r) => r.id).toSet();
    expect(ids, contains('templatesRoot'));
    expect(ids, contains('templateDetail'));
  });
}

Future<BuildContext> _pumpContext(WidgetTester tester) async {
  late BuildContext ctx;
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (c) {
            ctx = c;
            return const SizedBox.shrink();
          },
        ),
      ),
    ),
  );
  return ctx;
}
