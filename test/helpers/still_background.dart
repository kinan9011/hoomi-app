import 'package:flutter_test/flutter_test.dart';

/// `GlassBackground` (in `HoomiApp`'s builder) drifts its blobs forever, so
/// `pumpAndSettle` never settles on a full app. Call from `setUp` of tests
/// that pump `HoomiApp`: turns reduce-motion on for the current test.
void stillGlassBackground() {
  final d = TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher;
  d.accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
    disableAnimations: true,
  );
  addTearDown(d.clearAccessibilityFeaturesTestValue);
}
