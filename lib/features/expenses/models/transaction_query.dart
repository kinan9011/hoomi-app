import 'expenses_models.dart';

const kTransactionPageSizeOptions = [10, 25, 50, 100];
const kTransactionDefaultPageSize = 25;

enum TransactionSort { date, amount, type }

enum TransactionSortDir { asc, desc }

enum TagFilterMode { anyOf, allOf, excludeAny, excludeAll }

extension TagFilterModeWire on TagFilterMode {
  /// Backend `tagFilterMode` value (`any-of|all-of|exclude-any|exclude-all`).
  /// Any other value makes the backend silently drop the tag filter.
  String get wireValue => switch (this) {
    TagFilterMode.anyOf => 'any-of',
    TagFilterMode.allOf => 'all-of',
    TagFilterMode.excludeAny => 'exclude-any',
    TagFilterMode.excludeAll => 'exclude-all',
  };
}

enum TransactionView { list, calendar }

class TransactionQuery {
  const TransactionQuery({
    required this.page,
    required this.pageSize,
    this.accountId,
    this.categoryId,
    this.type,
    this.startTime,
    this.endTime,
    this.keyword,
    this.tagIds = const <String>[],
    this.tagFilterMode = TagFilterMode.anyOf,
    this.sort = TransactionSort.date,
    // Newest first: the list is primarily used to check recent entries.
    this.sortDir = TransactionSortDir.desc,
  });

  factory TransactionQuery.empty() =>
      TransactionQuery(page: 1, pageSize: kTransactionDefaultPageSize);

  final int page;
  final int pageSize;
  final String? accountId;
  final String? categoryId;
  final TransactionType? type;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? keyword;
  final List<String> tagIds;
  final TagFilterMode tagFilterMode;
  final TransactionSort sort;
  final TransactionSortDir sortDir;

  bool get hasActiveFilters =>
      accountId != null ||
      categoryId != null ||
      type != null ||
      startTime != null ||
      endTime != null ||
      (keyword != null && keyword!.isNotEmpty) ||
      tagIds.isNotEmpty;

  TransactionQuery copyWith({
    int? page,
    int? pageSize,
    String? accountId,
    String? categoryId,
    TransactionType? type,
    DateTime? startTime,
    DateTime? endTime,
    String? keyword,
    List<String>? tagIds,
    TagFilterMode? tagFilterMode,
    TransactionSort? sort,
    TransactionSortDir? sortDir,
    bool clearAccountId = false,
    bool clearCategoryId = false,
    bool clearType = false,
    bool clearStartTime = false,
    bool clearEndTime = false,
    bool clearKeyword = false,
  }) {
    return TransactionQuery(
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
      accountId: clearAccountId ? null : (accountId ?? this.accountId),
      categoryId: clearCategoryId ? null : (categoryId ?? this.categoryId),
      type: clearType ? null : (type ?? this.type),
      startTime: clearStartTime ? null : (startTime ?? this.startTime),
      endTime: clearEndTime ? null : (endTime ?? this.endTime),
      keyword: clearKeyword ? null : (keyword ?? this.keyword),
      tagIds: tagIds ?? this.tagIds,
      tagFilterMode: tagFilterMode ?? this.tagFilterMode,
      sort: sort ?? this.sort,
      sortDir: sortDir ?? this.sortDir,
    );
  }

  Map<String, dynamic> toApiJson() => <String, dynamic>{
    if (accountId != null) 'accountId': accountId,
    if (categoryId != null) 'categoryId': categoryId,
    if (type != null) 'type': type!.wireValue,
    if (startTime != null)
      'startTime': startTime!.millisecondsSinceEpoch.toString(),
    if (endTime != null) 'endTime': endTime!.millisecondsSinceEpoch.toString(),
    if (keyword != null && keyword!.trim().isNotEmpty)
      'keyword': keyword!.trim(),
    if (tagIds.isNotEmpty) 'tagIds': tagIds,
    if (tagIds.isNotEmpty) 'tagFilterMode': tagFilterMode.wireValue,
    if (sort != TransactionSort.date) 'sort': sort.name,
    'sortDir': sortDir.name,
    'page': page,
    'pageSize': pageSize,
  };
}
