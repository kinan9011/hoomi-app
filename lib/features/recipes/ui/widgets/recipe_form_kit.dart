import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// Shared building blocks for the recipe create/edit forms and their
/// ingredient/step modals: locale-aware number parsing, modal presentation
/// (dialog on wide screens, bottom sheet on phones) and the discard prompt.

/// Backend `name`/`title` columns are `MaxLen(255)`.
const int recipeNameMaxLength = 255;

/// Backend `description` column is `MaxLen(1000)`.
const int recipeDescriptionMaxLength = 1000;

/// Below this width modals are presented as bottom sheets.
const double recipeSheetBreakpoint = 600;

const Map<String, String> _vulgarFractions = {
  '½': '1/2',
  '⅓': '1/3',
  '⅔': '2/3',
  '¼': '1/4',
  '¾': '3/4',
  '⅕': '1/5',
  '⅖': '2/5',
  '⅗': '3/5',
  '⅘': '4/5',
  '⅙': '1/6',
  '⅚': '5/6',
  '⅛': '1/8',
  '⅜': '3/8',
  '⅝': '5/8',
  '⅞': '7/8',
};

String _decimalSeparator(Locale locale) {
  try {
    return NumberFormat.decimalPattern(locale.toString()).symbols.DECIMAL_SEP;
  } catch (_) {
    return '.';
  }
}

num _tidy(num value) {
  if (value == value.truncateToDouble()) return value.toInt();
  return double.parse(value.toStringAsFixed(3));
}

/// Parses a quantity typed by the user.
///
/// Accepts whole numbers, decimals with either `.` or the locale's decimal
/// separator (`1,5` in German), Arabic-Indic digits, and fractions such as
/// `1/2`, `1 1/2`, `½` or `1½`. Never treats a lone separator as grouping, so
/// `0.5` stays 0.5 in German instead of becoming 5. Returns null when the
/// text is not a number.
num? parseRecipeNumber(String raw, Locale locale) {
  var value = raw
      .trim()
      .replaceAllMapped(RegExp('[٠-٩۰-۹]'), (m) {
        final c = m[0]!.codeUnitAt(0);
        return String.fromCharCode(0x30 + c - (c >= 0x06F0 ? 0x06F0 : 0x0660));
      })
      .replaceAll('٫', '.')
      .replaceAll('٬', ',')
      .replaceAll('⁄', '/')
      .replaceAll(RegExp(r'[  ]'), ' ');
  if (value.isEmpty) return null;

  _vulgarFractions.forEach((glyph, fraction) {
    value = value.replaceAll(glyph, ' $fraction');
  });
  value = value.trim().replaceAll(RegExp(r'\s+'), ' ');

  final mixed = RegExp(r'^(\d+) (\d+)/(\d+)$').firstMatch(value);
  if (mixed != null) {
    final denominator = int.parse(mixed[3]!);
    if (denominator == 0) return null;
    return _tidy(int.parse(mixed[1]!) + int.parse(mixed[2]!) / denominator);
  }
  final fraction = RegExp(r'^(\d+) ?/ ?(\d+)$').firstMatch(value);
  if (fraction != null) {
    final denominator = int.parse(fraction[2]!);
    if (denominator == 0) return null;
    return _tidy(int.parse(fraction[1]!) / denominator);
  }

  value = value.replaceAll(' ', '');
  if (_decimalSeparator(locale) == ',') {
    if (value.contains(',')) {
      value = value.replaceAll('.', '').replaceAll(',', '.');
    } else if ('.'.allMatches(value).length > 1) {
      value = value.replaceAll('.', '');
    }
  } else if (value.contains('.') || ','.allMatches(value).length > 1) {
    value = value.replaceAll(',', '');
  } else {
    // A single comma without a dot: most likely a decimal comma typed on a
    // keyboard that offers no dot (e.g. "1,5"), not "15".
    final parts = value.split(',');
    if (parts.length == 2 && parts[1].length != 3) {
      value = '${parts[0]}.${parts[1]}';
    } else {
      value = value.replaceAll(',', '');
    }
  }

  if (!RegExp(r'^-?\d*\.?\d+$').hasMatch(value)) return null;
  final parsed = num.tryParse(value);
  if (parsed == null || !parsed.isFinite) return null;
  return _tidy(parsed);
}

/// Parses a whole number (servings, minutes, calories). Returns null when
/// the text is not a whole number.
int? parseRecipeInteger(String raw, Locale locale) {
  final value = parseRecipeNumber(raw, locale);
  if (value == null || value is! int) return null;
  return value;
}

/// Formats [value] for an editable field using the locale's decimal
/// separator and no grouping, so it parses back to the same number.
String formatRecipeNumber(num? value, Locale locale) {
  if (value == null) return '';
  final tidy = _tidy(value);
  if (tidy is int) return tidy.toString();
  var text = tidy.toStringAsFixed(3);
  text = text.replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '');
  return _decimalSeparator(locale) == ',' ? text.replaceAll('.', ',') : text;
}

/// Digits only (Latin and Arabic-Indic), capped at [maxDigits].
List<TextInputFormatter> recipeIntegerFormatters({int maxDigits = 5}) => [
  FilteringTextInputFormatter.allow(RegExp('[0-9٠-٩۰-۹]')),
  LengthLimitingTextInputFormatter(maxDigits),
];

/// Digits, separators, spaces and fraction glyphs for quantities.
List<TextInputFormatter> recipeQuantityFormatters() => [
  FilteringTextInputFormatter.allow(
    RegExp('[0-9٠-٩۰-۹.,/ ٫٬⁄½⅓⅔¼¾⅕⅖⅗⅘⅙⅚⅛⅜⅝⅞]'),
  ),
  LengthLimitingTextInputFormatter(12),
];

