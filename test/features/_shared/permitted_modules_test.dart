import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/routing/auth_redirect.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';

AuthUser _user({List<String> permissions = const [], bool superuser = false}) =>
    AuthUser(
      id: 'u1',
      name: 'U',
      email: 'u@example.com',
      isSuperuser: superuser,
      isBlocked: false,
      defaultGroupId: 'g1',
      isOwner: false,
      permissions: permissions,
      groupRole: '',
    );

class _Auth extends AuthController {
  _Auth(AuthUser user, {required super.read})
    : super(tokenStore: AuthTokenStore(const FlutterSecureStorage())) {
    state = AuthState(status: AuthStatus.authenticated, user: user);
  }
}

Set<String> _permitted(AuthUser user) {
  final container = ProviderContainer(
    overrides: [
      enabledModulesProvider.overrideWithValue({'inventory', 'reports'}),
      authControllerProvider.overrideWith((ref) => _Auth(user, read: ref.read)),
    ],
  );
  addTearDown(container.dispose);
  return container.read(permittedModulesProvider);
}

void main() {
  test('reports is hidden without reports:view', () {
    expect(_permitted(_user()), {'inventory'});
  });

  test('reports stays with reports:view or as superuser', () {
    expect(_permitted(_user(permissions: ['reports:view'])), {
      'inventory',
      'reports',
    });
    expect(_permitted(_user(superuser: true)), {'inventory', 'reports'});
  });

  test('the route guard sends a hidden module to the dashboard', () {
    expect(moduleRedirectForPath('/reports', {'inventory'}), isNotNull);
    expect(moduleRedirectForPath('/reports', {'inventory', 'reports'}), isNull);
  });
}
