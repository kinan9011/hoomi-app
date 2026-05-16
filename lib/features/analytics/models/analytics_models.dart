import 'package:hoomi_app/features/items/models/item_models.dart' show ItemSummary;

class TagStat {
  const TagStat({
    required this.tagId,
    required this.tagName,
    required this.itemCount,
    required this.totalValue,
  });

  final String tagId;
  final String tagName;
  final int itemCount;
  final double totalValue;
}

class LocationStat {
  const LocationStat({
    required this.locationId,
    required this.locationName,
    required this.itemCount,
    required this.totalValue,
  });

  final String locationId;
  final String locationName;
  final int itemCount;
  final double totalValue;
}

class ValueOverTimeEntry {
  const ValueOverTimeEntry({
    required this.date,
    required this.totalPurchasePrice,
  });

  final DateTime date;
  final double totalPurchasePrice;
}

class ValueOverTime {
  const ValueOverTime({required this.entries});

  final List<ValueOverTimeEntry> entries;
}

class MaintenanceCostByPeriod {
  const MaintenanceCostByPeriod({
    required this.period,
    required this.totalCost,
  });

  final String period;
  final double totalCost;
}

class LendingSummary {
  const LendingSummary({
    required this.totalActive,
    required this.items,
  });

  final int totalActive;
  final List<ItemSummary> items;
}

class ActiveLendingResponse {
  const ActiveLendingResponse({required this.summary});

  final LendingSummary summary;
}
