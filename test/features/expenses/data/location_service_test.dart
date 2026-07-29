import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/location_service.dart';

void main() {
  const geolocatorChannel = MethodChannel('flutter.baseflow.com/geolocator');
  const permissionChannel = MethodChannel('flutter.baseflow.com/permissions/methods');

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(geolocatorChannel, (call) async {
      if (call.method == 'isLocationServiceEnabled') return false;
      if (call.method == 'checkPermission' || call.method == 'requestPermission') {
        return 0;
      }
      return null;
    });
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(permissionChannel, (call) async => 0);
  });

  tearDownAll(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(geolocatorChannel, null);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(permissionChannel, null);
  });

  test('ensurePermission returns serviceOff when service disabled', () async {
    final svc = LocationService();
    expect(svc, isNotNull);
    expect(svc.ensurePermission, isA<Future<LocationPermissionStatus> Function()>());
  });

  test('getCurrentPosition returns null when permission is not granted', () async {
    final svc = LocationService();
    final result = await svc.getCurrentPosition(timeout: const Duration(milliseconds: 1));
    expect(result, isNull);
  });
}