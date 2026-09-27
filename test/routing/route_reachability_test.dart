import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/module_drawer.dart';

/// Routes with no in-app entry point on purpose. Every entry needs a reason;
/// anything else must be in the drawer or referenced from a screen.
const _allowlist = <String, String>{
  'recipesCategories': 'placeholder until categories ship',
  'printingLabelPresets': 'screen shelved (commented out)',
  'printingExtraFieldDefs': 'screen shelved (commented out)',
  'subscriptionTrackerCalendar': 'screen shelved (commented out)',
  'itemsActivity': 'tab inside item detail; route kept for deep links',
  'itemsLending': 'tab inside item detail; route kept for deep links',
  'pantryFoodBatches': 'batches managed inline on food detail',
  'pantrySuppliesBatches': 'batches managed inline on supply detail',
  'expensesExchangeRates': 'tab inside expenses settings',
  'expensesImport': 'tab inside expenses settings',
  'expensesExplorers': 'tab inside expenses settings',
  'expensesTagGroups': 'groups managed inline on expenses tags screen',
  'expensesTemplateCreate': 'templates created via dialog on templates screen',
  'printingPrintersCreate': 'printers created via sheet on printers list',
  'notificationsPreferences': 'pushed as a page from notifications screen',
  'admin': 'superuser subpages linked individually from More',
  'signOut': 'footer action, not a screen',
  // Auth / bootstrap flow, reached by redirects.
  'loading': 'auth flow',
  'currenciesBootstrap': 'auth flow',
  'login': 'auth flow',
  'register': 'auth flow',
  'verifyTwoFactor': 'auth flow',
  'forgotPassword': 'auth flow',
  'blocked': 'auth flow',
  'onboarding': 'auth flow',
};

/// Files that declare routes rather than link to them.
bool _isDeclaration(String path) =>
    path.contains('/generated/') ||
    path.endsWith('screen_factories.dart') ||
    path.endsWith('standalone_routes.dart') ||
    path.endsWith('auth_redirect.dart') ||
    path.endsWith('.g.dart') ||
    path.endsWith('.freezed.dart');

void main() {
  test('every non-parameter route has an entry point', () {
    final sources = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart') && !_isDeclaration(f.path))
        .map((f) => f.readAsStringSync())
        .join('\n');

    final orphans = <String>[
      for (final r in routeManifest)
        if (!r.path.contains(':') &&
            r.redirectTo == null &&
            !r.showInDrawer &&
            !r.primary &&
            !_allowlist.containsKey(r.id) &&
            !sources.contains('Routes.${r.id}_') &&
            !sources.contains("'${r.path}'") &&
            !sources.contains("'${r.path}?"))
          '${r.id} (${r.path})',
    ];

    expect(
      orphans,
      isEmpty,
      reason:
          'Link these from a screen or the drawer, or allowlist with a reason',
    );
  });

  test('optional modules get a drawer entry once enabled', () {
    const enabled = {'maintenance', 'calendar', 'reports', 'templates'};
    final ids = drawerEntries(enabled: enabled).map((r) => r.id).toSet();
    expect(
      ids,
      containsAll(['maintenance', 'calendar', 'reports', 'templatesRoot']),
    );
    expect(ids, contains('tags'));
    final none = drawerEntries(enabled: const {}).map((r) => r.id).toSet();
    expect(none.intersection({'maintenance', 'calendar', 'reports'}), isEmpty);
  });
}
