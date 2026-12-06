import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/hoomi_glass.dart';
import '../../widgets/glass/glass.dart';

/// Side gutter of a glass screen: 16 on phones, centred at
/// [GlassScreen.maxContentWidth] (min 32) from 900 px. For screens that
/// scroll with slivers and so cannot use [GlassScreen] itself.
double pantryGutter(double width) => width >= 900
    ? math.max(32.0, (width - GlassScreen.maxContentWidth) / 2)
    : 16.0;

/// Pill search field (`Field`, `hoomi-core.jsx:252`) that, unlike [HField],
/// exposes a [focusNode] (Ctrl/Cmd+F) and a screen-reader [label]. Holds one
/// plain [TextField]; the clear button shows while there is text or focus.
class PantrySearchField extends StatelessWidget {
  const PantrySearchField({
    super.key,
    required this.controller,
    required this.hint,
    required this.clearTooltip,
    this.label,
    this.focusNode,
    this.onChanged,
    this.onClear,
  });

  final TextEditingController controller;
  final String hint;
  final String clearTooltip;
  final String? label;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;

  /// Defaults to clearing [controller] and reporting `''` to [onChanged].
  final VoidCallback? onClear;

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
          Icon(Icons.search_rounded, size: 22, color: g.inkMuted),
          const SizedBox(width: 10),
          Expanded(
            child: Semantics(
              label: label,
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: onChanged,
                textInputAction: TextInputAction.search,
                autocorrect: false,
                enableSuggestions: false,
                style: hText(context, 16),
                cursorColor: g.accent,
                decoration: InputDecoration(
                  isDense: true,
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  hintText: hint,
                  hintStyle: hText(
                    context,
                    16,
                    color: g.ink.withValues(alpha: 0.55),
                  ),
                ),
              ),
            ),
          ),
          ListenableBuilder(
            listenable: Listenable.merge([controller, ?focusNode]),
            builder: (context, _) {
              final show =
                  controller.text.isNotEmpty || (focusNode?.hasFocus ?? false);
              if (!show) return const SizedBox(width: 8);
              return IconButton(
                tooltip: clearTooltip,
                onPressed:
                    onClear ??
                    () {
                      controller.clear();
                      onChanged?.call('');
                    },
                icon: Icon(Icons.cancel_rounded, size: 20, color: g.inkMuted),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Horizontal strip of chips, 48 high so each [HChip] stretches to the
/// tap-target guideline, scrolling instead of overflowing.
class PantryChipRow extends StatelessWidget {
  const PantryChipRow({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              children[i],
            ],
          ],
        ),
      ),
    );
  }
}

/// Body of a pantry category card (food and supplies): [thumb], [texts] and
/// [actions] in a row; at phone width + large text, when the title would get
/// fewer than ~10 characters, thumb and actions go on top and the texts get
/// the full card width instead of breaking the name letter by letter.
/// [actionsWidth] is the room the thumb and actions take beside the texts.
class PantryCategoryRowLayout extends StatelessWidget {
  const PantryCategoryRowLayout({
    super.key,
    required this.maxWidth,
    required this.actionsWidth,
    required this.thumb,
    required this.texts,
    required this.actions,
  });

  final double maxWidth;
  final double actionsWidth;
  final Widget thumb;
  final Widget texts;
  final Widget actions;

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    if (maxWidth - actionsWidth < 100 * textScale) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [thumb, const Spacer(), actions]),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 10),
            child: texts,
          ),
        ],
      );
    }
    return Row(
      children: [
        thumb,
        const SizedBox(width: 14),
        Expanded(child: texts),
        actions,
      ],
    );
  }
}
