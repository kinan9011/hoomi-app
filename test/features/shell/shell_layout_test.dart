import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';

List<(String, HomeBlockKind, HomeBlockSize?)> _shape(List<HomeBlock> bs) => [
  for (final b in bs) (b.id, b.kind, b.size),
];

void main() {
  const icon = HomeBlockKind.icon;
  const widget = HomeBlockKind.widget;
  const small = HomeBlockSize.small;
  const wide = HomeBlockSize.wide;

  test('json round-trip keeps blocks and sizes', () {
    final l = ShellLayout(
      barSlots: const ['food', 'expenses'],
      home: [
        HomeBlock.widget(kTodayBlockId, wide),
        HomeBlock.widget('inventory'),
        HomeBlock.icon('tags'),
        HomeBlock.widget('utilities.meterSummary', wide),
      ],
      sidebarPins: const ['food'],
      sidebarOrder: const ['wardrobe', 'food'],
      sidebarHidden: const ['reports'],
      updatedAt: 42,
    );
    final back = ShellLayout.fromJson(
      jsonDecode(jsonEncode(l.toJson())) as Map<String, dynamic>,
    );
    expect(back, l);
    expect(back.home[1].size, small);
  });

  test('icons preset starts with wide today then 13 icons in design order', () {
    expect(_shape(homePresetBlocks(HomePreset.icons)), [
      (kTodayBlockId, widget, wide),
      for (final id in [
        'inventory',
        'food',
        'shopping',
        'expenses',
        'maintenance',
        'calendar',
        'subscriptionTracker',
        'utilities',
        'recipes',
        'supplies',
        'wardrobe',
        'reports',
        'tags',
      ])
        (id, icon, null),
    ]);
  });

  test('widgets preset: food wide, inventory small, shopping small, expenses '
      'wide, maintenance small, calendar small, subscriptionTracker small, '
      'utilities small, then recipes/supplies/wardrobe/reports icons', () {
    expect(_shape(homePresetBlocks(HomePreset.widgets)), [
      ('food', widget, wide),
      ('inventory', widget, small),
      ('shopping', widget, small),
      ('expenses', widget, wide),
      ('maintenance', widget, small),
      ('calendar', widget, small),
      ('subscriptionTracker', widget, small),
      ('utilities', widget, small),
      ('recipes', icon, null),
      ('supplies', icon, null),
      ('wardrobe', icon, null),
      ('reports', icon, null),
    ]);
  });

  test('mix preset', () {
    expect(_shape(homePresetBlocks(HomePreset.mix)), [
      (kTodayBlockId, widget, wide),
      ('expenses', widget, small),
      for (final id in [
        'inventory',
        'food',
        'shopping',
        'maintenance',
        'calendar',
        'subscriptionTracker',
        'utilities',
        'recipes',
        'supplies',
        'wardrobe',
        'reports',
        'tags',
      ])
        (id, icon, null),
    ]);
  });

  test('unknown block kind in json is dropped, unknown id kept', () {
    final l = ShellLayout.fromJson({
      'home': [
        {'id': 'future.widget', 'kind': 'widget', 'size': 'wide'},
        {'id': 'food', 'kind': 'hologram'},
        {'id': 'tags', 'kind': 'icon'},
        {'id': 'expenses', 'kind': 'widget', 'size': 'huge'},
        'garbage',
      ],
    });
    expect(_shape(l.home), [
      ('future.widget', widget, wide),
      ('tags', icon, null),
      ('expenses', widget, null),
    ]);
  });

  test('default layout: frost bar, icons home, pins = bar, never edited', () {
    final l = defaultShellLayout();
    expect(l.barSlots, ['locations', 'food', 'shopping']);
    expect(l.sidebarPins, l.barSlots);
    expect(l.home, homePresetBlocks(HomePreset.icons));
    expect(l.updatedAt, 0);
    expect(l.barSlots.length, lessThanOrEqualTo(kMaxBarSlots));
  });
}
