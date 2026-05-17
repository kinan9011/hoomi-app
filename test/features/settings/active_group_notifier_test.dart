import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

void main() {
  late ProviderContainer container;

  final testGroup = GroupInfo(
    id: 'group-1',
    name: 'Test Group',
    currency: 'USD',
    warrantyAlertDays: 30,
  );

  setUp(() {
    container = ProviderContainer(
      overrides: [
        activeGroupNotifierProvider.overrideWith(
          (ref) => ActiveGroupNotifier(),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('ActiveGroupNotifier', () {
    test('COL-SW-01: setGroup() updates state to provided GroupInfo', () async {
      final notifier =
          container.read(activeGroupNotifierProvider.notifier);
      await notifier.setGroup(testGroup);

      final state = container.read(activeGroupNotifierProvider);
      expect(state?.id, testGroup.id);
      expect(state?.name, testGroup.name);
    });
  });
}
