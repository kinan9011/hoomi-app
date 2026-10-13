import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/hoomi_colors.dart';
import '../theme/hoomi_spacing.dart';

/// Reusable bottom sheet widget for destructive confirmation actions.
///
/// Usage:
/// ```dart
/// showModalBottomSheet<void>(
///   context: context,
///   shape: RoundedRectangleBorder(
///     borderRadius: BorderRadius.vertical(
///       top: Radius.circular(HoomiSpacing.radiusXl),
///     ),
///   ),
///   builder: (_) => ConfirmDeleteSheet(
///     icon: Icons.delete_outline,
///     title: 'Delete item?',
///     description: 'This will permanently remove the item.',
///     onConfirm: () => controller.delete(),
///   ),
/// );
/// ```
///
/// [onConfirm] runs exactly once, before the sheet closes. If the callback
/// already closed the sheet itself (e.g. `Navigator.pop(sheetContext, true)`)
/// the sheet does not pop a second time — a second pop would otherwise
/// dismiss the screen underneath.
class ConfirmDeleteSheet extends StatefulWidget {
  const ConfirmDeleteSheet({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.onConfirm,
    this.destructiveLabel,
    this.keepLabel,
    this.content,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onConfirm;

  /// Defaults to the localized "Delete".
  final String? destructiveLabel;

  /// Defaults to the localized "Keep".
  final String? keepLabel;

  /// Optional extra widget (e.g. choices) shown under [description].
  final Widget? content;

  @override
  State<ConfirmDeleteSheet> createState() => _ConfirmDeleteSheetState();
}

class _ConfirmDeleteSheetState extends State<ConfirmDeleteSheet> {
  bool _handled = false;

  void _confirm() {
    if (_handled) return;
    setState(() => _handled = true);
    final route = ModalRoute.of(context);
    final navigator = Navigator.of(context);
    widget.onConfirm();
    _closeIfStillOpen(route, navigator);
  }

  void _keep() {
    if (_handled) return;
    setState(() => _handled = true);
    _closeIfStillOpen(ModalRoute.of(context), Navigator.of(context));
  }

  static void _closeIfStillOpen(
    ModalRoute<Object?>? route,
    NavigatorState nav,
  ) {
    if (route == null) {
      nav.pop();
    } else if (route.isCurrent) {
      nav.pop();
    } else if (route.isActive) {
      // onConfirm pushed something on top; drop the sheet underneath it.
      nav.removeRoute(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>();
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final l10n = AppLocalizations.of(context);
    final danger = colors?.danger ?? colorScheme.error;
    final onDanger = HoomiColors.readableOn(danger);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 32,
              height: 4,
              margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
              decoration: BoxDecoration(
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Icon container
            ExcludeSemantics(
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: danger.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(widget.icon, size: 28, color: danger),
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.only(top: HoomiSpacing.md),
              child: Semantics(
                header: true,
                child: Text(
                  widget.title,
                  style: textTheme.titleLarge?.copyWith(
                    color: colors?.onSurface ?? colorScheme.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            // Description
            Padding(
              padding: const EdgeInsets.only(top: HoomiSpacing.sm),
              child: Text(
                widget.description,
                style: textTheme.bodyMedium?.copyWith(
                  color:
                      colors?.onSurfaceVariant ?? colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            if (widget.content case final content?)
              Padding(
                padding: const EdgeInsets.only(top: HoomiSpacing.md),
                child: content,
              ),

            // Button column
            Padding(
              padding: const EdgeInsets.only(top: HoomiSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Destructive button
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: danger,
                      foregroundColor: onDanger,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: _handled ? null : _confirm,
                    child: Text(
                      widget.destructiveLabel ?? l10n?.delete ?? 'Delete',
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: HoomiSpacing.sm),

                  // Keep button
                  TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor:
                          colors?.onSurfaceVariant ??
                          colorScheme.onSurfaceVariant,
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: _handled ? null : _keep,
                    child: Text(
                      widget.keepLabel ?? l10n?.commonKeep ?? 'Keep',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
