/// Hoomi spacing scale — all values are multiples of 4.
/// Access via static const: HoomiSpacing.md
/// Never use literal doubles in layout code — always reference these constants.
abstract final class HoomiSpacing {
  /// 4dp — icon-to-label gaps, inline chip padding
  static const double xs = 4.0;

  /// 8dp — internal card padding (tight), icon button margins
  static const double sm = 8.0;

  /// 16dp — default element spacing, list tile horizontal padding
  static const double md = 16.0;

  /// 24dp — section padding, dialog content padding
  static const double lg = 24.0;

  /// 32dp — screen horizontal padding (expanded layout), large card gaps
  static const double xl = 32.0;

  /// 48dp — between major screen sections
  static const double xl2 = 48.0;

  /// 64dp — empty state vertical centering top/bottom insets
  static const double xl3 = 64.0;

  /// Border radius — small (chips, tags)
  static const double radiusXs = 4.0;

  /// Border radius — medium (cards, snackbars)
  static const double radiusMd = 8.0;

  /// Border radius — large (bottom sheets, dialogs)
  static const double radiusLg = 12.0;

  /// Border radius — extra large (modal containers)
  static const double radiusXl = 16.0;

  /// Border radius — full circle (avatars, FABs)
  static const double radiusFull = 999.0;
}

enum HoomiDensity { compact, comfortable, cozy }

/// Visual style variant for HoomiCard.
/// Defined here alongside HoomiDensity so AppearanceNotifier can import it
/// without a circular dependency on hoomi_card.dart.
enum HoomiCardStyle { flat, outlined, elevated }

enum HoomiBottomBarStyle { notched, flat, liquidGlass }

extension HoomiDensityTokens on HoomiDensity {
  double get rowPad => switch (this) {
    HoomiDensity.compact => 10.0,
    HoomiDensity.comfortable => 14.0,
    HoomiDensity.cozy => 18.0,
  };

  double get cardPad => switch (this) {
    HoomiDensity.compact => 12.0,
    HoomiDensity.comfortable => 16.0,
    HoomiDensity.cozy => 20.0,
  };

  double get gap => switch (this) {
    HoomiDensity.compact => 10.0,
    HoomiDensity.comfortable => 14.0,
    HoomiDensity.cozy => 18.0,
  };

  double get listItemHeight => switch (this) {
    HoomiDensity.compact => 56.0,
    HoomiDensity.comfortable => 64.0,
    HoomiDensity.cozy => 72.0,
  };

  double get fontShift => switch (this) {
    HoomiDensity.compact => -1.0,
    HoomiDensity.comfortable => 0.0,
    HoomiDensity.cozy => 1.0,
  };
}
