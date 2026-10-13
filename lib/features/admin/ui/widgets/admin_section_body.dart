import 'package:flutter/material.dart';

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
          child: HoomiOneUiViewingHeader(
            title: title,
            subtitle: subtitle,
            action: action,
          ),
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
