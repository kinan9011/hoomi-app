import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/feature_placeholder_view.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('FeaturePlaceholderView renders title and body', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: FeaturePlaceholderView(
              icon: Icons.dashboard_outlined,
              title: 'Dashboard Coming Next',
              body:
                  'Your home inventory overview will appear here after the dashboard phase.',
            ),
          ),
        ),
      ),
    );

    expect(find.text('Dashboard Coming Next'), findsOneWidget);
    expect(
      find.text(
        'Your home inventory overview will appear here after the dashboard phase.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('FeaturePlaceholderView shows a disabled action button', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: FeaturePlaceholderView(
              icon: Icons.dashboard_outlined,
              title: 'Dashboard Coming Next',
              body: 'Body',
              actionLabel: 'Coming Soon',
            ),
          ),
        ),
      ),
    );

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });
}
