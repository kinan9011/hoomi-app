import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  group('InvitesController', () {
    test('INV-01: InvitesController loads invitation list on init',
        () => fail('INV-01: not implemented'));

    test(
        'INV-02: InvitesController.createInvitation() calls createInvitation on repo',
        () => fail('INV-02: not implemented'));

    test(
        'INV-03: InvitesController.deleteInvitation() calls deleteInvitation on repo',
        () => fail('INV-03: not implemented'));
  });
}
