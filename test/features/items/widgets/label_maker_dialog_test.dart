import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/features/items/ui/widgets/label_maker_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _MockDio extends Mock implements Dio {}

void main() {
  setUpAll(() {
    registerFallbackValue(Options());
    registerFallbackValue(RequestOptions(path: ''));
  });

  late _MockDio dio;

  setUp(() {
    dio = _MockDio();
    when(
      () => dio.get<List<int>>(any(), options: any(named: 'options')),
    ).thenThrow(Exception('network disabled in test'));
  });

  Future<void> pumpDialog(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [dioProvider.overrideWithValue(dio)],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (ctx) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () => LabelMakerDialog.show(
                    ctx,
                    qrPayload: 'A-101',
                    title: 'Workshop Lamp',
                    labelPath: '/api/v1/labelmaker/asset/A-101',
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('opens without TabController assertion', (tester) async {
    await pumpDialog(tester);
    expect(tester.takeException(), isNull);
    expect(find.byType(TabBar), findsOneWidget);
    expect(find.byType(Tab), findsNWidgets(2));
  });
}
