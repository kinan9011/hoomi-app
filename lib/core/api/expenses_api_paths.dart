// Expenses module REST API path constants.
// ignore_for_file: prefer_single_quotes

abstract final class ExpensesApiPaths {
  /// List / create expenses.
  static const String expenses = '/api/v1/expenses';

  /// GET / PUT / DELETE a single expense.
  static String expense(String id) => '/api/v1/expenses/$id';
}
