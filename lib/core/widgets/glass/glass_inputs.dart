import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show TextInputFormatter;

import '../../../l10n/app_localizations.dart';
import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_glass.dart';
import 'glass_buttons.dart';
import 'glass_text.dart';

/// Pill text field (`Field`, `hoomi-core.jsx:252`): 52 high, leading [icon],
/// clear button while it has text (and is [enabled]). [maxLength] limits the
/// input without showing a counter (the design has none).
class HField extends StatefulWidget {
  const HField({
    super.key,
    this.controller,
    this.hint,
    this.icon,
    this.autofocus = false,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.enabled = true,
    this.maxLength,
    this.obscureText = false,
  });

  final TextEditingController? controller;
  final String? hint;
  final IconData? icon;
  final bool autofocus;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool enabled;
  final int? maxLength;

  /// Hides the text (secrets); also turns off autocorrect and suggestions.
  final bool obscureText;

  @override
  State<HField> createState() => _HFieldState();
}

class _HFieldState extends State<HField> {
  TextEditingController? _own;
  TextEditingController get _c =>
      widget.controller ?? (_own ??= TextEditingController());

  @override
  void initState() {
    super.initState();
    _c.addListener(_changed);
  }

  @override
  void didUpdateWidget(HField old) {
    super.didUpdateWidget(old);
    if (old.controller != widget.controller) {
      (old.controller ?? _own)?.removeListener(_changed);
      _c.addListener(_changed);
    }
  }

  @override
  void dispose() {
    _c.removeListener(_changed);
    _own?.dispose();
    super.dispose();
  }

  void _changed() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 8, 0),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: g.hair),
      ),
      child: Row(
        children: [
          if (widget.icon != null) ...[
            Icon(widget.icon, size: 22, color: g.inkMuted),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: TextField(
              controller: _c,
              autofocus: widget.autofocus,
              keyboardType: widget.keyboardType,
              textInputAction: widget.textInputAction,
              inputFormatters: widget.inputFormatters,
              enabled: widget.enabled,
              maxLength: widget.maxLength,
              obscureText: widget.obscureText,
              autocorrect: !widget.obscureText,
              enableSuggestions: !widget.obscureText,
              onChanged: widget.onChanged,
              onSubmitted: widget.onSubmitted,
              style: hText(context, 16),
              cursorColor: g.accent,
              decoration: InputDecoration(
                isDense: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                // No counter under the pill when maxLength is set.
                counterText: '',
                hintText: widget.hint,
                hintStyle: hText(
                  context,
                  16,
                  color: g.ink.withValues(alpha: 0.55),
                ),
              ),
            ),
          ),
          if (_c.text.isNotEmpty && widget.enabled)
            IconButton(
              tooltip: AppLocalizations.of(context)!.commonClear,
              onPressed: () {
                _c.clear();
                widget.onChanged?.call('');
              },
              icon: Icon(Icons.cancel_rounded, size: 20, color: g.inkMuted),
            )
          else
            const SizedBox(width: 8),
        ],
      ),
    );
  }
}

/// One option of an [HSeg]. Icon-only options need a [tooltip] for screen
/// readers.
class HSegOption<T> {
  const HSegOption({required this.value, this.label, this.icon, this.tooltip});

  final T value;
  final String? label;
  final IconData? icon;
  final String? tooltip;
}

/// Segmented control (`Seg`, `hoomi-core.jsx:239`). The accent fill is 42
/// high inside the 50 high pill; each segment's tap target covers the pill's
/// full height (the 4 px padding included), so it stays ≥ 44.
class HSeg<T> extends StatelessWidget {
  const HSeg({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  final List<HSegOption<T>> options;
  final T value;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final pill = BorderRadius.circular(999);
    return Container(
      // Vertical 4 lives inside each segment, so its tap area spans it.
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: pill,
        border: Border.all(color: g.hair),
      ),
      child: Row(
        children: [
          for (var i = 0; i < options.length; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(child: _segment(context, options[i], pill)),
          ],
        ],
      ),
    );
  }

