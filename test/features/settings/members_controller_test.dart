import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  group('MembersController', () {
    test('MEM-01: MembersController loads member list on init',
        () => fail('MEM-01: not implemented'));

    test('MEM-02: MembersController.removeMember() calls removeMember on repo',
        () => fail('MEM-02: not implemented'));

    test(
        'MEM-03: MembersController.updateRole() calls updateMemberRole on repo',
        () => fail('MEM-03: not implemented'));

    test(
        'MEM-04: MembersController.removeMember() skips call if memberId == currentUserId',
        () => fail('MEM-04: not implemented'));
  });
}
