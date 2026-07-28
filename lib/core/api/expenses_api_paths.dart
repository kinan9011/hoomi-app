// Expenses module REST API path constants.
// Matches Hoomi backend Expenses API v1.0.0 (openapi.yaml).
// ignore_for_file: prefer_single_quotes

abstract final class ExpensesApiPaths {
  /// List / create accounts.
  static const String accounts = '/api/v1/expenses/accounts';

  /// GET / PATCH / DELETE a single account.
  static String account(String id) => '/api/v1/expenses/accounts/$id';

  /// Get live balance for an account.
  static String accountBalance(String id) =>
      '/api/v1/expenses/accounts/$id/balance';

  /// Move all transactions from one account to another.
  static String accountMoveTransactions(String id) =>
      '/api/v1/expenses/accounts/$id/move-transactions';

  /// Get reconciliation statement (cleared vs uncleared) for an account.
  static String accountReconciliation(String id) =>
      '/api/v1/expenses/accounts/$id/reconciliation';

  /// List / create categories.
  static const String categories = '/api/v1/expenses/categories';

  /// GET / PATCH / DELETE a single category.
  static String category(String id) => '/api/v1/expenses/categories/$id';

  /// Reset categories to defaults (factory seed).
  static const String categoriesResetDefaults =
      '/api/v1/expenses/categories/reset-defaults';

  /// Reorder categories (drag-and-drop save).
  static const String categoriesReorder = '/api/v1/expenses/categories/reorder';

  /// List / create transactions.
  static const String transactions = '/api/v1/expenses/transactions';

  /// GET / PATCH / DELETE a single transaction.
  static String transaction(String id) => '/api/v1/expenses/transactions/$id';

  /// Batch delete transactions.
  static const String transactionsBatchDelete =
      '/api/v1/expenses/transactions/batch';

  /// Calendar view (month grid with per-day totals).
  static const String transactionsCalendar =
      '/api/v1/expenses/transactions/calendar';

  /// Export filtered transactions as CSV.
  static const String transactionsExport =
      '/api/v1/expenses/transactions/export';

  /// Transactions with geolocation (map view).
  static const String transactionsMap = '/api/v1/expenses/transactions/map';

  /// Check if a transaction is a duplicate of an existing one.
  static const String transactionsDuplicateCheck =
      '/api/v1/expenses/transactions/duplicate-check';

  /// Get tags assigned to a transaction.
  static String transactionTags(String id) =>
      '/api/v1/expenses/transactions/$id/tags';

  /// Assign tags to a transaction (replaces existing).
  static String transactionTagsAssign(String id) =>
      '/api/v1/expenses/transactions/$id/tags';

  /// Set geolocation for a transaction.
  static String transactionLocation(String id) =>
      '/api/v1/expenses/transactions/$id/location';

  /// List / upload pictures for a transaction.
  static String transactionPictures(String id) =>
      '/api/v1/expenses/transactions/$id/pictures';

  /// Delete a single picture.
  static String transactionPicture(String txId, String pictureId) =>
      '/api/v1/expenses/transactions/$txId/pictures/$pictureId';

  /// List / create tag groups.
  static const String tagGroups = '/api/v1/expenses/tag-groups';

  /// GET / PUT / DELETE a single tag group.
  static String tagGroup(String id) => '/api/v1/expenses/tag-groups/$id';

  /// Reorder tag groups.
  static const String tagGroupsReorder = '/api/v1/expenses/tag-groups/reorder';

  /// List / create tags.
  static const String tags = '/api/v1/expenses/tags';

  /// GET / PUT / DELETE a single tag.
  static String tag(String id) => '/api/v1/expenses/tags/$id';

  /// Reorder tags within a group.
  static const String tagsReorder = '/api/v1/expenses/tags/reorder';

  /// List / create transaction templates.
  static const String templates = '/api/v1/expenses/templates';

  /// Match templates against a payee/description (autocomplete).
  static const String templatesMatch = '/api/v1/expenses/templates/match';

  /// GET / PUT / DELETE a single template.
  static String template(String id) => '/api/v1/expenses/templates/$id';

  /// Assign tags to a template.
  static String templateTags(String id) =>
      '/api/v1/expenses/templates/$id/tags';

  /// List cached exchange rates.
  static const String exchangeRates = '/api/v1/expenses/exchange-rates';

  /// Force-refresh exchange rates from provider.
  static const String exchangeRatesRefresh =
      '/api/v1/expenses/exchange-rates/refresh';

  /// Get exchange-rate history for a pair.
  static const String exchangeRatesHistory =
      '/api/v1/expenses/exchange-rates/history';

  /// Set custom exchange rate for a pair.
  static String exchangeRate(String from, String to) =>
      '/api/v1/expenses/exchange-rates/$from/$to';