  Widget _segment(BuildContext context, HSegOption<T> o, BorderRadius pill) {
    final g = context.glass;
    final on = o.value == value;
    final fg = on ? g.accentInk : g.ink;
    Widget seg = Semantics(
      button: true,
      selected: on,
      label: o.label ?? o.tooltip,
      onTap: o.label == null ? () => onChanged(o.value) : null,
      excludeSemantics: o.label == null,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: pill,
          onTap: () => onChanged(o.value),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Ink(
              decoration: BoxDecoration(
                color: on ? g.accent : Colors.transparent,
                borderRadius: pill,
              ),
              child: Container(
                constraints: const BoxConstraints(minHeight: 42),
                padding: const EdgeInsets.symmetric(horizontal: 6),
                alignment: Alignment.center,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (o.icon != null) Icon(o.icon, size: 18, color: fg),
                    if (o.icon != null && o.label != null)
                      const SizedBox(width: 6),
                    if (o.label != null)
                      Flexible(
                        child: Text(
                          o.label!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: hText(
                            context,
                            13.5,
                            weight: FontWeight.w700,
                            color: fg,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    if (o.tooltip != null) seg = Tooltip(message: o.tooltip!, child: seg);
    return seg;
  }
}

/// On/off switch (`Toggle`, `hoomi-core.jsx:230`): 54×32 track, white knob
/// with a check when on. When not [enabled] it ignores taps and fades to
/// 0.38 like Material's disabled controls.
class HToggle extends StatelessWidget {
  const HToggle({
    super.key,
    required this.value,
    required this.onChanged,
    required this.semanticLabel,
    this.enabled = true,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String semanticLabel;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final dur = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 200);
    final off = g.dark
        ? HoomiColors.oklch(1, 0, 0, 0.18)
        : HoomiColors.oklch(0.3, 0.02, 0, 0.16);
    final VoidCallback? tap = enabled ? () => onChanged(!value) : null;
    return Semantics(
      toggled: value,
      enabled: enabled,
      label: semanticLabel,
      onTap: tap,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: tap,
        child: Opacity(
          opacity: enabled ? 1 : 0.38,
          child: SizedBox(
            // 44 px tall hit area around the 32 px track.
            height: 44,
            child: Center(
              child: AnimatedContainer(
                duration: dur,
                width: 54,
                height: 32,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: value ? g.accent : off,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: AnimatedAlign(
                  duration: dur,
                  curve: Curves.easeOut,
                  alignment: value
                      ? AlignmentDirectional.centerEnd
                      : AlignmentDirectional.centerStart,
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 1),
                          blurRadius: 4,
                          color: Color(0x40000000),
                        ),
                      ],
                    ),
                    child: value
                        ? Icon(Icons.check_rounded, size: 16, color: g.accent)
                        : null,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Labelled slider with the current value on the right
/// (`HSlider`, `hoomi-screens2.jsx:221`).
class HSlider extends StatelessWidget {
  const HSlider({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    this.step,
    this.format,
    required this.onChanged,
    this.onChangeEnd,
  });

  final String label;
  final double value, min, max;
  final double? step;
  final String Function(double)? format;
  final ValueChanged<double> onChanged;

  /// Called once when a drag (or tap / key step) ends, e.g. to persist a
  /// value that [onChanged] only applied live.
  final ValueChanged<double>? onChangeEnd;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final text = format?.call(value) ?? _plain(value);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: hText(context, 15, weight: FontWeight.w700),
                ),
              ),
              Text(
                text,
                style: hText(
                  context,
                  15,
                  weight: FontWeight.w700,
                  color: g.inkSoft,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 28,
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                overlayShape: SliderComponentShape.noOverlay,
                padding: EdgeInsets.zero,
              ),
              // Names the slider for screen readers; the value comes from
              // the formatter.
              child: Semantics(
                label: label,
                child: Slider(
                  value: value.clamp(min, max),
                  min: min,
                  max: max,
                  divisions: step == null || step! <= 0
                      ? null
                      : ((max - min) / step!).round(),
                  label: text,
                  semanticFormatterCallback: (_) => text,
                  onChanged: onChanged,
                  onChangeEnd: onChangeEnd,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static String _plain(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
}

/// Quantity stepper pill with − / + (`hoomi-screens1.jsx:151`). Never goes
/// below [min]. The 42 px round buttons get 44 px tap targets
/// ([HIconButton] pads sizes under 44).
class HStepper extends StatelessWidget {
  const HStepper({
    super.key,
    required this.value,
    this.min = 1,
    required this.onChanged,
    this.unit,
    this.decLabel,
    this.incLabel,
    this.semanticLabel,
  });

  final num value;
  final num min;
  final ValueChanged<num> onChanged;
  final String? unit;

  /// Button labels; default to the localized "Decrease / Increase quantity".
  final String? decLabel, incLabel;

  /// What the value is, for screen readers; defaults to "Quantity".
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    String show(num v) => unit == null ? '$v' : '$v $unit';
    final shown = show(value);
    final canDecrease = value > min;
    void decrease() {
      final next = value - 1;
      onChanged(next < min ? min : next);
    }

    void increase() => onChanged(value + 1);

    // An adjustable node (value + increase/decrease, like a slider) so
    // screen readers announce the value; the − / + buttons stay reachable
    // as its children.
    return Semantics(
      container: true,
      label: semanticLabel ?? l10n.quantity,
      value: shown,
      increasedValue: show(value + 1),
      decreasedValue: canDecrease
          ? show(value - 1 < min ? min : value - 1)
          : null,
      onIncrease: increase,
      onDecrease: canDecrease ? decrease : null,
      child: _stepper(context, g, l10n, shown, canDecrease, decrease, increase),
    );
  }

  Widget _stepper(
    BuildContext context,
    HoomiGlass g,
    AppLocalizations l10n,
    String shown,
    bool canDecrease,
    VoidCallback decrease,
    VoidCallback increase,
  ) {
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: g.hair),
      ),
      child: Row(
        children: [
          HIconButton(
            icon: Icons.remove_rounded,
            label: decLabel ?? l10n.decreaseQuantityTooltip,
            size: 42,
            onPressed: canDecrease ? decrease : null,
          ),
          Expanded(
            // Announced as the node's value.
            child: ExcludeSemantics(
              child: Text(
                shown,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 18, weight: FontWeight.w800),
              ),
            ),
          ),
          HIconButton(
            icon: Icons.add_rounded,
            label: incLabel ?? l10n.increaseQuantityTooltip,
            size: 42,
            onPressed: increase,
          ),
        ],
      ),
    );
  }
}
