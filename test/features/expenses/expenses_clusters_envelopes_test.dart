import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass_buttons.dart';
import 'package:hoomi_app/features/expenses/data/clusters_controller.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/expenses_v23_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_clusters_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_envelopes_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(Widget child, ExpensesRepository repo) {
  return ProviderScope(
    overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp(
      theme: ThemeData(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: child,
    ),
  );
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo() : super(Dio());

  List<MerchantClusterOut> clusters = const [];
  Map<String, Completer<List<MerchantClusterOut>>> clusterCompleters = {};
  List<EnvelopeOutV2> envelopes = const [];
  final List<String?> envelopeFilters = [];
  EnvelopeCreate? created;
  int rejectCalls = 0;

  @override
  Future<List<MerchantClusterOut>> fetchClusters({
    String? status,
    CancelToken? cancelToken,
  }) {
    final c = clusterCompleters[status];
    if (c != null) return c.future;
    return Future.value(clusters);
  }

  @override
  Future<MerchantClusterOut> rejectCluster(
    String id, {
    CancelToken? cancelToken,
  }) async {
    rejectCalls++;
    return MerchantClusterOut(id: id, status: 'rejected');
  }

  @override
  Future<List<CategoryOut>> fetchCategories({CancelToken? cancelToken}) async =>
      const [];

  @override
  Future<List<EnvelopeOutV2>> fetchEnvelopes({
    String? status,
    CancelToken? cancelToken,
  }) async {
    envelopeFilters.add(status);
    return envelopes;
  }

  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async =>
      const [AccountOut(id: 'acc-1', name: 'Checking', currency: 'usd')];

  @override
  Future<EnvelopeOutV2> createEnvelope(
    EnvelopeCreate request, {
    CancelToken? cancelToken,
  }) async {
    created = request;
    return EnvelopeOutV2(id: 'env-new', name: request.name);
  }
}

void main() {
  group('Merchant clusters', () {
    const pending = MerchantClusterOut(
      id: 'cl-1',
      canonicalName: 'Amazon',
      memberCount: 3,
      transactionCount: 12,
      sampleMerchants: ['AMZN Mktp', 'Amazon.de', 'AMAZON EU'],
    );

    testWidgets('pending card offers Reject / Accept with real labels', (
      tester,
    ) async {
      final repo = _FakeRepo()..clusters = const [pending];
      await tester.pumpWidget(_wrap(const ExpensesClustersScreen(), repo));
      await tester.pumpAndSettle();
      expect(find.text('Amazon'), findsOneWidget);
      expect(find.text('Reject'), findsOneWidget);
      expect(find.text('Accept'), findsOneWidget);
      // Status filter chips are localized, not raw wire values.
      expect(find.text('Pending'), findsOneWidget);
      expect(find.text('pending'), findsNothing);
    });

    testWidgets('reject asks for confirmation before calling the API', (
      tester,
    ) async {
      final repo = _FakeRepo()..clusters = const [pending];
      await tester.pumpWidget(_wrap(const ExpensesClustersScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reject'));
      await tester.pumpAndSettle();
      expect(find.text('Reject this cluster?'), findsOneWidget);
      expect(repo.rejectCalls, 0);
      // Confirm via the sheet's destructive button.
      await tester.tap(find.text('Reject').last);
      await tester.pumpAndSettle();
      expect(repo.rejectCalls, 1);
      expect(find.text('Cluster rejected'), findsOneWidget);
    });

    test(
      'a slow response for an old filter does not overwrite a newer one',
      () async {
        final repo = _FakeRepo();
        final slow = Completer<List<MerchantClusterOut>>();
        repo.clusterCompleters['pending'] = slow;
        repo.clusterCompleters['accepted'] = Completer()
          ..complete(const [
            MerchantClusterOut(id: 'a', canonicalName: 'A', status: 'accepted'),
          ]);
        final c = ClustersListController(
          repository: repo,
          cancelToken: CancelToken(),
        );
        final first = c.load(); // pending, still in flight
        c.setStatusFilter('accepted');
        await Future<void>.delayed(Duration.zero);
        slow.complete(const [pending]);
        await first;
        expect(c.state.statusFilter, 'accepted');
        expect(c.state.clusters.single.id, 'a');
      },
    );
  });

  group('Envelopes', () {
    testWidgets(
      'list shows create FAB on the routed screen and formats cents',
      (tester) async {
        final repo = _FakeRepo()
          ..envelopes = const [
            EnvelopeOutV2(
              id: 'e1',
              name: 'Vacation',
              kind: 'goal',
              currency: 'EUR',
              currentBalance: '12550',
              targetAmount: '50000',
            ),
          ];
        // The route factory passes showAppBar: true.
        await tester.pumpWidget(
          _wrap(const ExpensesEnvelopesScreen(showAppBar: true), repo),
        );
        await tester.pumpAndSettle();
        expect(find.byType(HFab), findsOneWidget);
        expect(find.text('Vacation'), findsOneWidget);
        expect(find.text('€125.50'), findsOneWidget);
        expect(find.text('Target: €500.00'), findsOneWidget);
        // Default filter = backend default (all but archived), not 'active'.
        expect(repo.envelopeFilters.first, '');
      },
    );

    testWidgets('form validates and submits major units as cents', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      final repo = _FakeRepo();
      await tester.pumpWidget(_wrap(const ExpensesEnvelopeFormScreen(), repo));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Required'), findsWidgets);
      expect(find.text('Enter an amount greater than 0'), findsNWidgets(2));
      expect(find.text('Pick a due date'), findsOneWidget);
      expect(repo.created, isNull);

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'Vacation');
      await tester.enterText(fields.at(1), '1.234,50');
      // Open the account dropdown and pick the only account.
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Checking (USD)').last);
      await tester.pumpAndSettle();
      await tester.enterText(fields.at(3), '20');
      await tester.tap(find.text('Due date'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      final req = repo.created!;
      expect(req.targetAmount, '123450');
      expect(req.amountPerOccurrence, '2000');
      expect(req.fundingAccountId, 'acc-1');
      // Currency follows the funding account.
      expect(req.currency, 'USD');
    });

    test('EnvelopeCreate sends RFC 3339 dates (Go time.Time)', () {
      final json = EnvelopeCreate(
        name: 'n',
        kind: 'goal',
        targetAmount: '1',
        currency: 'EUR',
        fundingAccountId: 'a',
        dueDate: DateTime(2026, 7, 1),
        cadence: 'monthly',
        amountPerOccurrence: '1',
      ).toJson();
      expect(json['dueDate'], '2026-07-01T00:00:00Z');
    });
  });
}
