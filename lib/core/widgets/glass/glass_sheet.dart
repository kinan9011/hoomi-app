import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/hoomi_glass.dart';
import 'glass_buttons.dart';
import 'glass_card.dart' show GlassInk;
import 'glass_text.dart';

/// Opens a glass sheet (`SheetFrame`, `hoomi-core.jsx:386-412`) with a title
/// row and close button.
///
/// Below 900 px it is a modal bottom sheet (handle, max 84 % of the screen;
/// [tall]: 90 % max, 70 % min); from 900 px a centred 560 px dialog (max
/// 82 %). [builder]'s content scrolls inside the frame, so it must not be an
/// unbounded scrollable itself.
///
/// [dismissible] (null = always) can turn dismissing off while the content is
/// busy, e.g. a save in flight: when it holds false the header close button is
/// disabled and the barrier / back gesture are ignored. Passing it also turns
/// off drag-to-dismiss on the phone sheet (that gesture cannot follow a live
/// value).
Future<T?> showGlassSheet<T>(
  BuildContext context, {
  required String title,
  required WidgetBuilder builder,
  bool tall = false,
  ValueListenable<bool>? dismissible,
}) {
  final g = context.glass;
  if (MediaQuery.sizeOf(context).width >= 900) {
    return showDialog<T>(
      context: context,
      barrierColor: g.scrim,
      builder: (context) => _DismissScope(
        dismissible: dismissible,
        child: _GlassDialogFrame(
          title: title,
          builder: builder,
          dismissible: dismissible,
        ),
      ),
    );
  }
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: g.scrim,
    elevation: 0,
    enableDrag: dismissible == null,
    builder: (context) => _DismissScope(
      dismissible: dismissible,
      child: _GlassSheetFrame(
        title: title,
        builder: builder,
        tall: tall,
        dismissible: dismissible,
      ),
    ),
  );
}

/// Applies [dismissible] to back / barrier dismissal of the route.
class _DismissScope extends StatelessWidget {
  const _DismissScope({required this.dismissible, required this.child});

  final ValueListenable<bool>? dismissible;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final d = dismissible;
    if (d == null) return child;
    return ValueListenableBuilder<bool>(
      valueListenable: d,
      builder: (context, ok, child) => PopScope(canPop: ok, child: child!),
      child: child,
    );
  }
}

final ValueNotifier<bool> _alwaysDismissible = ValueNotifier<bool>(true);

class _SheetHeader extends StatelessWidget {
  const _SheetHeader({required this.title, this.dismissible});

  final String title;
  final ValueListenable<bool>? dismissible;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: FitLongWordsText(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 21, weight: FontWeight.w800),
            ),
          ),
        ),
        const SizedBox(width: 10),
        ValueListenableBuilder<bool>(
          valueListenable: dismissible ?? _alwaysDismissible,
          builder: (context, ok, _) => HIconButton(
            icon: Icons.close_rounded,
            label: AppLocalizations.of(context)!.commonClose,
            size: 40,
            onPressed: ok ? () => Navigator.of(context).pop() : null,
          ),
        ),
      ],
    );
  }
}

class _GlassSheetFrame extends StatelessWidget {
  const _GlassSheetFrame({
    required this.title,
    required this.builder,
    required this.tall,
    this.dismissible,
  });

  final String title;
  final WidgetBuilder builder;
  final bool tall;
  final ValueListenable<bool>? dismissible;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final mq = MediaQuery.of(context);
    final h = mq.size.height;
    final radius = BorderRadius.vertical(top: Radius.circular(g.radius + 8));
    return Padding(
      padding: EdgeInsets.only(bottom: mq.viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: h * (tall ? 0.9 : 0.84),
          minHeight: tall ? h * 0.7 : 0,
        ),
        child: Semantics(
          scopesRoute: true,
          namesRoute: true,
          label: title,
          explicitChildNodes: true,
          child: ClipRRect(
            borderRadius: radius,
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: g.sheetBlur,
                sigmaY: g.sheetBlur,
              ),
              child: DecoratedBox(
                decoration: g.sheet.copyWith(
                  borderRadius: radius,
                  boxShadow: const [],
                ),
                child: GlassInk(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      18,
                      10,
                      18,
                      36 + mq.padding.bottom,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Container(
                            width: 40,
                            height: 5,
                            margin: const EdgeInsets.only(bottom: 10),
                            decoration: BoxDecoration(
                              color: g.hair,
                              borderRadius: BorderRadius.circular(9),
                            ),
                          ),
                        ),
                        _SheetHeader(title: title, dismissible: dismissible),
                        const SizedBox(height: 14),
                        Flexible(
                          fit: tall ? FlexFit.tight : FlexFit.loose,
                          child: SingleChildScrollView(child: builder(context)),
                        ),
                      ],
                    ),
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

class _GlassDialogFrame extends StatelessWidget {
  const _GlassDialogFrame({
    required this.title,
    required this.builder,
    this.dismissible,
  });

  final String title;
  final WidgetBuilder builder;
  final ValueListenable<bool>? dismissible;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final radius = BorderRadius.circular(g.radius + 6);
    return Dialog(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: radius),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 560,
          maxHeight: MediaQuery.sizeOf(context).height * 0.82,
        ),
        child: SizedBox(
          width: 560,
          child: ClipRRect(
            borderRadius: radius,
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: g.sheetBlur,
                sigmaY: g.sheetBlur,
              ),
              child: DecoratedBox(
                decoration: g.sheet.copyWith(
                  borderRadius: radius,
                  boxShadow: const [],
                ),
                child: GlassInk(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 26),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _SheetHeader(title: title, dismissible: dismissible),
                        const SizedBox(height: 16),
                        Flexible(
                          child: SingleChildScrollView(child: builder(context)),
                        ),
                      ],
                    ),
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
