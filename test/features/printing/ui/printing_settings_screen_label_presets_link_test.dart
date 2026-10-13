// ignore_for_file: prefer_const_constructors
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';

void main() {
  test('label presets route is registered at /3d-printing/label-presets', () {
    expect(Routes.printingLabelPresets_, '/3d-printing/label-presets');
  });

  // The screen draws its own AppBar, so the shell adds no chrome.
  test('label presets RouteSpec is generated without shell chrome', () {
    final spec = routeManifest.firstWhere(
      (r) => r.id == 'printingLabelPresets',
      orElse: () => throw StateError('missing'),
    );
    expect(spec.path, '/3d-printing/label-presets');
    expect(spec.showBackButton, isFalse);
    expect(spec.showDrawer, isFalse);
    expect(spec.parent, 'printingRoot');
  });
}
