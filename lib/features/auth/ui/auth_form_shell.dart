import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/hoomi_mark.dart';

/// Scaffold for every pre-auth screen: brand mark, heading, subtitle, form.
///
/// Phones get a full-width scrolling column; from 720dp the form sits in a
/// centered card. The content never exceeds [_maxContentWidth], and always
/// scrolls, so the keyboard or a large text scale cannot overflow it.
class AuthFormShell extends StatelessWidget {
  const AuthFormShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.onBack,
  });

  final String title;
  final String subtitle;
  final Widget child;

  /// When set, an app bar with a back button that calls this is shown.
  final VoidCallback? onBack;

  static const double _maxContentWidth = 420;
  static const double _cardBreakpoint = 720;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final content = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: HoomiMark(size: 48),
        ),
        const SizedBox(height: 28),
        Semantics(
          header: true,
          child: Text(
            title,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.8,
              height: 1.2,
              color: colors.ink,
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: colors.inkSoft,
            height: 1.5,
          ),
        ),
        const SizedBox(height: HoomiSpacing.xl),
        child,
      ],
    );

    // Tapping outside an input dismisses the keyboard.
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: onBack == null
            ? null
            : AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                scrolledUnderElevation: 0,
                leading: BackButton(onPressed: onBack),
              ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final useCard = constraints.maxWidth >= _cardBreakpoint;
              final body = useCard
                  ? ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: _maxContentWidth + 2 * 40,
                      ),
                      child: HoomiCard(
                        padding: const EdgeInsets.all(40),
                        child: content,
                      ),
                    )
                  : ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: _maxContentWidth,
                      ),
                      child: content,
                    );
              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.all(HoomiSpacing.lg),
                child: ConstrainedBox(
                  // Fill the viewport so short forms stay vertically centered.
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight - 2 * HoomiSpacing.lg)
                        .clamp(0, double.infinity),
                  ),
                  child: Center(child: body),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
