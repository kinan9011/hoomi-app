import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/features/search/data/recent_searches_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late RecentSearchesStore store;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    store = RecentSearchesStore();
  });

  group('RecentSearchesStore', () {
    test('SRCH-03a: load() returns empty list when no data stored', () async {
      final result = await store.load();
      expect(result, isEmpty);
    });

    test('SRCH-03b: add() stores a query and load() returns it', () async {
      await store.add('laptop');
      final result = await store.load();
      expect(result, ['laptop']);
    });

    test(
      'SRCH-03c: add() deduplicates — adding same query moves it to front',
      () async {
        await store.add('laptop');
        await store.add('phone');
        await store.add('laptop'); // move to front
        final result = await store.load();
        expect(result, ['laptop', 'phone']);
      },
    );

    test(
      'SRCH-03d: add() caps at 5 entries — adding 6th removes oldest',
      () async {
        await store.add('one');
        await store.add('two');
        await store.add('three');
        await store.add('four');
        await store.add('five');
        await store.add('six');
        final result = await store.load();
        expect(result.length, 5);
        expect(result.first, 'six');
        expect(result.contains('one'), isFalse);
      },
    );

    test(
      'SRCH-03e: clear() removes all entries, load() returns empty list',
      () async {
        await store.add('laptop');
        await store.add('phone');
        await store.clear();
        final result = await store.load();
        expect(result, isEmpty);
      },
    );

    test('add() dedupes case-insensitively and ignores blanks', () async {
      await store.add('milk');
      await store.add('  Milk ');
      await store.add('   ');
      expect(await store.load(), ['Milk']);
    });

    test('load() survives a corrupt stored value', () async {
      await SharedPreferencesAsync().setString(Env.keyRecentSearches, '{oops');
      expect(await store.load(), isEmpty);
      await store.add('lamp');
      expect(await store.load(), ['lamp']);
    });
  });
}
