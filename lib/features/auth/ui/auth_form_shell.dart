import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/hoomi_mark.dart';

class AuthFormShell extends StatelessWidget {
  const AuthFormShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.showBackButton = false, // Added: Non-breaking optional feature
  });

  final String title;
  final String subtitle;
  final Widget child;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    // UX Improvement: Dismiss keyboard when tapping outside of inputs
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: showBackButton
            ? AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: const BackButton(),
              )
            : null,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth >= 720;

              // Extracted core content to prevent duplication and ensure
              // identical typography/spacing across breakpoints.
              final coreContent = ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  // Centers vertically on tall screens
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HoomiMark(size: 48),
                    const SizedBox(height: 28),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.8,
                        color: colors.ink,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: colors.inkSoft,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Slightly increased to separate header from inputs
                    child,
                  ],
                ),
              );

              if (isDesktop) {
                // UI Fix: ScrollView wraps the card so the entire card scrolls
                // if the browser window/tablet screen is extremely short.
                return Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: HoomiCard(
                        child: Padding(
                          padding: const EdgeInsets.all(40),
                          // Uniform padding for desktop
                          child: coreContent,
                        ),
                      ),
                    ),
                  ),
                );
              }

              // Mobile Fix: SliverFillRemaining natively handles keyboard pop-ups
              // while allowing the content to vertically center.
              return CustomScrollView(
                slivers: [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                      child: coreContent,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
