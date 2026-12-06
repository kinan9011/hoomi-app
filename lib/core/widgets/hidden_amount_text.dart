import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/hoomi_spacing.dart';

/// Glyphs shown in place of a hidden amount. Not translated: it is a symbol,
/// and screen readers get [AppLocalizations.amountHiddenLabel] instead.
const String kHiddenAmountMask = '••••';

/// Minimum tap target of the masked amount (Material guideline).
const double kHiddenAmountTapTarget = 48;

/// Builds the visible amount widget from a string (the real amount or the
/// mask), so callers keep their own text treatment (e.g. a FittedBox).
typedef HiddenAmountBuilder =
    Widget Function(BuildContext context, String text);

/// Shows [text] unless [hidden] is set, in which case it shows
/// [kHiddenAmountMask] until the user taps it.
///
/// Mirrors the expenses `hideAmount` transaction flag. The flag only affects
/// display: totals and charts keep the real numbers (the backend and the web
/// client never exclude hidden amounts from aggregates).
///
/// A reveal lasts for the app session. When [revealKey] (usually the
/// transaction id) is given, it is remembered across rebuilds and across
/// screens, so a row revealed in a list stays revealed in the detail view;
/// without it, the reveal lives as long as this widget's state.
class HiddenAmountText extends StatefulWidget {
  const HiddenAmountText({
    super.key,
    required this.text,
    required this.hidden,
    this.revealKey,
    this.style,
    this.alignment = AlignmentDirectional.centerEnd,
    this.builder,
  });

  /// The formatted amount, including any sign.
  final String text;

  /// Whether the amount is masked (the transaction's `hideAmount`).
  final bool hidden;

  /// Stable id used to remember the reveal for the session.
  final String? revealKey;

  /// Style for both the amount and the mask (ignored when [builder] is set).
  final TextStyle? style;

  /// Where the mask sits inside its enlarged tap target.
  final AlignmentGeometry alignment;

  /// Optional custom renderer for the text; defaults to a one-line [Text].
  final HiddenAmountBuilder? builder;

  static final Set<String> _revealedKeys = <String>{};

  /// Whether the amount keyed by [revealKey] was revealed this session.
  static bool isRevealed(String? revealKey) =>
      revealKey != null && _revealedKeys.contains(revealKey);

  /// Whether an amount with this flag and key is currently masked.
  static bool isMasked({required bool hidden, String? revealKey}) =>
      hidden && !isRevealed(revealKey);

  /// [amount] for screen readers, or "Amount hidden" while masked. Use it
  /// when a parent builds a combined semantics label for a whole row.
  static String semanticsAmount(
    BuildContext context, {
    required String amount,
    required bool hidden,
    String? revealKey,
  }) => isMasked(hidden: hidden, revealKey: revealKey)
      ? AppLocalizations.of(context)!.amountHiddenLabel
      : amount;

  /// Forgets every reveal (e.g. on sign-out, or between tests).
  static void resetReveals() => _revealedKeys.clear();

  @override
  State<HiddenAmountText> createState() => _HiddenAmountTextState();
}

class _HiddenAmountTextState extends State<HiddenAmountText> {
  bool _revealedLocally = false;

  bool get _masked =>
      widget.hidden &&
      !_revealedLocally &&
      !HiddenAmountText.isRevealed(widget.revealKey);

  void _reveal() {
    final key = widget.revealKey;
    if (key != null) HiddenAmountText._revealedKeys.add(key);
    setState(() => _revealedLocally = true);
  }

  Widget _render(BuildContext context, String text) {
    final builder = widget.builder;
    if (builder != null) return builder(context, text);
    return Text(
      text,
      style: widget.style,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_masked) return _render(context, widget.text);

    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      container: true,
      button: true,
      label: l10n.amountHiddenLabel,
      onTapHint: l10n.amountRevealHint,
      onTap: _reveal,
      excludeSemantics: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: _reveal,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minWidth: kHiddenAmountTapTarget,
              minHeight: kHiddenAmountTapTarget,
            ),
            child: Align(
              alignment: widget.alignment,
              widthFactor: 1,
              heightFactor: 1,
              child: _render(context, kHiddenAmountMask),
            ),
          ),
        ),
      ),
    );
  }
}
