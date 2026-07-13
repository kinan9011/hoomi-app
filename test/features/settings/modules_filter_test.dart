import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/auth_redirect.dart';
import 'package:hoomi_app/features/_shared/enabled_modules_store.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';

Set<String> _resolveEnabled(Set<String> persisted) =>
    <String>{for (final m in coreModules) m.id, ...persisted};

void main() {
  group('settings module gating', () {
    test(
      'settingsSubscription tile is NOT user-module-gated (account/billing)',
      () {
        // Important 5: /settings/subscription manages billing/plan/cancel —
        // not the subscriptionTracker feature module. Keep the tile visible
        // regardless of subscriptionTracker state.
        final disabledEnabled = _resolveEnabled(const <String>{});
        expect(
          disabledEnabled.contains(HoomiModule.subscriptionTracker.id),
          isFalse,
        );
        // Route guard logic: settingsSubscription's resolved module is
        // 'settings' (always allowed) — there is no module gate to add here.
        final r = moduleRedirectForPath('/settings/subscription', disabledEnabled);
        expect(r, isNull);
      },
    );

    test(
      'subscriptionTracker route IS module-gated via redirect',
      () {
        // Settings has no module-aware tile, but /subscription-tracker is
        // the actual subscription module surface; the route guard catches it.
        final r = moduleRedirectForPath(
          '/subscription-tracker',
          _resolveEnabled(const <String>{}),
        );
        expect(r, '/dashboard');
      },
    );

    test(
      'enabledModulesProvider surfaces persisted subscription tracker id',
      () {
        final container = ProviderContainer(
          overrides: [
            enabledModulesControllerProvider.overrideWith(
              (ref) => _StubEnabledModulesController(
                {'subscriptionTracker'},
              ),
            ),
          ],
        );
        addTearDown(container.dispose);

        final enabled = container.read(enabledModulesProvider);
        expect(enabled.contains('subscriptionTracker'), isTrue);
      },
    );
  });
}

class _StubEnabledModulesController extends EnabledModulesController {
  _StubEnabledModulesController(Set<String> optional)
      : super(const EnabledModulesStore()) {
    state = <String>{for (final m in coreModules) m.id, ...optional};
    loaded = true;
  }
}
