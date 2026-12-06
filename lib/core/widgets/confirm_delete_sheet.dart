import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/hoomi_glass.dart';
import 'glass/glass.dart';

/// Reusable glass bottom sheet for destructive confirmation actions: a
/// danger icon tile, a danger confirm pill and a glass Keep pill.
///
/// Prefer [ConfirmDeleteSheet.show], which opens it in [showGlassSheet] and
/// completes with `true` on confirm. Existing callers that pass it to
/// `showModalBottomSheet` get the same look (the theme's sheet is glass).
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
  }) : _framed = false;

  const ConfirmDeleteSheet._framed({
    required this.icon,
    required this.title,
    required this.description,
    required this.onConfirm,
    this.destructiveLabel,
    this.keepLabel,
    this.content,
  }) : _framed = true;

  /// Opens the confirmation in a glass sheet ([showGlassSheet]: bottom sheet
  /// on phones, centred dialog from 900 px). Completes with `true` when the
  /// user confirmed (after [onConfirm] ran), `false` on Keep or dismissal.
  static Future<bool> show(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    VoidCallback? onConfirm,
    String? destructiveLabel,
    String? keepLabel,
    Widget? content,
  }) async {
    final result = await showGlassSheet<bool>(
      context,
      title: title,
      builder: (_) => ConfirmDeleteSheet._framed(
        icon: icon,
        title: title,
        description: description,
        onConfirm: onConfirm ?? () {},
        destructiveLabel: destructiveLabel,
        keepLabel: keepLabel,
        content: content,
      ),
    );
    return result ?? false;
  }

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

  /// Inside [showGlassSheet]'s frame (which draws handle, title and close);
  /// confirm / keep then pop `true` / `false`.
  final bool _framed;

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
    _closeIfStillOpen(route, navigator, widget._framed ? true : null);
  }

  void _keep() {
    if (_handled) return;
    setState(() => _handled = true);
    _closeIfStillOpen(
      ModalRoute.of(context),
      Navigator.of(context),
      widget._framed ? false : null,
    );
  }

  static void _closeIfStillOpen(
    ModalRoute<Object?>? route,
    NavigatorState nav,
    bool? result,
  ) {
    if (route == null) {
      nav.pop(result);
    } else if (route.isCurrent) {
      nav.pop(result);
    } else if (route.isActive) {
      // onConfirm pushed something on top; drop the sheet underneath it.
      nav.removeRoute(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: _buildSheet);
  }

  Widget _buildSheet(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context);
    final danger = g.tone(HTone.danger);

    final body = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!widget._framed)
          // Drag handle (`SheetFrame`, `hoomi-core.jsx:386`).
          Center(
            child: Container(
              width: 40,
              height: 5,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                color: g.hair,
                borderRadius: BorderRadius.circular(9),
              ),
            ),
          ),

        // Icon tile
        Center(
          child: ExcludeSemantics(
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: danger.bg,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(widget.icon, size: 28, color: danger.fg),
            ),
          ),
        ),

        // Title (the glass frame shows it in its header when framed)
        if (!widget._framed)
          Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Semantics(
              header: true,
              child: Text(
                widget.title,
                style: hText(context, 21, weight: FontWeight.w800),
                textAlign: TextAlign.center,
              ),
            ),
          ),

        // Description
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            widget.description,
            style: hText(context, 15, color: g.inkSoft, height: 1.4),
            textAlign: TextAlign.center,
          ),
        ),

        if (widget.content case final content?)
          Padding(padding: const EdgeInsets.only(top: 16), child: content),

        // Buttons: danger confirm over glass keep.
        Padding(
          padding: const EdgeInsets.only(top: 22),
          child: HButton.danger(
            full: true,
            label: widget.destructiveLabel ?? l10n?.delete ?? 'Delete',
            onPressed: _handled ? null : _confirm,
          ),
        ),
        const SizedBox(height: 10),
        HButton.glass(
          full: true,
          label: widget.keepLabel ?? l10n?.commonKeep ?? 'Keep',
          onPressed: _handled ? null : _keep,
        ),
      ],
    );

    // Framed: [showGlassSheet] already scrolls and pads its content.
    if (widget._framed) return body;
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
        child: body,
      ),
    );
  }
}
