import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';

void main() {
  late Dio dio;
  late AuthRepository repository;

  setUp(() {
    dio = Dio(BaseOptions(baseUrl: 'http://localhost'));
    repository = AuthRepository(dio);
  });

  // OIDC-01
  test('fetchOidcProviders throws UnimplementedError (RED)', () async {
    expect(
      () => repository.fetchOidcProviders(),
      throwsA(isA<UnimplementedError>()),
    );
  });

  // FP-01
  test('forgotPassword throws UnimplementedError (RED)', () async {
    expect(
      () => repository.forgotPassword('user@test.com'),
      throwsA(isA<UnimplementedError>()),
    );
  });

  // BLK-REP-01
  test('submitUnblockRequest throws UnimplementedError (RED)', () async {
    expect(
      () => repository.submitUnblockRequest('my reason'),
      throwsA(isA<UnimplementedError>()),
    );
  });

  // BLK-REP-02
  test('fetchOidcProviders error handling throws UnimplementedError (RED)',
      () async {
    expect(
      () => repository.fetchOidcProviders(),
      throwsA(isA<UnimplementedError>()),
    );
  });

  // BLK-03
  test('submitUnblockRequest with reason throws UnimplementedError (RED)',
      () async {
    expect(
      () => repository.submitUnblockRequest('my reason'),
      throwsA(isA<UnimplementedError>()),
    );
  });
}
