import 'package:flutter/widgets.dart';

/// Constants for responsive breakpoints.
/// These values follow the Hoomi UI Specification.
abstract class HoomiBreakpoints {
  /// The maximum width for a compact layout (e.g., phones).
  static const double compact = 600;

  /// The maximum width for a medium layout (e.g., tablets in portrait).
  static const double medium = 900;
}

/// Enum representing the possible layout breakpoints for the application.
enum LayoutBreakpoint {
  /// < 600dp: Phone
  compact,

  /// 600–899dp: Tablet portrait
  medium,

  /// ≥ 900dp: Tablet landscape / Desktop
  expanded,
}

/// Extension on [BoxConstraints] to easily determine the current breakpoint.
extension LayoutBreakpointX on BoxConstraints {
  /// Returns the [LayoutBreakpoint] based on the current maximum width.
  LayoutBreakpoint get breakpoint {
    if (maxWidth < HoomiBreakpoints.compact) {
      return LayoutBreakpoint.compact;
    } else if (maxWidth < HoomiBreakpoints.medium) {
      return LayoutBreakpoint.medium;
    } else {
      return LayoutBreakpoint.expanded;
    }
  }
}

/// Extension on [BuildContext] to easily determine the current breakpoint.
extension LayoutBreakpointContextX on BuildContext {
  /// Returns the [LayoutBreakpoint] based on the current screen size.
  LayoutBreakpoint get breakpoint {
    final width = MediaQuery.sizeOf(this).width;
    if (width < HoomiBreakpoints.compact) {
      return LayoutBreakpoint.compact;
    } else if (width < HoomiBreakpoints.medium) {
      return LayoutBreakpoint.medium;
    } else {
      return LayoutBreakpoint.expanded;
    }
  }

  /// Returns true if the current breakpoint is compact.
  bool get isCompact => breakpoint == LayoutBreakpoint.compact;

  /// Returns true if the current breakpoint is medium.
  bool get isMedium => breakpoint == LayoutBreakpoint.medium;

  /// Returns true if the current breakpoint is expanded.
  bool get isExpanded => breakpoint == LayoutBreakpoint.expanded;
}
