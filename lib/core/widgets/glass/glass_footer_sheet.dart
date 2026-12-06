import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../theme/hoomi_glass.dart';
import '../../theme/hoomi_spacing.dart';
import '../fold_aware_pane.dart';
import 'glass_buttons.dart';
import 'glass_text.dart';

/// Opens a [GlassFooterSheet] built by [builder]: below 900 px a transparent
/// modal bottom sheet, from 900 px a centred dialog (the same split as
/// `showGlassSheet`).
///
/// Use it instead of `showGlassSheet` when the content is its own scrollable
/// (e.g. a `ReorderableListView`) or needs a pinned footer; the frame does not
/// wrap [builder] in a scroll view.
Future<T?> showGlassFooterSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) {
  final g = context.glass;
  if (MediaQuery.sizeOf(context).width >= 900) {
    return showDialog<T>(
      context: context,
      barrierColor: g.scrim,
      builder: builder,
    );
  }
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: false,
    backgroundColor: Colors.transparent,
    barrierColor: g.scrim,
    elevation: 0,
    builder: builder,
  );
}

/// Glass sheet frame with a title row, a [body] that fills the frame (it
/// scrolls itself) and a pinned [footer] (`SheetFrame`, `hoomi-core.jsx:386`).
///
/// Below 900 px it is a bottom sheet (handle, top radius, up to 92 % of the
/// screen); from 900 px a centred card of at most [maxWidth] and 82 % of the
/// height. Open it with [showGlassFooterSheet].
class GlassFooterSheet extends StatelessWidget {
  const GlassFooterSheet({
    super.key,
    required this.title,
    required this.closeLabel,
    required this.onClose,
    required this.body,
    required this.footer,
    this.subtitle,
    this.busy = false,
    this.maxWidth = 680,
  });

  final String title;
  final String? subtitle;
  final String closeLabel;

  /// Null disables Close (e.g. while a save is in flight).
  final VoidCallback? onClose;
  final Widget body;
  final Widget footer;

  /// Shows a thin progress bar under the header.
  final bool busy;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final g = context.glass;
    final desk = mq.size.width >= 900;
    final radius = desk
        ? BorderRadius.circular(g.radius + 6)
        : BorderRadius.vertical(top: Radius.circular(g.radius + 8));
    final maxHeight = math.max(
      0.0,
      desk
          ? math.min(
              mq.size.height * 0.82,
              mq.size.height - mq.viewInsets.bottom - 48,
            )
          : math.min(
              mq.size.height * 0.92,
              mq.size.height -
                  mq.viewInsets.bottom -
                  mq.padding.top -
                  HoomiSpacing.md,
            ),
    );

    final card = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth, maxHeight: maxHeight),
      child: Semantics(
        scopesRoute: true,
        namesRoute: true,
        explicitChildNodes: true,
        label: title,
        child: ClipRRect(
          borderRadius: radius,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: g.sheetBlur, sigmaY: g.sheetBlur),
            child: DecoratedBox(
              decoration: g.sheet.copyWith(
                borderRadius: radius,
                boxShadow: const [],
              ),
              child: Material(
                type: MaterialType.transparency,
                child: Column(
                  children: [
                    _FooterSheetHeader(
                      title: title,
                      subtitle: subtitle,
                      closeLabel: closeLabel,
                      onClose: onClose,
                      handle: !desk,
                    ),
                    if (busy)
                      const LinearProgressIndicator(minHeight: 2)
                    else
                      Divider(height: 1, color: g.hair),
                    Expanded(child: body),
                    Divider(height: 1, color: g.hair),
                    footer,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    return HoomiFoldAwarePane(
      child: Padding(
        padding: EdgeInsets.only(bottom: mq.viewInsets.bottom),
        child: desk
            ? Center(
                child: Padding(padding: const EdgeInsets.all(24), child: card),
              )
            : SafeArea(
                top: false,
                child: Align(alignment: Alignment.bottomCenter, child: card),
              ),
      ),
    );
  }
}

class _FooterSheetHeader extends StatelessWidget {
  const _FooterSheetHeader({
    required this.title,
    required this.subtitle,
    required this.closeLabel,
    required this.onClose,
    required this.handle,
  });

  final String title;
  final String? subtitle;
  final String closeLabel;
  final VoidCallback? onClose;
  final bool handle;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(18, handle ? 10 : 18, 14, 12),
      child: Column(
        children: [
          if (handle) ...[
            Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                color: g.hair,
                borderRadius: BorderRadius.circular(9),
              ),
            ),
            const SizedBox(height: 10),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: hText(context, 21, weight: FontWeight.w800),
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        subtitle!,
                        style: hText(context, 14, color: g.inkSoft),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 10),
              HIconButton(
                icon: Icons.close_rounded,
                label: closeLabel,
                size: 44,
                onPressed: onClose,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
