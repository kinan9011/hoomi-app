// Expenses module REST API path constants.
// ignore_for_file: prefer_single_quotes

abstract final class ExpensesApiPaths {
  /// List / create expenses.
  static const String expenses = '/api/v1/expenses';

  /// GET / PUT / DELETE a single expense.
  static String expense(String id) => '/api/v1/expenses/$id';

  /// List / create wallets.
  static const String wallets = '/api/v1/expenses/wallets';

  /// GET / PATCH / DELETE a single wallet.
  static String wallet(String id) => '/api/v1/expenses/wallets/$id';

  /// Archive a wallet.
  static String walletArchive(String id) =>
      '/api/v1/expenses/wallets/$id/archive';

  /// Unarchive a wallet.
  static String walletUnarchive(String id) =>
      '/api/v1/expenses/wallets/$id/unarchive';

  /// List / create categories.
  static const String categories = '/api/v1/expenses/categories';

  /// GET / PATCH / DELETE a single category.
  static String category(String id) => '/api/v1/expenses/categories/$id';

  /// List / create transactions (global).
  static const String transactions = '/api/v1/expenses/transactions';

  /// GET / PATCH / DELETE a single transaction.
  static String transaction(String id) => '/api/v1/expenses/transactions/$id';

  /// Per-wallet transaction list.
  static String walletTransactions(String walletId) =>
      '/api/v1/expenses/wallets/$walletId/transactions';

  /// Attachment upload / delete.
  static String transactionAttachment(String id) =>
      '/api/v1/expenses/transactions/$id/attachment';

  /// FX transfer creation endpoint.
  static const String transactionsFxTransfer =
      '/api/v1/expenses/transactions/fx-transfer';

  /// List / create budgets.
  static const String budgets = '/api/v1/expenses/budgets';

  /// GET / PATCH / DELETE a single budget.
  static String budget(String id) => '/api/v1/expenses/budgets/$id';

  /// List / create recurring rules.
  static const String recurringRules = '/api/v1/expenses/recurring-rules';

  /// GET / PATCH / DELETE a single recurring rule.
  static String recurringRule(String id) =>
      '/api/v1/expenses/recurring-rules/$id';

  /// Pause / resume a recurring rule.
  static String recurringRulePause(String id) =>
      '/api/v1/expenses/recurring-rules/$id/pause';

  /// List / create debts.
  static const String debts = '/api/v1/expenses/debts';

  /// GET / PATCH / DELETE a single debt.
  static String debt(String id) => '/api/v1/expenses/debts/$id';

  /// Settle a debt.
  static String debtSettle(String id) => '/api/v1/expenses/debts/$id/settle';

  /// List / create finance events.
  static const String events = '/api/v1/expenses/events';

  /// GET / PATCH / DELETE a single finance event.
  static String event(String id) => '/api/v1/expenses/events/$id';

  /// List transactions linked to an event.
  static String eventTransactions(String eventId) =>
      '/api/v1/expenses/events/$eventId/transactions';

  /// Link / unlink a specific transaction from an event.
  static String eventTransaction(String eventId, String txId) =>
      '/api/v1/expenses/events/$eventId/transactions/$txId';
}
