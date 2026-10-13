import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/module_card.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap(
  HoomiModule module, {
  Locale locale = const Locale('en'),
  double textScale = 1.0,
}) {
  return MaterialApp(
    theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    ),
    home: Scaffold(
      body: SizedBox(
        width: 110,
        height: 260,
        child: ModuleCard(
          module: module,
          enabled: false,
          locked: false,
          onToggle: () {},
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('shows the module description', (tester) async {
    await tester.pumpWidget(_wrap(HoomiModule.wardrobe));
    await tester.pump();

    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    expect(find.text(HoomiModule.wardrobe.description(l10n)), findsOneWidget);
  });

  testWidgets('shows a lock badge for a premium module, none for a free one', (
    tester,
  ) async {
    await tester.pumpWidget(_wrap(HoomiModule.wardrobe));
    await tester.pump();
    expect(
      find.byIcon(Icons.lock_outline),
      Env.paymentsEnabled ? findsOneWidget : findsNothing,
    );

    await tester.pumpWidget(_wrap(HoomiModule.maintenance));
    await tester.pump();
    expect(find.byIcon(Icons.lock_outline), findsNothing);
  });

  testWidgets('renders without overflow at 200% scale in Arabic', (
    tester,
  ) async {
    for (final module in HoomiModule.values) {
      await tester.pumpWidget(
        _wrap(module, locale: const Locale('ar'), textScale: 2.0),
      );
      await tester.pump();
      expect(
        tester.takeException(),
        isNull,
        reason: 'overflow for ${module.name}',
      );
    }
  });

  // Settings used a fixed 3-column, 1.1 aspect grid: on a 320dp phone every
  // core tile (label + description + "Always on" chip) overflowed.
  for (final scale in [1.0, 2.0]) {
    testWidgets('module grid fits on a 320dp phone in German at $scale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          locale: const Locale('de'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: Scaffold(
            body: Builder(
              builder: (context) => GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: moduleGridDelegate(context),
                itemCount: HoomiModule.values.length,
                itemBuilder: (_, i) => ModuleCard(
                  module: HoomiModule.values[i],
                  enabled: HoomiModule.values[i].isCore,
                  locked: HoomiModule.values[i].isCore,
                  onToggle: () {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('exposes on/off state to screen readers', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_wrap(HoomiModule.recipes));
    await tester.pump();
    expect(
      tester.getSemantics(find.byType(ModuleCard)),
      isSemantics(
        isButton: true,
        hasToggledState: true,
        isToggled: false,
        hasEnabledState: true,
        isEnabled: true,
      ),
    );
    handle.dispose();
  });
}
