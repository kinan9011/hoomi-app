import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_layout_controller.dart';

void main() {
  test('defaults to enum declaration order with nothing hidden', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final controller = DashboardLayoutController(prefs);

    expect(controller.state.order, DashboardSectionId.values);
    expect(controller.state.hidden, isEmpty);
  });

  test('setOrder persists and _load restores it', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final controller = DashboardLayoutController(prefs);

    controller.setOrder([
      DashboardSectionId.wardrobe,
      DashboardSectionId.expenses,
      DashboardSectionId.upcoming,
    ]);
    // setOrder appends any section missing from the given list.
    expect(controller.state.order.first, DashboardSectionId.wardrobe);
    expect(controller.state.order.length, DashboardSectionId.values.length);

    // _persist() is fire-and-forget; let it flush before reading it back.
    await Future<void>.delayed(Duration.zero);

    // A fresh controller over the same prefs picks up the saved order.
    final restored = DashboardLayoutController(prefs);
    expect(restored.state.order.first, DashboardSectionId.wardrobe);
    expect(restored.state.order[1], DashboardSectionId.expenses);
    expect(restored.state.order[2], DashboardSectionId.upcoming);
  });

  test('setHidden toggles membership and persists', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final controller = DashboardLayoutController(prefs);

    controller.setHidden(DashboardSectionId.maintenance, hidden: true);
    expect(controller.state.hidden, contains(DashboardSectionId.maintenance));
    await Future<void>.delayed(Duration.zero);

    final restored = DashboardLayoutController(prefs);
    expect(restored.state.hidden, contains(DashboardSectionId.maintenance));

    controller.setHidden(DashboardSectionId.maintenance, hidden: false);
    expect(
      controller.state.hidden,
      isNot(contains(DashboardSectionId.maintenance)),
    );
  });

  test(
    'an unknown saved id is dropped, a new enum value is appended',
    () async {
      SharedPreferences.setMockInitialValues({
        Env.keyDashboardSectionOrder: ['wardrobe', 'some_removed_section'],
        Env.keyDashboardHiddenSections: ['some_removed_section'],
      });
      final prefs = await SharedPreferences.getInstance();
      final controller = DashboardLayoutController(prefs);

      expect(controller.state.order.first, DashboardSectionId.wardrobe);
      expect(controller.state.order.length, DashboardSectionId.values.length);
      expect(
        controller.state.order.toSet().length,
        DashboardSectionId.values.length,
      );
      expect(controller.state.hidden, isEmpty);
    },
  );

  test('reset restores the default order and clears hidden sections', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final controller = DashboardLayoutController(prefs);

    controller.setOrder([DashboardSectionId.wardrobe]);
    controller.setHidden(DashboardSectionId.pantry, hidden: true);
    controller.reset();

    expect(controller.state.order, DashboardSectionId.values);
    expect(controller.state.hidden, isEmpty);
  });

  test('isEnabledFor matches each section to its module(s)', () {
    expect(
      DashboardSectionId.upcoming.isEnabledFor(const {}),
      true,
      reason: 'upcoming always shows; it self-hides when empty',
    );
    expect(
      DashboardSectionId.inventory.isEnabledFor(const {'inventory'}),
      true,
    );
    expect(DashboardSectionId.inventory.isEnabledFor(const {}), false);
    expect(
      DashboardSectionId.pantry.isEnabledFor(const {'shopping'}),
      true,
      reason: 'pantry is on if any of food/supplies/shopping/recipes is on',
    );
    expect(DashboardSectionId.pantry.isEnabledFor(const {}), false);
    expect(
      DashboardSectionId.subscriptions.isEnabledFor(const {
        'subscriptionTracker',
      }),
      true,
    );
  });

  test('a saved order with duplicates and unknown ids is normalised', () async {
    SharedPreferences.setMockInitialValues({
      Env.keyDashboardSectionOrder: [
        'expenses',
        'removedSection',
        'expenses',
        'upcoming',
      ],
      Env.keyDashboardHiddenSections: ['maintenance', 'gone'],
    });
    final prefs = await SharedPreferences.getInstance();
    final controller = DashboardLayoutController(prefs);

    final order = controller.state.order;
    expect(order.toSet(), hasLength(order.length), reason: 'no duplicates');
    expect(order, hasLength(DashboardSectionId.values.length));
    expect(order.take(2), [
      DashboardSectionId.expenses,
      DashboardSectionId.upcoming,
    ]);
    expect(controller.state.hidden, {DashboardSectionId.maintenance});
  });

  test('setOrder drops duplicates in the given list', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final controller = DashboardLayoutController(prefs);

    controller.setOrder([
      DashboardSectionId.pantry,
      DashboardSectionId.pantry,
      DashboardSectionId.inventory,
    ]);

    final order = controller.state.order;
    expect(order, hasLength(DashboardSectionId.values.length));
    expect(order.take(2), [
      DashboardSectionId.pantry,
      DashboardSectionId.inventory,
    ]);
  });
}
