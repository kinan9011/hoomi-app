import '../../items/models/item_models.dart';

/// Client-side sort for [ItemSummary] lists. Used when the backend's
/// `orderBy` parameter does not cover the requested order (name / value).
List<ItemSummary> sortItemsClient(List<ItemSummary> items, ItemsSort sort) {
  final sorted = [...items];

  num itemValue(ItemSummary item) =>
      item.insuranceValue ?? item.purchasePrice ?? 0;

  switch (sort) {
    case ItemsSort.valueHigh:
      sorted.sort((a, b) => itemValue(b).compareTo(itemValue(a)));
    case ItemsSort.valueLow:
      sorted.sort((a, b) => itemValue(a).compareTo(itemValue(b)));
    case ItemsSort.name:
      sorted.sort(
        (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
    case ItemsSort.newest || ItemsSort.updated:
      break;
  }

  return sorted;
}
