import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_typography.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/empty_state_view.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/section_header.dart';
import 'package:hoomi_app/core/widgets/settings_card.dart';
import 'package:hoomi_app/core/widgets/settings_tile.dart';

import 'glass/glass_test_app.dart';

void main() {
  setUp(disableGoogleFontsInTests);

  testWidgets('SettingsTile renders an HRow with chevron', (tester) async {
    var taps = 0;
    await pumpGlass(
      tester,
      SettingsCard(
        children: [
          SettingsTile(
            title: 'Members',
            icon: Icons.group,
            onTap: () => taps++,
          ),
          const SettingsTile(
            title: 'Sign out',
            icon: Icons.logout,
            isDestructive: true,
          ),
        ],
      ),
    );
    expect(find.byType(HRow), findsNWidgets(2));
    expect(find.byType(GlassList), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right_rounded), findsWidgets);
    await tester.tap(find.text('Members'));
    expect(taps, 1);
    final danger = glassOf().danger.fg;
    final signOut = tester.widget<RichText>(
      find.byWidgetPredicate(
        (w) => w is RichText && w.text.toPlainText() == 'Sign out',
      ),
    );
    expect(signOut.text.style?.color, danger);
  });

  testWidgets('EmptyStateView action is an HButton', (tester) async {
    var taps = 0;
    await pumpGlass(
      tester,
      EmptyStateView(
        icon: Icons.inventory_2,
        title: 'No items here',
        subtitle: 'Add something new.',
        actionLabel: 'Add item',
        onAction: () => taps++,
      ),
    );
    expect(find.byType(GlassCard), findsOneWidget);
    expect(find.widgetWithText(HButton, 'Add item'), findsOneWidget);
    await tester.tap(find.text('Add item'));
    expect(taps, 1);
  });

  testWidgets('SectionHeader text is not uppercased', (tester) async {
    await pumpGlass(
      tester,
      SectionHeader(
        label: 'Recent items',
        actionLabel: 'See all',
        onAction: () {},
      ),
    );
    expect(find.text('Recent items'), findsOneWidget);
    expect(find.text('RECENT ITEMS'), findsNothing);
    expect(find.text('See all'), findsOneWidget);
  });

  testWidgets('ConfirmDeleteSheet confirm returns true', (tester) async {
    final results = <bool>[];
    var confirmed = 0;
    await pumpGlass(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () async => results.add(
            await ConfirmDeleteSheet.show(
              context,
              icon: Icons.delete_outline,
              title: 'Delete item?',
              description: 'This removes it for everyone.',
              onConfirm: () => confirmed++,
            ),
          ),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byType(HButton), findsNWidgets(2));
    await tester.tap(find.widgetWithText(HButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(results, [true]);
    expect(confirmed, 1);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Keep'));
    await tester.pumpAndSettle();
    expect(results, [true, false]);
    expect(confirmed, 1);
  });
}
