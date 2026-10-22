import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/auth/is_owner_provider.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/shell_route_harness.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<bool> read(AuthUser? user) async {
    final container = ProviderContainer(
      overrides: [
        authControllerProvider.overrideWith(
          (ref) => HarnessAuthController(read: ref.read, user: user),
        ),
      ],
    );
    addTearDown(container.dispose);
    return container.read(isOwnerProvider.future);
  }

  test('true for an owner user', () async {
    expect(await read(harnessUser.copyWith(isOwner: true)), isTrue);
  });

  test('false for a non-owner user', () async {
    expect(await read(harnessUser.copyWith(isOwner: false)), isFalse);
  });

  test('false when signed out', () async {
    expect(await read(null), isFalse);
  });
}
