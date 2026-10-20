import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/module_drawer.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

final _all = {for (final m in HoomiModule.values) m.id};
final _l10n = lookupAppLocalizations(const Locale('en'));

ModuleNavNode _node(List<ModuleNavNode> tree, HoomiModule m) =>
    tree.singleWhere((n) => n.module == m);

void main() {
  test('expenses node lists categories, budgets, envelopes, statistics…', () {
    final tree = moduleNavTree(usable: _all, permissions: null);
    final expenses = _node(tree, HoomiModule.expenses);
    expect(expenses.route, '/expenses');
    // Snapshot of the old ModuleNavigationTree's Expenses children, in
    // manifest order.
    expect(expenses.children.map((c) => c.route), [
      '/expenses/wallets',
      '/expenses/categories',
      '/expenses/transactions',
      '/expenses/budgets',
      '/expenses/tags',
      '/expenses/templates',
      '/expenses/statistics',
      '/expenses/format',
      '/expenses/settings',
      '/expenses/clusters',
      '/expenses/envelopes',
      '/expenses/mcp',
      '/expenses/map',
    ]);
    final labels = expenses.children.map((c) => c.label(_l10n)).toList();
    expect(labels, [
      for (final c in expenses.children) drawerLabel(_id(c.route), _l10n),
    ]);
    expect(
      labels,
      containsAll(['Accounts', 'Categories', 'Budgets', 'Transactions']),
    );
  });

  test('every old drawer sub-page is still a child somewhere', () {
    final tree = moduleNavTree(usable: _all, permissions: null);
    final reachable = {
      for (final n in tree) ...[n.route, for (final c in n.children) c.route],
    };
    for (final e in drawerEntries()) {
      if (e.id == 'dashboard') continue; // fixed Home row
      expect(reachable, contains(e.path), reason: e.id);
    }
  });

  test('3D printing, shopping and pantry children', () {
    final tree = moduleNavTree(usable: _all, permissions: null);
    expect(_node(tree, HoomiModule.printing).children.map((c) => c.route), [
      '/3d-printing/printers',
      '/3d-printing/settings',
      '/3d-printing/inventory',
    ]);
    expect(_node(tree, HoomiModule.shopping).children.map((c) => c.route), [
      '/shopping/stores',
    ]);
    // The food dashboard (/pantry) belongs to no module; it hangs under
    // Pantry (food) as "Overview", once.
    final food = _node(tree, HoomiModule.food);
    expect(food.route, '/pantry/food');
    expect(food.children.single.route, '/pantry');
    expect(food.children.single.label(_l10n), 'Overview');
    expect(_node(tree, HoomiModule.supplies).children, isEmpty);
  });

  test('pantry overview moves to supplies when food is off', () {
    final tree = moduleNavTree(
      usable: _all.difference({'food'}),
      permissions: null,
    );
    expect(_node(tree, HoomiModule.supplies).children.single.route, '/pantry');
  });

  test('reports hidden without reports:view', () {
    final without = moduleNavTree(usable: _all, permissions: const {});
    expect(without.any((n) => n.module == HoomiModule.reports), isFalse);
    final withPerm = moduleNavTree(
      usable: _all,
      permissions: const {'reports:view'},
    );
    expect(withPerm.any((n) => n.module == HoomiModule.reports), isTrue);
  });

  test('only usable modules, never the scanner, in enum order', () {
    final tree = moduleNavTree(
      usable: const {'scanner', 'calendar', 'expenses', 'inventory'},
      permissions: null,
    );
    expect(tree.map((n) => n.module), [
      HoomiModule.inventory,
      HoomiModule.calendar,
      HoomiModule.expenses,
    ]);
  });
}

String _id(String path) =>
    drawerEntries().singleWhere((e) => e.path == path).id;
