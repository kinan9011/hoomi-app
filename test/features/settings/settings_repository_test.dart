import 'package:flutter_test/flutter_test.dart';

import '../../../lib/features/settings/data/settings_repository.dart';

void main() {
  group('SettingsRepository', () {
    test(
      'fetchProfile calls GET /api/v1/users/self and returns AuthUser',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock Dio, stub GET /api/v1/users/self response,
        // assert SettingsRepository.fetchProfile() returns AuthUser.
      },
    );

    test(
      'updateProfile calls PUT /api/v1/users/self then re-fetches via GET',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock Dio, stub PUT then GET responses,
        // assert updateProfile calls GET after PUT (not parsing PUT body).
      },
    );

    test(
      'changePassword calls PUT /api/v1/users/change-password with void response',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock Dio, stub PUT /api/v1/users/change-password 204 response,
        // assert changePassword completes without exception.
      },
    );

    test(
      'changePassword surfaces error when current password is wrong',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock Dio to throw DioException for wrong password,
        // assert SettingsRepository.changePassword throws AppException.
      },
    );
  });
}
