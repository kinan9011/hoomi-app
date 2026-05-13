import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/hoomi_card.dart';

class AuthFormShell extends StatelessWidget {
  const AuthFormShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final useCard = constraints.maxWidth >= 720;
            final content = SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: useCard ? HoomiSpacing.xl : HoomiSpacing.lg,
                vertical: HoomiSpacing.xl,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(
                              HoomiSpacing.radiusMd,
                            ),
                          ),
                          child: Icon(
                            Icons.home_rounded,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.xl),
                      Text(
                        title,
                        style: theme.textTheme.displaySmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: HoomiSpacing.xl),
                      child,
                    ],
                  ),
                ),
              ),
            );

            if (!useCard) {
              return content;
            }

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: HoomiCard(child: content),
              ),
            );
          },
        ),
      ),
    );
  }
}
