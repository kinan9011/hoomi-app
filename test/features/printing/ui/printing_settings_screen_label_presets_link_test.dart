// ignore_for_file: prefer_const_constructors
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';

void main() {
  test('label presets route is registered at /3d-printing/label-presets', () {
    expect(Routes.printingLabelPresets_, '/3d-printing/label-presets');
  });

  test('label presets RouteSpec is generated with back-button chrome', () {
    final spec = routeManifest.firstWhere(
      (r) => r.id == 'printingLabelPresets',
      orElse: () => throw StateError('missing'),
    );
    expect(spec.path, '/3d-printing/label-presets');
    expect(spec.showBackButton, isTrue);
    expect(spec.showDrawer, isFalse);
    expect(spec.parent, 'printingRoot');
  });
}
