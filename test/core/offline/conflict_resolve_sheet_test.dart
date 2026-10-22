import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_record_store_provider.dart';
import 'package:hoomi_app/core/offline/conflict_resolution_service.dart';
import 'package:hoomi_app/core/offline/conflict_review_providers.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/offline_database_provider.dart';
import 'package:hoomi_app/core/offline/outbox_controller.dart';
import 'package:hoomi_app/core/offline/outbox_controller_provider.dart';
import 'package:hoomi_app/core/offline/outbox_operation.dart';
import 'package:hoomi_app/core/offline/ui/conflict_resolve_sheet.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/items/models/item_models.dart'
    show TemplateUpdateBody;
import 'package:hoomi_app/l10n/app_localizations.dart';

const _groupId = 1;

void main() {
  late AppDatabase db;
  late ProviderContainer container;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
  });

  /// Parks a template update conflict (`name`, `notes` differ) and returns
  /// its summary.
  Future<ConflictRecordSummary> parkTemplate({
    bool serverDeleted = false,
  }) async {
    final outbox = container.read(outboxControllerProvider);
    final row = await outbox.enqueue(
      entityType: 'template',
      entityId: 'tpl',
      operation: OutboxOperation.update,
      payload: {
        'id': 'tpl',
        'request': const TemplateUpdateBody(
          name: 'My name',
          notes: 'My notes',
        ).toJson(),
      },
      baselineVersion: 2,
    );
    await outbox.parkConflict(
      row,
      kind: serverDeleted
          ? ConflictKind.serverDeletedLocalEdited
          : ConflictKind.versionConflict,
      current: serverDeleted
          ? null
          : {
              'id': 'tpl',
              'name': 'Server name',
              'notes': 'Server notes',
              'version': 4,
            },
    );
    final record =
        (await container
                .read(conflictRecordStoreProvider)
                .pendingForGroup(groupId: _groupId))
            .single;
    return ConflictRecordSummary.fromConflictRecord(record);
  }

  Future<void> pumpSheet(
    WidgetTester tester,
    ConflictRecordSummary summary, {
    double textScale = 1,
  }) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.buildTheme(
            state: AppearanceState(),
            brightness: Brightness.light,
          ),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConflictResolveSheet(summary: summary),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  void makeContainer() {
    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        outboxActiveGroupIdProvider.overrideWith((ref) => _groupId),
        // No sync engine in a widget test: resolving just re-queues the row.
        conflictResolutionServiceProvider.overrideWith(
          (ref) => ConflictResolutionService(
            db: db,
            outbox: ref.watch(outboxControllerProvider),
            store: ref.watch(conflictRecordStoreProvider),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
  }

  AppLocalizations l10nOf(WidgetTester tester) =>
      AppLocalizations.of(tester.element(find.byType(ConflictResolveSheet)))!;

  testWidgets('shows the field diff and the three actions (320dp, 2x text)', (
    tester,
  ) async {
    makeContainer();
    late ConflictRecordSummary summary;
    await tester.runAsync(() async => summary = await parkTemplate());
    await pumpSheet(tester, summary, textScale: 2);

    final l10n = l10nOf(tester);
    expect(tester.takeException(), isNull);
    // Both differing fields, with both sides' values.
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Notes'), findsOneWidget);
    expect(find.textContaining('My name', findRichText: true), findsWidgets);
    expect(
      find.textContaining('Server name', findRichText: true),
      findsWidgets,
    );
    // Per-field Mine / Server toggles.
    expect(find.text(l10n.conflictFieldMine), findsNWidgets(2));
    // The three resolve actions.
    expect(find.text(l10n.conflictKeepMine), findsOneWidget);
    expect(find.text(l10n.conflictKeepServer), findsOneWidget);
    expect(find.text(l10n.conflictMerge), findsOneWidget);
  });

  testWidgets('Keep mine re-queues the write on the server version', (
    tester,
  ) async {
    makeContainer();
    late ConflictRecordSummary summary;
    await tester.runAsync(() async => summary = await parkTemplate());
    await pumpSheet(tester, summary);

    await tester.ensureVisible(find.text(l10nOf(tester).conflictKeepMine));
    await tester.tap(find.text(l10nOf(tester).conflictKeepMine));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();

    final row = await tester.runAsync(
      () async => (await db.select(db.outboxEntries).get()).single,
    );
    expect(row!.status, 'pending');
    expect(row.baselineVersion, 4);
    final record = await tester.runAsync(
      () => container.read(conflictRecordStoreProvider).byId(summary.id),
    );
    expect(record!.winner, 'local');
  });

  testWidgets('Merge sends the per-field picks', (tester) async {
    makeContainer();
    late ConflictRecordSummary summary;
    await tester.runAsync(() async => summary = await parkTemplate());
    await pumpSheet(tester, summary);
    final l10n = l10nOf(tester);

    // Take the server's name; keep my notes.
    final serverPick = find.text(l10n.conflictFieldServer).first;
    await tester.ensureVisible(serverPick);
    await tester.tap(serverPick);
    await tester.pump();
    await tester.ensureVisible(find.text(l10n.conflictMerge));
    await tester.tap(find.text(l10n.conflictMerge));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();

    final row = await tester.runAsync(
      () async => (await db.select(db.outboxEntries).get()).single,
    );
    final request =
        (jsonDecode(row!.payloadJson) as Map)['request']
            as Map<String, dynamic>;
    expect(request['name'], 'Server name');
    expect(request['notes'], 'My notes');
    expect(row.baselineVersion, 4);
  });

  testWidgets('Keep server drops the write', (tester) async {
    makeContainer();
    late ConflictRecordSummary summary;
    await tester.runAsync(() async => summary = await parkTemplate());
    await pumpSheet(tester, summary);

    await tester.ensureVisible(find.text(l10nOf(tester).conflictKeepServer));
    await tester.tap(find.text(l10nOf(tester).conflictKeepServer));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();

    final rows = await tester.runAsync(() => db.select(db.outboxEntries).get());
    expect(rows, isEmpty);
  });

  testWidgets('a deleted entity offers Discard (and no per-field diff)', (
    tester,
  ) async {
    makeContainer();
    late ConflictRecordSummary summary;
    await tester.runAsync(
      () async => summary = await parkTemplate(serverDeleted: true),
    );
    await pumpSheet(tester, summary);
    final l10n = l10nOf(tester);

    expect(find.text(l10n.conflictDiscard), findsOneWidget);
    expect(find.text(l10n.conflictKeepMine), findsNothing);
    expect(find.text(l10n.conflictMerge), findsNothing);

    await tester.tap(find.text(l10n.conflictDiscard));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    final rows = await tester.runAsync(() => db.select(db.outboxEntries).get());
    expect(rows, isEmpty);
  });
}
