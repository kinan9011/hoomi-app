import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_pagination.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: Scaffold(body: child),
  );

  testWidgets('Next is disabled at last page', (tester) async {
    const query = TransactionQuery(page: 4, pageSize: 25);
    await tester.pumpWidget(
      wrap(
        TransactionPagination(
          query: query,
          totalCount: 100,
          onPageSizeChanged: (_) {},
          onPrev: () {},
          onNext: () {},
        ),
      ),
    );
    final nextBtn = tester.widget<HIconButton>(
      find.widgetWithIcon(HIconButton, Icons.chevron_right_rounded),
    );
    expect(nextBtn.onPressed, isNull);

    final prevBtn = tester.widget<HIconButton>(
      find.widgetWithIcon(HIconButton, Icons.chevron_left_rounded),
    );
    expect(prevBtn.onPressed, isNotNull);
  });

  testWidgets('Prev is disabled on first page', (tester) async {
    const query = TransactionQuery(page: 1, pageSize: 25);
    await tester.pumpWidget(
      wrap(
        TransactionPagination(
          query: query,
          totalCount: 100,
          onPageSizeChanged: (_) {},
          onPrev: () {},
          onNext: () {},
        ),
      ),
    );
    final prevBtn = tester.widget<HIconButton>(
      find.widgetWithIcon(HIconButton, Icons.chevron_left_rounded),
    );
    expect(prevBtn.onPressed, isNull);
  });
}
