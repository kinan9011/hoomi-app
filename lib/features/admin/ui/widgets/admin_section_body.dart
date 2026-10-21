import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/inline_error_banner.dart';
import '../../../../core/widgets/one_ui.dart';

/// Readable width for list-style admin destinations on large screens.
const double kAdminListMaxWidth = 960;

/// Shared composition for first-depth destinations inside [AdminShell].
///
/// The shell owns global navigation. This body owns each destination's
/// viewing area, constrained interaction area, refresh behavior, and inline
/// recoverable error presentation.
class AdminSectionBody extends StatelessWidget {
  const AdminSectionBody({
    super.key,
    required this.title,
    required this.subtitle,
    required this.slivers,
    this.action,
    this.errorMessage,
    this.retryLabel,
    this.onRetry,
    this.onRefresh,
    this.scrollController,
    this.maxWidth = HoomiOneUi.defaultMaxContentWidth,
  });

  final String title;
  final String subtitle;
  final List<Widget> slivers;
  final Widget? action;
  final String? errorMessage;
  final String? retryLabel;
  final VoidCallback? onRetry;
  final RefreshCallback? onRefresh;
  final ScrollController? scrollController;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final scrollView = CustomScrollView(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(
          child: _AdminHeader(title: title, subtitle: subtitle, action: action),
        ),
        if (errorMessage != null && retryLabel != null && onRetry != null) ...[
          SliverToBoxAdapter(
            child: HoomiInlineErrorBanner(
              message: errorMessage!,
              retryLabel: retryLabel!,
              onRetry: onRetry!,
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: HoomiOneUi.sectionSpacing),
          ),
        ],
        ...slivers,
        const SliverToBoxAdapter(
          child: SizedBox(height: HoomiOneUi.largeSectionSpacing),
        ),
      ],
    );

    return SafeArea(
      top: false,
      child: HoomiOneUiResponsiveContent(
        maxWidth: maxWidth,
        child: onRefresh == null
            ? scrollView
            : RefreshIndicator(onRefresh: onRefresh!, child: scrollView),
      ),
    );
  }
}

/// Page title (`BigTitle`) with an optional action. At phone widths and large
/// text the action sits below the title: beside it the title would wrap a
/// letter per line.
class _AdminHeader extends StatelessWidget {
  const _AdminHeader({
    required this.title,
    required this.subtitle,
    required this.action,
  });

  final String title;
  final String subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final heading = BigTitle(title: title, subtitle: subtitle);
    final a = action;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: a == null
          ? heading
          : LayoutBuilder(
              builder: (context, c) {
                if (HoomiOneUi.isLargeText(context) || c.maxWidth < 480) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      heading,
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: 4,
                          bottom: 16,
                        ),
                        child: a,
                      ),
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: heading),
                    const SizedBox(width: 16),
                    Padding(padding: const EdgeInsets.only(top: 6), child: a),
                  ],
                );
              },
            ),
    );
  }
}

/// A lazy list of rows inside one glass card with hair dividers (the sliver
/// twin of `GlassList`), so long admin lists build only what is on screen.
class AdminCardSliver extends StatelessWidget {
  const AdminCardSliver({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return DecoratedSliver(
      decoration: g.card(radius: g.radius),
      sliver: SliverPadding(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 2, 14, 2),
        sliver: SliverList.separated(
          itemCount: itemCount,
          itemBuilder: itemBuilder,
          separatorBuilder: (_, _) =>
              Divider(height: 1, thickness: 1, color: g.hair),
        ),
      ),
    );
  }
}
