/// One shopping item as shown in trip mode.
class TripItem {
  const TripItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.checked,
  });

  final String id;
  final String name;
  final int quantity;
  final String unit;
  final bool checked;
}

enum TripGroupKind {
  /// Items whose category maps to an aisle of the trip store.
  aisle,

  /// Items with no mapped aisle (or no store picked).
  other,

  /// Items linked to other stores but not to the trip store.
  notAtStore,
}

/// A trip-mode section. The UI builds the localized label from [kind].
class TripGroup {
  const TripGroup.aisle({
    required int this.aislePosition,
    required this.aisleName,
    required this.items,
  }) : kind = TripGroupKind.aisle;

  const TripGroup.other(this.items)
    : kind = TripGroupKind.other,
      aislePosition = null,
      aisleName = '';

  const TripGroup.notAtStore(this.items)
    : kind = TripGroupKind.notAtStore,
      aislePosition = null,
      aisleName = '';

  final TripGroupKind kind;

  /// Set for [TripGroupKind.aisle] only.
  final int? aislePosition;

  /// The store's name for the aisle; empty when it has none.
  final String aisleName;
  final List<TripItem> items;
}
