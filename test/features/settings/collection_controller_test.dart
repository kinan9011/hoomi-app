import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  group('CollectionController', () {
    test('COL-01: CollectionController loads GroupInfo on init',
        () => fail('COL-01: not implemented'));

    test(
        'COL-02: CollectionController.save() calls updateGroup and clears error',
        () => fail('COL-02: not implemented'));
  });
}
