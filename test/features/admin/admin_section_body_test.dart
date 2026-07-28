import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/admin/ui/widgets/admin_section_body.dart';

void main() {
  group('AdminSectionBody', () {
    for (final configuration in const [
      (
        name: 'narrow phone at 200 percent text',
        size: Size(320, 720),
        textScale: 2.0,
        direction: TextDirection.ltr,
      ),
      (
        name: 'tablet',
        size: Size(900, 1200),
        textScale: 1.0,
        direction: TextDirection.ltr,
      ),
      (
        name: 'desktop in Arabic RTL',
        size: Size(1440, 900),
        textScale: 1.5,
        direction: TextDirection.rtl,
      ),
    ]) {
      testWidgets('lays out without overflow on ${configuration.name}', (
        tester,
      ) async {
        tester.view.physicalSize = configuration.size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MaterialApp(
            home: MediaQuery(
              data: MediaQueryData(
                size: configuration.size,
                textScaler: TextScaler.linear(configuration.textScale),
                disableAnimations: true,
              ),
              child: Directionality(
                textDirection: configuration.direction,
                child: Scaffold(
                  body: AdminSectionBody(
                    title: 'Administration',
                    subtitle:
                        'Manage access, configuration, and instance data.',
                    slivers: [
                      SliverList.builder(
                        itemCount: 12,
                        itemBuilder: (_, index) => ListTile(
                          title: Text('Administrative item $index'),
                          subtitle: const Text(
                            'A localized description that may wrap.',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pump();

        expect(find.text('Administration'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
