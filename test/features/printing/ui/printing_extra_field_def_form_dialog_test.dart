import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_extra_field_defs_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_extra_field_def_form_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _Repo implements PrintingRepository {
  final created = <ExtraFieldDefCreate>[];

  @override
  Future<ExtraFieldDefOut> createExtraFieldDef(
    ExtraFieldDefCreate request, {
    CancelToken? cancelToken,
  }) async {
    created.add(request);
    return ExtraFieldDefOut(
      id: 'def-1',
      entityType: request.entityType,
      name: request.name,
      fieldType: request.fieldType,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    );
  }

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _app(_Repo repo, {Locale locale = const Locale('en')}) {
  return ProviderScope(
    overrides: [
      printingExtraFieldDefsControllerProvider.overrideWith(
        (ref) => PrintingExtraFieldDefsController(
          repository: repo,
          cancelToken: CancelToken(),
        ),
      ),
    ],
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(
        body: PrintingExtraFieldDefFormDialog(entityType: 'spool'),
      ),
    ),
  );
}

void main() {
  testWidgets('number default accepts a decimal comma and is normalized', (
    tester,
  ) async {
    final repo = _Repo();
    await tester.pumpWidget(_app(repo));

    await tester.enterText(find.byKey(const ValueKey('extraFieldName')), 'Ø');
    await tester.tap(find.byKey(const ValueKey('extraFieldType')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Number').last);
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('extraFieldDefault')),
      '1,75',
    );
    await tester.tap(find.byKey(const ValueKey('extraFieldSubmitBtn')));
    await tester.pumpAndSettle();

    expect(repo.created.single.defaultValue, '1.75');
    expect(repo.created.single.fieldType, 'number');
  });

  testWidgets('invalid number default and sort order block submit', (
    tester,
  ) async {
    final repo = _Repo();
    await tester.pumpWidget(_app(repo));

    await tester.enterText(find.byKey(const ValueKey('extraFieldName')), 'X');
    await tester.tap(find.byKey(const ValueKey('extraFieldType')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Number').last);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('extraFieldDefault')),
      'abc',
    );
    await tester.enterText(
      find.byKey(const ValueKey('extraFieldSortOrder')),
      '1.5',
    );
    await tester.tap(find.byKey(const ValueKey('extraFieldSubmitBtn')));
    await tester.pumpAndSettle();

    expect(repo.created, isEmpty);
    expect(find.text("This value doesn't match the field type"), findsOne);
    expect(find.text('Enter a whole number'), findsOne);
  });

  testWidgets('select needs a choice; a typed-but-unadded choice is kept', (
    tester,
  ) async {
    final repo = _Repo();
    await tester.pumpWidget(_app(repo));

    await tester.enterText(find.byKey(const ValueKey('extraFieldName')), 'Hub');
    await tester.tap(find.byKey(const ValueKey('extraFieldType')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Single choice').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('extraFieldSubmitBtn')));
    await tester.pumpAndSettle();
    expect(repo.created, isEmpty);

    await tester.enterText(
      find.byKey(const ValueKey('extraFieldChoiceInput')),
      'Small',
    );
    await tester.tap(find.byKey(const ValueKey('extraFieldSubmitBtn')));
    await tester.pumpAndSettle();
    expect(repo.created.single.choices, ['Small']);
  });

  for (final locale in const [Locale('de'), Locale('ar')]) {
    testWidgets(
      'renders localized on a 320px phone at 2x text (${locale.languageCode})',
      (tester) async {
        tester.view.physicalSize = const Size(320, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(320, 800),
              textScaler: TextScaler.linear(2),
            ),
            child: _app(_Repo(), locale: locale),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        final l10n = lookupAppLocalizations(locale);
        expect(find.text(l10n.printingExtraFieldCreateTitle), findsOne);
        expect(find.text('Dismiss'), findsNothing);
        expect(find.text('Create Extra Field'), findsNothing);
      },
    );
  }
}
