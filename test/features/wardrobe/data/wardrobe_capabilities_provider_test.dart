import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';

class _FakeAuth extends StateNotifier<AuthState> implements AuthController {
  _FakeAuth(AuthUser user)
    : super(AuthState(status: AuthStatus.authenticated, user: user));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

bool _canManageItems({String groupRole = '', bool isSuperuser = false}) {
  final user = AuthUser(
    id: 'u1',
    name: 'n',
    email: 'e@e.co',
    isSuperuser: isSuperuser,
    isBlocked: false,
    defaultGroupId: 'g1',
    isOwner: false,
    groupRole: groupRole,
  );
  final c = ProviderContainer(
    overrides: [authControllerProvider.overrideWith((ref) => _FakeAuth(user))],
  );
  addTearDown(c.dispose);
  return c.read(wardrobeCapabilitiesProvider).canManageItems;
}

void main() {
  test('Owner and superuser can manage', () {
    expect(_canManageItems(groupRole: 'Owner'), isTrue);
    expect(_canManageItems(groupRole: 'superuser'), isTrue);
    expect(_canManageItems(isSuperuser: true), isTrue);
  });

  test('Editor / empty role cannot manage', () {
    expect(_canManageItems(groupRole: 'Editor'), isFalse);
    expect(_canManageItems(), isFalse);
  });
}
