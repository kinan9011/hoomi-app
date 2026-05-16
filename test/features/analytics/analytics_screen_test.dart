import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/analytics/data/analytics_controller.dart';
import 'package:hoomi_app/features/analytics/ui/analytics_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(Widget child, {List<Override> overrides = const []}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

void main() {
  // ANLT-06: AnalyticsScreen renders 7 section card titles
  testWidgets('ANLT-06: AnalyticsScreen renders 7 section card titles', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const AnalyticsScreen(),
        overrides: [
          analyticsControllerProvider.overrideWith(
            (ref) => AnalyticsController(
              repository: throw UnimplementedError('stub — no repo needed'),
            ),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();

    fail('not implemented yet — will pass after plan 05');
  });

  // ANLT-07: AnalyticsScreen shows retry button on section failure
  testWidgets('ANLT-07: AnalyticsScreen shows retry button on section failure', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const AnalyticsScreen(),
        overrides: [
          analyticsControllerProvider.overrideWith(
            (ref) => AnalyticsController(
              repository: throw UnimplementedError('stub — no repo needed'),
            ),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();

    fail('not implemented yet — will pass after plan 05');
  });

  // ANLT-08: Period chip tap updates selected period
  testWidgets('ANLT-08: period chip tap updates selected period', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const AnalyticsScreen(),
        overrides: [
          analyticsControllerProvider.overrideWith(
            (ref) => AnalyticsController(
              repository: throw UnimplementedError('stub — no repo needed'),
            ),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();

    fail('not implemented yet — will pass after plan 05');
  });
}
