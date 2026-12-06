import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transaction_pictures_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transaction_pictures.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  PictureOut pic(String id) => PictureOut(
    id: id,
    transactionId: 'tx1',
    groupId: 'g1',
    originalFilename: '$id.jpg',
    mimeType: 'image/jpeg',
    createdAt: null,
    updatedAt: null,
  );

  Widget wrap(TransactionPicturesState state) {
    return ProviderScope(
      overrides: [
        transactionPicturesControllerProvider(
          'tx1',
        ).overrideWith((ref) => _FakeController(state)),
      ],
      child: MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: const Scaffold(
          body: SingleChildScrollView(
            child: TransactionPicturesGallery(transactionId: 'tx1'),
          ),
        ),
      ),
    );
  }

  testWidgets('renders picture cards', (tester) async {
    await tester.pumpWidget(
      wrap(
        TransactionPicturesState(
          status: TransactionPicturesStatus.loaded,
          pictures: [pic('a'), pic('b')],
          txId: 'tx1',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('a.jpg'), findsOneWidget);
    expect(find.text('b.jpg'), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsNWidgets(2));
  });

  testWidgets('renders empty state', (tester) async {
    await tester.pumpWidget(
      wrap(
        const TransactionPicturesState(
          status: TransactionPicturesStatus.loaded,
          pictures: [],
          txId: 'tx1',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No pictures yet'), findsOneWidget);
    expect(find.byType(HPlaceholder), findsOneWidget);
  });

  testWidgets('delete shows confirmation dialog', (tester) async {
    await tester.pumpWidget(
      wrap(
        TransactionPicturesState(
          status: TransactionPicturesStatus.loaded,
          pictures: [pic('a')],
          txId: 'tx1',
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();

    expect(find.text('Remove Picture'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo() : super(Dio());
}

class _FakeController extends TransactionPicturesController {
  _FakeController(this._initial)
    : super(
        repository: _FakeRepo(),
        txId: _initial.txId,
        cancelToken: CancelToken(),
      ) {
    state = _initial;
  }

  final TransactionPicturesState _initial;

  @override
  Future<void> load() async {}
}
