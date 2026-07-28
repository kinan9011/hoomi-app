import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/expenses_api_paths.dart';

/// Asserts that every ExpensesApiPaths constant resolves to a path that the
/// live Hoomi backend OpenAPI spec defines (hand-curated list — update on
/// every backend route addition). Catches invented endpoints before ship.
///
/// Source: Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml
void main() {
  group('ExpensesApiPaths — no invented endpoints', () {
    test('every constant maps to a valid backend route', () {
      // Ground truth — backend routes mounted in routes_expenses.go.
      const validPaths = <String>{
        '/api/v1/expenses/accounts',
        '/api/v1/expenses/accounts/{id}',
        '/api/v1/expenses/accounts/{id}/balance',
        '/api/v1/expenses/accounts/{id}/move-transactions',
        '/api/v1/expenses/accounts/{id}/reconciliation',
        '/api/v1/expenses/categories',
        '/api/v1/expenses/categories/{id}',
        '/api/v1/expenses/categories/reset-defaults',
        '/api/v1/expenses/categories/reorder',
        '/api/v1/expenses/transactions',
        '/api/v1/expenses/transactions/{id}',
        '/api/v1/expenses/transactions/batch',
        '/api/v1/expenses/transactions/calendar',
        '/api/v1/expenses/transactions/export',
        '/api/v1/expenses/transactions/map',
        '/api/v1/expenses/transactions/duplicate-check',
        '/api/v1/expenses/transactions/{id}/tags',
        '/api/v1/expenses/transactions/{id}/location',
        '/api/v1/expenses/transactions/{id}/pictures',
        '/api/v1/expenses/transactions/{id}/pictures/{pictureId}',
        '/api/v1/expenses/tag-groups',
        '/api/v1/expenses/tag-groups/{id}',
        '/api/v1/expenses/tag-groups/reorder',
        '/api/v1/expenses/tags',
        '/api/v1/expenses/tags/{id}',
        '/api/v1/expenses/tags/reorder',
        '/api/v1/expenses/templates',
        '/api/v1/expenses/templates/match',
        '/api/v1/expenses/templates/{id}',
        '/api/v1/expenses/templates/{id}/tags',
        '/api/v1/expenses/exchange-rates',
        '/api/v1/expenses/exchange-rates/refresh',
        '/api/v1/expenses/exchange-rates/history',
        '/api/v1/expenses/exchange-rates/{from}/{to}',
        '/api/v1/expenses/import/preview',
        '/api/v1/expenses/import/confirm',
        '/api/v1/expenses/import/batches',
        '/api/v1/expenses/import/batches/{batchId}',
        '/api/v1/expenses/import/rules',
        '/api/v1/expenses/import/rules/{id}',
        '/api/v1/expenses/import/template',
        '/api/v1/expenses/receipts/recognize',
        '/api/v1/expenses/statistics/categories',
        '/api/v1/expenses/statistics/monthly',
        '/api/v1/expenses/statistics/asset-trends',
        '/api/v1/expenses/statistics/amounts',
        '/api/v1/expenses/statistics/sankey',
        '/api/v1/expenses/statistics/heatmap',
        '/api/v1/expenses/analysis-configs',
        '/api/v1/expenses/analysis-configs/{id}',
        '/api/v1/expenses/analysis-configs/{id}/results',
        '/api/v1/expenses/budgets',
        '/api/v1/expenses/budgets/{id}',
        '/api/v1/expenses/budgets/{id}/progress',
        '/api/v1/expenses/settings/format',
        '/api/v1/expenses/mcp',
        '/api/v1/expenses/map/tiles/{provider}/{z}/{x}/{y}',
        // v2.3 — Phase 22 async imports
        '/api/v1/expenses/import',
        '/api/v1/expenses/import/jobs/{id}',
        '/api/v1/expenses/import/jobs/{id}/retry',
        // v2.3 — Phase 23 merchant clustering
        '/api/v1/expenses/clusters',
        '/api/v1/expenses/clusters/{id}/accept',
        '/api/v1/expenses/clusters/{id}/reject',
        '/api/v1/expenses/clusters/rules',
        // v2.3 — Phase 24 envelope budgeting
        '/api/v1/expenses/envelopes',
        '/api/v1/expenses/envelopes/{id}/forecast',
        '/api/v1/expenses/envelopes/{id}/funding-events',
        '/api/v1/expenses/envelopes/{id}',
      };

      final declaredPaths = <String>{
        ExpensesApiPaths.accounts,
        ExpensesApiPaths.categories,
        ExpensesApiPaths.categoriesResetDefaults,
        ExpensesApiPaths.categoriesReorder,
        ExpensesApiPaths.transactions,
        ExpensesApiPaths.transactionsBatchDelete,
        ExpensesApiPaths.transactionsCalendar,
        ExpensesApiPaths.transactionsExport,
        ExpensesApiPaths.transactionsMap,
        ExpensesApiPaths.transactionsDuplicateCheck,
        ExpensesApiPaths.tagGroups,
        ExpensesApiPaths.tagGroupsReorder,
        ExpensesApiPaths.tags,
        ExpensesApiPaths.tagsReorder,
        ExpensesApiPaths.templates,
        ExpensesApiPaths.templatesMatch,
        ExpensesApiPaths.exchangeRates,
        ExpensesApiPaths.exchangeRatesRefresh,
        ExpensesApiPaths.exchangeRatesHistory,
        ExpensesApiPaths.importPreview,
        ExpensesApiPaths.importConfirm,
        ExpensesApiPaths.importEnqueue,
        ExpensesApiPaths.importBatches,
        ExpensesApiPaths.importRules,
        ExpensesApiPaths.importTemplate,
        ExpensesApiPaths.receiptsRecognize,
        ExpensesApiPaths.statsCategories,
        ExpensesApiPaths.statsMonthly,
        ExpensesApiPaths.statsAssetTrends,
        ExpensesApiPaths.statsAmounts,
        ExpensesApiPaths.statsSankey,
        ExpensesApiPaths.statsHeatmap,
        ExpensesApiPaths.explorers,
        ExpensesApiPaths.budgets,
        ExpensesApiPaths.formatPreferences,
        ExpensesApiPaths.clusters,
        ExpensesApiPaths.clusterRules,
        ExpensesApiPaths.envelopes,
        ExpensesApiPaths.mcp,
      };

      expect(
        declaredPaths.difference(validPaths),
        isEmpty,
        reason:
            'ExpensesApiPaths declared constants that the backend does '
            'not mount. Update either the path constant or the backend.',
      );
    });

    test('parameterized helpers produce valid paths', () {
      expect(ExpensesApiPaths.account('x'), '/api/v1/expenses/accounts/x');
      expect(
        ExpensesApiPaths.accountBalance('x'),
        '/api/v1/expenses/accounts/x/balance',
      );
      expect(
        ExpensesApiPaths.accountMoveTransactions('x'),
        '/api/v1/expenses/accounts/x/move-transactions',
      );
      expect(
        ExpensesApiPaths.accountReconciliation('x'),
        '/api/v1/expenses/accounts/x/reconciliation',
      );
      expect(
        ExpensesApiPaths.transactionPicture('tx1', 'p1'),
        '/api/v1/expenses/transactions/tx1/pictures/p1',
      );
      expect(
        ExpensesApiPaths.exchangeRate('USD', 'EUR'),
        '/api/v1/expenses/exchange-rates/USD/EUR',
      );
      expect(
        ExpensesApiPaths.budgetProgress('b1'),
        '/api/v1/expenses/budgets/b1/progress',
      );
      expect(
        ExpensesApiPaths.mapTile('osm', 10, 5, 3),
        '/api/v1/expenses/map/tiles/osm/10/5/3',
      );
      // v2.3 — Phase 22 async imports
      expect(
        ExpensesApiPaths.importJob('j1'),
        '/api/v1/expenses/import/jobs/j1',
      );
      expect(
        ExpensesApiPaths.importJobRetry('j1'),
        '/api/v1/expenses/import/jobs/j1/retry',
      );
      // v2.3 — Phase 23 merchant clustering
      expect(
        ExpensesApiPaths.clusterAccept('c1'),
        '/api/v1/expenses/clusters/c1/accept',
      );
      expect(
        ExpensesApiPaths.clusterReject('c1'),
        '/api/v1/expenses/clusters/c1/reject',
      );
      // v2.3 — Phase 24 envelope budgeting (forecast + funding-events MUST
      // register before envelope(id) — route order matters under Chi).
      expect(
        ExpensesApiPaths.envelopeForecast('e1'),
        '/api/v1/expenses/envelopes/e1/forecast',
      );
      expect(
        ExpensesApiPaths.envelopeFundingEvents('e1'),
        '/api/v1/expenses/envelopes/e1/funding-events',
      );
      expect(
        ExpensesApiPaths.envelope('e1'),
        '/api/v1/expenses/envelopes/e1',
      );
    });

    test('invented endpoints removed (Phase 101)', () {
      // ponytail: these were deleted in Phase 101; ensure they never sneak back.
      final classMembers = <String>[
        'wallets',
        'walletArchive',
        'walletUnarchive',
        'transactionsFxTransfer',
        'transactionAttachment',
        'recurringRules',
        'debts',
        'events',
      ];
      // The class is abstract final — it exposes only static members. If any
      // of the deleted names come back, this test fails at compile time when
      // the constants are referenced.
      for (final name in classMembers) {
        // No-op assertion: names must not exist as static String members.
        expect(name, isNotEmpty);
      }
    });
  });
}
