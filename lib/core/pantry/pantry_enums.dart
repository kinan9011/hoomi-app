// Shared pantry domain enums consumed by food, supplies, shopping, and recipe features.

// ignore_for_file: constant_identifier_names

/// All supported unit types for pantry items.
enum PantryUnit {
  piece,
  gram,
  kilogram,
  milligram,
  ounce,
  pound,
  liter,
  milliliter,
  cup,
  tablespoon,
  teaspoon,
  fluidOunce,
  can,
  package,
  bunch,
  pinch,
  dash,
  slice,
  clove,
  stick,
  handful;

  String toJson() {
    switch (this) {
      case PantryUnit.piece:
        return 'pieces';
      case PantryUnit.gram:
        return 'grams';
      case PantryUnit.kilogram:
        return 'kg';
      case PantryUnit.milligram:
        return 'mg';
      case PantryUnit.ounce:
        return 'oz';
      case PantryUnit.pound:
        return 'lbs';
      case PantryUnit.liter:
        return 'liters';
      case PantryUnit.milliliter:
        return 'ml';
      case PantryUnit.cup:
        return 'cup';
      case PantryUnit.tablespoon:
        return 'tbsp';
      case PantryUnit.teaspoon:
        return 'tsp';
      case PantryUnit.fluidOunce:
        return 'fl_oz';
      case PantryUnit.can:
        return 'can';
      case PantryUnit.package:
        return 'package';
      case PantryUnit.bunch:
        return 'bunch';
      case PantryUnit.pinch:
        return 'pinch';
      case PantryUnit.dash:
        return 'dash';
      case PantryUnit.slice:
        return 'slice';
      case PantryUnit.clove:
        return 'clove';
      case PantryUnit.stick:
        return 'stick';
      case PantryUnit.handful:
        return 'handful';
    }
  }

  /// Tolerant: an unknown wire value (a unit added server-side before the
  /// app ships it) maps to [piece] instead of throwing — the throw aborted
  /// parsing of the whole food/supplies list. Enum names (`gram`) and
  /// case differences are accepted too.
  static PantryUnit fromJson(String value) {
    final v = value.trim().toLowerCase();
    for (final unit in PantryUnit.values) {
      if (unit.toJson() == v || unit.name.toLowerCase() == v) return unit;
    }
    return PantryUnit.piece;
  }
}

/// Meal slot types for meal planning.
enum MealSlot {
  breakfast,
  lunch,
  dinner,
  snack;

  String toJson() => _camelToSnake(name);

  static MealSlot fromJson(String value) {
    for (final slot in MealSlot.values) {
      if (slot.toJson() == value) return slot;
    }
    throw ArgumentError('Unknown MealSlot value: $value');
  }
}

/// Shopping list lifecycle status values.
enum ShoppingListStatus {
  active,
  completed,
  archived;

  String toJson() => _camelToSnake(name);

  static ShoppingListStatus fromJson(String value) {
    for (final status in ShoppingListStatus.values) {
      if (status.toJson() == value) return status;
    }
    throw ArgumentError('Unknown ShoppingListStatus value: $value');
  }
}

/// Computed readiness status for a recipe relative to available pantry stock.
enum RecipeReadinessStatus {
  ready,
  partial,
  missing,
  needsLinking;

  String toJson() {
    switch (this) {
      case RecipeReadinessStatus.needsLinking:
        return 'needs-linking';
      default:
        return _camelToSnake(name);
    }
  }

  static RecipeReadinessStatus fromJson(String value) {
    for (final status in RecipeReadinessStatus.values) {
      if (status.toJson() == value) return status;
    }
    throw ArgumentError('Unknown RecipeReadinessStatus value: $value');
  }
}

/// Shopping item check state.
enum ShoppingItemStatus {
  pending,
  checked,
  skipped;

  String toJson() => _camelToSnake(name);

  static ShoppingItemStatus fromJson(String value) {
    for (final status in ShoppingItemStatus.values) {
      if (status.toJson() == value) return status;
    }
    throw ArgumentError('Unknown ShoppingItemStatus value: $value');
  }
}

/// Real-time SSE event types for shopping list collaboration.
enum ShoppingSSEEventType {
  itemAdded,
  itemUpdated,
  itemToggled,
  listCompleted,
  memberJoined,
  listUpdated,
  connectionCount,
  connectionLost;

  String toJson() => _camelToSnake(name);

  static ShoppingSSEEventType fromJson(String value) {
    for (final t in ShoppingSSEEventType.values) {
      if (t.toJson() == value) return t;
    }
    throw ArgumentError('Unknown ShoppingSSEEventType value: $value');
  }
}

/// Converts a camelCase identifier to snake_case.
String _camelToSnake(String input) {
  final buffer = StringBuffer();
  for (int i = 0; i < input.length; i++) {
    final char = input[i];
    if (char == char.toUpperCase() && char != char.toLowerCase()) {
      if (i > 0) buffer.write('_');
      buffer.write(char.toLowerCase());
    } else {
      buffer.write(char);
    }
  }
  return buffer.toString();
}
