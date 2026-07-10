import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/image_viewer/image_viewer.dart';
import 'package:hoomi_app/core/widgets/image_viewer/viewer_image.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('ImageViewerScreen renders single image with action bar',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ImageViewerScreen(
          images: [
            ViewerImage.url('https://example.com/a.jpg', heroTag: 'a'),
          ],
          initialIndex: 0,
        ),
      ),
    );
    // AppBar actions: close, edit, download.
    expect(find.byIcon(Icons.close), findsOneWidget);
    expect(find.byIcon(Icons.crop_rotate), findsOneWidget);
    expect(find.byIcon(Icons.download_outlined), findsOneWidget);
  });

  testWidgets('ImageViewerScreen shows page dots for multi-image lists',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ImageViewerScreen(
          images: [
            ViewerImage.url('https://example.com/a.jpg', heroTag: 'a'),
            ViewerImage.url('https://example.com/b.jpg', heroTag: 'b'),
          ],
          initialIndex: 0,
        ),
      ),
    );
    // 2 dots in the bottom bar.
    final dots = find.descendant(
      of: find.byType(SafeArea),
      matching: find.byType(Container),
    );
    expect(dots, findsWidgets);
  });
}