/// True when a Quill delta holds no visible content. An emptied editor
/// still reports `[{"insert":"\n"}]`, which must not count as text.
bool isQuillDeltaBlank(List<dynamic> delta) {
  for (final op in delta) {
    if (op is! Map) continue;
    final insert = op['insert'];
    if (insert is String) {
      if (insert.trim().isNotEmpty) return false;
    } else if (insert != null) {
      return false; // embed (image, etc.)
    }
  }
  return true;
}

/// Asks whether unsaved changes should be thrown away. Resolves to `true`
/// only when the user explicitly chooses to discard.
Future<bool> confirmRecipeDiscard(BuildContext context) async {
  final l10n = AppLocalizations.of(context)!;
  final discard = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.recipeFormDiscardTitle),
      content: Text(l10n.recipeFormDiscardBody),
      actions: [
        HButton.ghost(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          label: l10n.recipeFormKeepEditing,
        ),
        HButton.danger(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          label: l10n.recipeFormDiscard,
        ),
      ],
    ),
  );
  return discard == true;
}

class _RecipeModalPresentation extends InheritedWidget {
  const _RecipeModalPresentation({required this.asSheet, required super.child});

  final bool asSheet;

  @override
  bool updateShouldNotify(_RecipeModalPresentation oldWidget) =>
      asSheet != oldWidget.asSheet;
}

/// Shows a form modal: a bottom sheet on phones, a dialog on wider screens.
/// The builder should return a [RecipeFormModalFrame].
Future<T?> showRecipeFormModal<T>({
  required BuildContext context,
  required WidgetBuilder builder,
}) {
  if (MediaQuery.sizeOf(context).width < recipeSheetBreakpoint) {
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 640),
      builder: (sheetContext) =>
          _RecipeModalPresentation(asSheet: true, child: builder(sheetContext)),
    );
  }
  return showDialog<T>(
    context: context,
    builder: (dialogContext) =>
        _RecipeModalPresentation(asSheet: false, child: builder(dialogContext)),
  );
}

/// Title + scrollable body + action row, rendered as an [AlertDialog] or as
/// bottom-sheet content depending on how [showRecipeFormModal] presented it.
class RecipeFormModalFrame extends StatelessWidget {
  const RecipeFormModalFrame({
    super.key,
    required this.title,
    required this.content,
    required this.actions,
    this.maxWidth = 620,
  });

  final String title;
  final Widget content;
  final List<Widget> actions;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final asSheet =
        context
            .dependOnInheritedWidgetOfExactType<_RecipeModalPresentation>()
            ?.asSheet ??
        false;
    final titleText = Text(
      title,
      style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
    );
    final body = SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: content,
    );

    if (!asSheet) {
      return AlertDialog(
        title: titleText,
        scrollable: false,
        contentPadding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.lg,
          HoomiSpacing.md,
          HoomiSpacing.lg,
          HoomiSpacing.sm,
        ),
        content: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: SizedBox(width: maxWidth, child: body),
        ),
        actions: actions,
      );
    }

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.lg,
              0,
              HoomiSpacing.lg,
              HoomiSpacing.md,
            ),
            child: Semantics(header: true, child: titleText),
          ),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.lg),
              child: body,
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                HoomiSpacing.md,
              ),
              child: OverflowBar(
                alignment: MainAxisAlignment.end,
                overflowAlignment: OverflowBarAlignment.end,
                spacing: HoomiSpacing.sm,
                overflowSpacing: HoomiSpacing.xs,
                children: actions,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Inline tinted message (info, warning or error) used inside the forms.
class RecipeFormMessage extends StatelessWidget {
  const RecipeFormMessage({
    super.key,
    required this.icon,
    required this.message,
    required this.color,
    this.action,
  });

  final IconData icon;
  final String message;
  final Color color;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(child: Text(message)),
              ?action,
            ],
          ),
        ),
      ),
    );
  }
}

/// Close (x) + title bar of the create/edit form (`ItemNew`,
/// `hoomi-screens1.jsx:118`). The screen draws its own chrome, so this also
/// keeps the status-bar inset.
class RecipeFormTopBar extends StatelessWidget {
  const RecipeFormTopBar({
    super.key,
    required this.title,
    required this.closeLabel,
    required this.onClose,
  });

  final String title;
  final String closeLabel;

  /// Null while a save is in flight.
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final desk = mq.size.width >= 900;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        desk ? 32 : 16,
        mq.padding.top + (desk ? 22 : 10),
        desk ? 32 : 16,
        desk ? 14 : 10,
      ),
      child: Row(
        children: [
          HIconButton(
            icon: Icons.close_rounded,
            label: closeLabel,
            onPressed: onClose,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: desk ? TextAlign.start : TextAlign.center,
                style: hText(
                  context,
                  desk ? 22 : 16,
                  weight: desk ? FontWeight.w800 : FontWeight.w700,
                ),
              ),
            ),
          ),
          // Keeps the title centred against the close button.
          const SizedBox(width: 54),
        ],
      ),
    );
  }
}

/// `ReorderableListView.proxyDecorator` body for rows inside a glass card.
/// The rows are transparent there, so a dragged row gets an opaque backing
/// (the card tint over the theme surface) and does not show the rows below.
Widget recipeDragProxy(BuildContext context, Widget child) {
  final surface = Theme.of(context).colorScheme.surface;
  return Material(
    color: Color.alphaBlend(context.glass.field, surface.withAlpha(255)),
    elevation: 4,
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
    clipBehavior: Clip.antiAlias,
    child: child,
  );
}
