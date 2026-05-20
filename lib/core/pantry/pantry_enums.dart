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
  gallon,
  quart,
  pint,
  can,
  bottle,
  box,
  bag,
  package,
  bunch;

  String toJson() {
    switch (this) {
      case PantryUnit.fluidOunce:
        return 'fluid_ounce';
      default:
        return _camelToSnake(name);
    }
  }

  static PantryUnit fromJson(String value) {
    for (final unit in PantryUnit.values) {
      if (unit.toJson() == value) return unit;
    }
    throw ArgumentError('Unknown PantryUnit value: $value');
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
        return 'needs_linking';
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
