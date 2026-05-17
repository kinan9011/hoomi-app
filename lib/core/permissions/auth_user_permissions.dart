import 'package:hoomi_app/features/auth/models/auth_models.dart';

extension AuthUserPermissions on AuthUser {
  bool can(String permission) => throw UnimplementedError();
  bool canAny(List<String> perms) => throw UnimplementedError();
}
