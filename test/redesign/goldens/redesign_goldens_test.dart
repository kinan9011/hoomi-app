// Wave 12 / Task 12.5: golden images of the key redesign screens at the
// prototype artboard sizes (phone 402×874, desktop 1440×900), pinned clock
// 2026-10-19 09:00, Plus Jakarta Sans, reduce motion. See golden_helper.dart.
//
// Regenerate: flutter test --update-goldens test/redesign/goldens

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/calendar/ui/calendar_screen.dart';
import 'package:hoomi_app/features/dashboard/ui/dashboard_screen.dart';
import 'package:hoomi_app/features/expenses/ui/money_hub_screen.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/shell/widgets/desk_sidebar.dart';
import 'package:hoomi_app/features/shell/widgets/glass_bottom_bar.dart';
import 'package:hoomi_app/features/shell/widgets/glass_drawer.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/shell/widgets/notification_bell.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_list_detail_screen.dart';

import '../redesign_screens.dart';
import 'golden_fixtures.dart';
import 'golden_helper.dart';

const _home = '/dashboard';

/// Home inside the compact shell as `AdaptiveShell` lays it out: the shell's
/// Home top bar (menu; search, bell, Add), the drawer, and the bottom bar
/// taking its own space under the page.
Widget _phoneHome() => const Scaffold(
  backgroundColor: Colors.transparent,
  appBar: GlassTopBar(
    actions: [ShellSearchButton(), NotificationBell(), ShellAddButton()],
  ),
  drawer: GlassDrawer(currentRoute: _home),
  body: DashboardScreen(),
  bottomNavigationBar: GlassBottomBar(currentRoute: _home),
);

/// Home beside the expanded desk sidebar (`AdaptiveShell` ≥ 1200 px).
Widget _deskHome() => const Scaffold(
  backgroundColor: Colors.transparent,
  body: SafeArea(
    top: false,
    child: Row(
      children: [
        DeskSidebar(currentRoute: _home, showActions: true),
        Expanded(child: DashboardScreen()),
      ],
    ),
  ),
);

class _Groups extends SettingsRepository {
  _Groups() : super(Dio());

  @override
  Future<List<GroupInfo>> fetchAllGroups({CancelToken? cancelToken}) async =>
      const [GroupInfo(id: 'g', name: 'Becker home')];
}

/// [homeOverrides] plus what the drawer / desk sidebar read.
Future<List<Override>> _shellHomeOverrides() async => [
  ...await homeOverrides(),
  enabledModulesProvider.overrideWith(
    (ref) => ref.watch(usableModulesProvider),
  ),
  activeGroupIdProvider.overrideWith((ref) => 'g'),
  settingsRepositoryProvider.overrideWithValue(_Groups()),
];

const _userName = 'Anna-Maria Hohenzollern';

Future<void> _pumpHome(
  WidgetTester tester, {
  required Widget Function() body,
  Size size = kGoldenPhone,
  AppearanceState? look,
}) async {
  await pumpGolden(
    tester,
    body: body,
    overrides: await _shellHomeOverrides(),
    size: size,
    look: look,
  );
  await pinHomeHeader(tester, _userName);
}

Future<void> _screen(
  WidgetTester tester,
  String golden,
  Widget Function() body,
  Future<List<Override>> Function() overrides,
) async {
  await pumpGolden(tester, body: body, overrides: await overrides());
  await expectGolden(golden);
  await unmountGolden(tester);
}

void main() {
  setUpGoldens();

  group('Home', () {
    testGolden('Frost light', (tester) async {
      await _pumpHome(tester, body: _phoneHome);
      await expectGolden('home_frost_light');
      await unmountGolden(tester);
    });

    testGolden('Aurora dark', (tester) async {
      await _pumpHome(tester, body: _phoneHome, look: kAurora);
      await expectGolden('home_aurora_dark');
      await unmountGolden(tester);
    });
  });

  group('bottom bar', () {
    for (final style in HoomiBarStyle.values) {
      testGolden(style.name, (tester) async {
        await _pumpHome(
          tester,
          body: _phoneHome,
          look: kFrost.copyWith(barStyle: style),
        );
        await expectBottomGolden(tester, 'bottom_bar_${style.name}');
        await unmountGolden(tester);
      });
    }
  });

  testGolden('desktop shell 1440×900', (tester) async {
    await _pumpHome(tester, body: _deskHome, size: kGoldenDesk);
    await expectGolden('desktop_shell');
    await unmountGolden(tester);
  });

  testGolden('Items list', (tester) async {
    await _screen(
      tester,
      'items_list',
      itemsListScreen.build,
      itemsListScreen.overrides,
    );
  });

  testGolden('Item detail', (tester) async {
    await _screen(
      tester,
      'item_detail',
      itemDetailScreen.build,
      itemDetailScreen.overrides,
    );
  });

  testGolden('Pantry', (tester) async {
    await _screen(tester, 'pantry', pantryScreen.build, pantryScreen.overrides);
  });

  testGolden('Shopping list', (tester) async {
    await _screen(
      tester,
      'shopping_list',
      () => const ShoppingListDetailScreen(
        listId: kGoldenListId,
        showAppBar: true,
      ),
      shoppingListOverrides,
    );
  });

  testGolden('Money hub', (tester) async {
    await _screen(
      tester,
      'money_hub',
      () => const MoneyHubScreen(),
      moneyHubGoldenOverrides,
    );
  });

  testGolden('Calendar', (tester) async {
    await _screen(
      tester,
      'calendar',
      () => const CalendarScreen(),
      calendarOverrides,
    );
  });

  testGolden('Look & feel', (tester) async {
    await _screen(
      tester,
      'look_and_feel',
      lookAndFeelScreen.build,
      lookAndFeelScreen.overrides,
    );
  });
}