  /// Preview a CSV import before committing.
  static const String importPreview = '/api/v1/expenses/import/preview';

  /// Commit a previewed import.
  static const String importConfirm = '/api/v1/expenses/import/confirm';

  /// Enqueue an async import job. Returns `202 Accepted` with `{job_id}`.
  /// (Phase 22 — v2.3)
  static const String importEnqueue = '/api/v1/expenses/import';

  /// GET the state of an import job. (Phase 22 — v2.3)
  static String importJob(String id) => '/api/v1/expenses/import/jobs/$id';

  /// Reset a failed import job to `pending` so the scheduler reclaims it.
  /// (Phase 22 — v2.3)
  static String importJobRetry(String id) =>
      '/api/v1/expenses/import/jobs/$id/retry';

  /// List import batches (for rollback).
  static const String importBatches = '/api/v1/expenses/import/batches';

  /// Rollback an import batch.
  static String importBatch(String batchId) =>
      '/api/v1/expenses/import/batches/$batchId';

  /// List / create import rules.
  static const String importRules = '/api/v1/expenses/import/rules';

  /// GET / PUT / DELETE a single import rule.
  static String importRule(String id) => '/api/v1/expenses/import/rules/$id';

  /// Download a CSV template.
  static const String importTemplate = '/api/v1/expenses/import/template';

  /// Recognize a receipt (multipart upload → prefill transaction).
  static const String receiptsRecognize = '/api/v1/expenses/receipts/recognize';

  /// Statistics: category breakdown.
  static const String statsCategories =
      '/api/v1/expenses/statistics/categories';

  /// Statistics: monthly trends.
  static const String statsMonthly = '/api/v1/expenses/statistics/monthly';

  /// Statistics: asset trends.
  static const String statsAssetTrends =
      '/api/v1/expenses/statistics/asset-trends';

  /// Statistics: amounts query.
  static const String statsAmounts = '/api/v1/expenses/statistics/amounts';

  /// Statistics: sankey flow.
  static const String statsSankey = '/api/v1/expenses/statistics/sankey';

  /// Statistics: heatmap.
  static const String statsHeatmap = '/api/v1/expenses/statistics/heatmap';

  /// List / create saved analysis configs (explorers).
  static const String explorers = '/api/v1/expenses/analysis-configs';

  /// GET / PUT / DELETE a single explorer.
  static String explorer(String id) => '/api/v1/expenses/analysis-configs/$id';

  /// Get results for a saved explorer.
  static String explorerResults(String id) =>
      '/api/v1/expenses/analysis-configs/$id/results';

  /// List / create budgets.
  static const String budgets = '/api/v1/expenses/budgets';

  /// GET / PUT / DELETE a single budget.
  static String budget(String id) => '/api/v1/expenses/budgets/$id';

  /// Get progress for a budget (spent vs cap).
  static String budgetProgress(String id) =>
      '/api/v1/expenses/budgets/$id/progress';

  /// Get per-group format preferences.
  static const String formatPreferences = '/api/v1/expenses/settings/format';

  /// ─── Phase 23 — Merchant clustering (v2.3) ──────────────────────────────

  /// List merchant clusters. Optional `status` filter.
  static const String clusters = '/api/v1/expenses/clusters';

  /// Accept a pending cluster (promote to a normalization rule).
  static String clusterAccept(String id) =>
      '/api/v1/expenses/clusters/$id/accept';

  /// Reject a pending cluster.
  static String clusterReject(String id) =>
      '/api/v1/expenses/clusters/$id/reject';

  /// List merchant normalization rules. `active=true|false` filter.
  static const String clusterRules = '/api/v1/expenses/clusters/rules';

  /// ─── Phase 24 — Envelope budgeting (v2.3) ────────────────────────────────
  /// NOTE: Chi routes literal segments before `/{id}`; the forecast and
  /// funding-events constants must be registered ahead of envelope(id).

  /// List / create envelopes.
  static const String envelopes = '/api/v1/expenses/envelopes';

  /// GET forecast for an envelope.
  static String envelopeForecast(String id) =>
      '/api/v1/expenses/envelopes/$id/forecast';

  /// GET funding events for an envelope.
  static String envelopeFundingEvents(String id) =>
      '/api/v1/expenses/envelopes/$id/funding-events';

  /// GET / PATCH / DELETE a single envelope.
  static String envelope(String id) => '/api/v1/expenses/envelopes/$id';

  /// MCP JSON-RPC 2.0 endpoint for AI assistants.
  static const String mcp = '/api/v1/expenses/mcp';

  /// Server-side map tile proxy.
  static String mapTile(String provider, int z, int x, int y) =>
      '/api/v1/expenses/map/tiles/$provider/$z/$x/$y';
}
