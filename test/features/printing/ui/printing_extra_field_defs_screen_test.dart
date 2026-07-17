import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_extra_field_defs_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_extra_field_defs_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

Widget _wrap({required PrintingExtraFieldDefsController controller}) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (c, s) => const PrintingExtraFieldDefsScreen(),
      ),
    ],
  );
  return ProviderScope(
    overrides: [
      dioProvider.overrideWithValue(_MockDio()),
      printingExtraFieldDefsControllerProvider.overrideWith(
        (ref) => controller,
      ),
    ],
    child: MaterialApp.router(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    ),
  );
}

PrintingRepository _repo() => PrintingRepository(_MockDio());

class _StubDefs extends PrintingExtraFieldDefsController {
  _StubDefs({
    required super.repository,
    required super.cancelToken,
    required List<ExtraFieldDefOut> seed,
  }) : super() {
    state = state.copyWith(
      status: seed.isEmpty
          ? PrintingExtraFieldDefsStatus.empty
          : PrintingExtraFieldDefsStatus.loaded,
      defs: seed,
    );
  }

  ExtraFieldDefCreate? lastCreate;
  String? lastDeleteId;
  String? lastEntitySwitch;

  @override
  Future<void> setEntityType(String entityType) async {
    if (entityType == state.entityType) return;
    lastEntitySwitch = entityType;
    state = state.copyWith(
      entityType: entityType,
      defs: _seedByEntity(entityType),
      status: PrintingExtraFieldDefsStatus.loaded,
    );
  }

  @override
  Future<ExtraFieldDefOut> createExtraFieldDef(
    ExtraFieldDefCreate request,
  ) async {
    lastCreate = request;
    final created = ExtraFieldDefOut(
      id: 'def-new-${DateTime.now().microsecondsSinceEpoch}',
      entityType: request.entityType,
      name: request.name,
      fieldType: request.fieldType,
      sortOrder: request.sortOrder,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    state = state.copyWith(
      defs: [...state.defs, created],
      mutationStatus: PrintingExtraFieldDefsMutationStatus.success,
    );
    return created;
  }

  @override
  Future<void> deleteExtraFieldDef(String id) async {
    lastDeleteId = id;
    state = state.copyWith(
      defs: state.defs.where((d) => d.id != id).toList(growable: false),
      mutationStatus: PrintingExtraFieldDefsMutationStatus.success,
    );
  }
}

List<ExtraFieldDefOut> _seedByEntity(String entityType) {
  if (entityType == 'manufacturer') {
    return const [
      ExtraFieldDefOut(
        id: 'def-mfr-1',
        entityType: 'manufacturer',
        name: 'Country',
        fieldType: 'text',
        createdAt: _epoch,
        updatedAt: _epoch,
      ),
    ];
  }
  if (entityType == 'filament') {
    return const [
      ExtraFieldDefOut(
        id: 'def-fil-1',
        entityType: 'filament',
        name: 'Diameter tolerance',
        fieldType: 'number',
        unit: 'mm',
        createdAt: _epoch,
        updatedAt: _epoch,
      ),
    ];
  }
  return const [
    ExtraFieldDefOut(
      id: 'def-spool-1',
      entityType: 'spool',
      name: 'Storage location',
      fieldType: 'select',
      choices: ['Box A', 'Box B'],
      createdAt: _epoch,
      updatedAt: _epoch,
    ),
  ];
}

const _epoch = _Epoch();

class _Epoch implements DateTime {
  const _Epoch();
  @override
  dynamic noSuchMethod(Invocation i) => DateTime.fromMillisecondsSinceEpoch(0);
}

void main() {
  testWidgets('renders list with entity segment + create flow', (tester) async {
    final controller = _StubDefs(
      repository: _repo(),
      cancelToken: CancelToken(),
      seed: _seedByEntity('spool'),
    );

    await tester.pumpWidget(_wrap(controller: controller));
    await tester.pumpAndSettle();

    // Default entity = spool → seeded row visible.
    expect(find.text('Storage location'), findsOneWidget);
    expect(find.text('select'), findsOneWidget);
    // Filament/manufacturer rows hidden.
    expect(find.text('Diameter tolerance'), findsNothing);
    expect(find.text('Country'), findsNothing);

    // ── Segment switch to manufacturer ────────────────────────────
    await tester.tap(find.text('Manufacturers'));
    await tester.pumpAndSettle();

    expect(controller.lastEntitySwitch, 'manufacturer');
    expect(find.text('Country'), findsOneWidget);

    // Switch back to spool
    await tester.tap(find.text('Spools'));
    await tester.pumpAndSettle();

    expect(controller.lastEntitySwitch, 'spool');
    expect(find.text('Storage location'), findsOneWidget);

    // ── CREATE a new field on spool ───────────────────────────────
    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pumpAndSettle();

    expect(find.text('Create Extra Field'), findsOneWidget);
    expect(find.text('Entity: spool'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('extraFieldName')),
      'Color code',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('extraFieldSubmitBtn')));
    await tester.pumpAndSettle();

    expect(controller.lastCreate, isNotNull);
    expect(controller.lastCreate!.entityType, 'spool');
    expect(controller.lastCreate!.name, 'Color code');
    expect(controller.lastCreate!.fieldType, 'text');
  });

  testWidgets('empty state for an entity with no defs', (tester) async {
    final controller = _StubDefs(
      repository: _repo(),
      cancelToken: CancelToken(),
      seed: _seedByEntity('filament'),
    );

    await tester.pumpWidget(_wrap(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('Diameter tolerance'), findsOneWidget);
    expect(find.textContaining('number'), findsAtLeastNWidgets(1));
    expect(find.textContaining('mm'), findsAtLeastNWidgets(1));
  });
}
