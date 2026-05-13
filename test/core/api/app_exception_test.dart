import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';

void main() {
  group('ValidationException', () {
    test('stores field errors', () {
      final exception = ValidationException(
        message: 'Validation failed',
        fieldErrors: const {
          'email': ['is required'],
          'password': ['is too short'],
        },
      );

      expect(exception.message, 'Validation failed');
      expect(exception.fieldErrors, {
        'email': ['is required'],
        'password': ['is too short'],
      });
    });
  });

  group('SessionExpiredException', () {
    test('toString includes class name and message', () {
      final exception = SessionExpiredException(message: 'Session expired');

      expect(exception.toString(), 'SessionExpiredException: Session expired');
    });
  });
}
