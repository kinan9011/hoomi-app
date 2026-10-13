import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/network/connectivity_service.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/offline_database_provider.dart';
import 'package:hoomi_app/core/offline/outbox_controller_provider.dart';
import 'package:hoomi_app/features/items/data/cached_items_repository_provider.dart';
import 'package:hoomi_app/features/items/data/group_id_hash.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';

void main() {
  late AppDatabase db;
  late ProviderContainer container;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        // Plain-Dart test: no binding for the connectivity platform channel.
        onlineStatusProvider.overrideWith((ref) => Stream.value(true)),
      ],
    );
  });

  tearDown(() async {
    container.dispose();
    await db.close();
  });

  test('active group is bridged into the outbox controller', () async {
    container.read(cachedItemsRepositoryProvider);

    container.read(activeGroupIdProvider.notifier).state = 'group-abc';
    await Future<void>.delayed(const Duration(milliseconds: 5));

    expect(
      container.read(outboxActiveGroupIdProvider),
      groupIdHash('group-abc'),
    );
  });

  test('clearing the active group resets the outbox group', () async {
    container.read(cachedItemsRepositoryProvider);

    container.read(activeGroupIdProvider.notifier).state = 'group-xyz';
    await Future<void>.delayed(const Duration(milliseconds: 5));
    expect(
      container.read(outboxActiveGroupIdProvider),
      groupIdHash('group-xyz'),
    );

    container.read(activeGroupIdProvider.notifier).state = null;
    await Future<void>.delayed(const Duration(milliseconds: 5));
    expect(container.read(outboxActiveGroupIdProvider), isNull);
  });
}
