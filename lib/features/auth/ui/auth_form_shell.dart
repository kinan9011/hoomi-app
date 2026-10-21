import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/hoomi_mark.dart';

/// Scaffold for every pre-auth screen: brand mark, heading, subtitle, form,
/// over the app's glass background (the scaffold is transparent).
///
/// Phones get a full-width scrolling column; from 720dp the form sits in a
/// centered [GlassCard]. The content never exceeds [_maxContentWidth], and always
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
    final g = context.glass;

    final content = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: HoomiMark(size: 48),
        ),
        const SizedBox(height: 24),
        Semantics(
          header: true,
          child: Text(
            title,
            style: hText(
              context,
              30,
              weight: FontWeight.w800,
              letterSpacing: -0.6,
              height: 1.15,
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Text(
          subtitle,
          style: hText(context, 15.5, color: g.inkSoft, height: 1.4),
        ),
        const SizedBox(height: 28),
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
                      child: GlassCard(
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
              return BackdropGroup(
                child: SingleChildScrollView(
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
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
