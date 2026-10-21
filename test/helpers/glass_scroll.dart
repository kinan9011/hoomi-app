import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Glass screens scroll their content under the translucent top bar, so a
/// target revealed at the viewport's top edge sits behind the bar and a tap
/// lands on the bar. These reveal it centred instead.
extension GlassScroll on WidgetTester {
  /// [ensureVisible], centred in the viewport.
  Future<void> ensureCentered(FinderBase<Element> finder) =>
      Scrollable.ensureVisible(element(finder), alignment: 0.5);

  /// [scrollUntilVisible], then centred.
  Future<void> scrollUntilCentered(
    FinderBase<Element> finder,
    double delta, {
    FinderBase<Element>? scrollable,
    int maxScrolls = 50,
    Duration duration = const Duration(milliseconds: 50),
  }) async {
    await scrollUntilVisible(
      finder,
      delta,
      scrollable: scrollable,
      maxScrolls: maxScrolls,
      duration: duration,
    );
    await ensureCentered(finder);
    await pump();
  }
}
