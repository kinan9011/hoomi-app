import '../../../core/routing/generated/manifest.dart';

/// Builds a URI to the expense create screen prefilled from another module
/// (Wave 4 "log as expense" entry points: shopping completion, subscription
/// renewals, utility payments). Values are optional; a missing one just
/// leaves that field to the user.
String expenseCreateUri({double? amount, String? comment, DateTime? date}) {
  final params = <String, String>{
    if (amount != null) 'amount': amount.toStringAsFixed(2),
    if (comment != null && comment.isNotEmpty) 'comment': comment,
    if (date != null) 'date': date.toIso8601String(),
  };
  if (params.isEmpty) return Routes.expensesTransactionCreate_;
  final query = params.entries
      .map(
        (e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
      )
      .join('&');
  return '${Routes.expensesTransactionCreate_}?$query';
}
