import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/features/utilities/ui/utilities_contract_form_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeRepo extends UtilitiesRepository {
  _FakeRepo({this.validUntil, this.conflict = false}) : super(Dio());

  final DateTime? validUntil;
  final bool conflict;
  final updates = <MeterContractUpdate>[];

  @override
  Future<MeterContractOut> fetchContract(
    String contractId, {
    CancelToken? cancelToken,
  }) async => MeterContractOut(
    id: contractId,
    groupId: 'g1',
    meterId: 'm1',
    billingModel: BillingModel.perUnit,
    provider: 'Grid Co',
    currency: 'EUR',
    periodKind: PeriodKind.monthly,
    periodStart: DateTime(2026, 1, 1),
    validFrom: DateTime(2026, 1, 1),
    validUntil: validUntil,
    autoRenew: false,
    unitRate: 0.3,
  );

  @override
  Future<MeterContractOut> updateContract(
    String contractId,
    MeterContractUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updates.add(request);
    if (conflict) throw const ConflictException(message: 'overlaps');
    return fetchContract(contractId);
  }

  @override
  Future<List<MeterContractOut>> fetchContracts(
    String meterId, {
    CancelToken? cancelToken,
  }) async => const [];
}

Future<void> _pump(WidgetTester tester, _FakeRepo repo) async {
  final router = GoRouter(
    initialLocation: '/edit',
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const Text('home'),
        routes: [
          GoRoute(
            path: 'edit',
            builder: (_, _) => const UtilitiesContractFormScreen(
              meterId: 'm1',
              contractId: 'c1',
            ),
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [utilitiesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp.router(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _clearEndDateAndSave(WidgetTester tester) async {
  final clear = find.byIcon(Icons.clear);
  await tester.ensureVisible(clear);
  await tester.tap(clear);
  await tester.pump();
  await tester.tap(find.text('Save Changes'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('clearing an existing end date sends clearValidUntil', (
    tester,
  ) async {
    final repo = _FakeRepo(validUntil: DateTime(2026, 12, 31));
    await _pump(tester, repo);

    await _clearEndDateAndSave(tester);

    final sent = repo.updates.single;
    expect(sent.validUntil, isNull);
    expect(sent.toJson()['clearValidUntil'], isTrue);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('an open-ended contract saves without clearValidUntil', (
    tester,
  ) async {
    final repo = _FakeRepo();
    await _pump(tester, repo);

    await tester.tap(find.text('Save Changes'));
    await tester.pumpAndSettle();

    expect(repo.updates.single.clearValidUntil, isFalse);
  });

  testWidgets('an overlap 409 shows the overlap message', (tester) async {
    final repo = _FakeRepo(validUntil: DateTime(2026, 12, 31), conflict: true);
    await _pump(tester, repo);

    await _clearEndDateAndSave(tester);

    expect(
      find.text(
        'These dates overlap another contract on this meter. Change the '
        'dates or end the other contract first.',
      ),
      findsOneWidget,
    );
  });
}
