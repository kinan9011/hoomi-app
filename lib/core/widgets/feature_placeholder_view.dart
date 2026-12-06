import 'package:flutter/material.dart';

import '../theme/hoomi_spacing.dart';
import 'hoomi_card.dart';

class FeaturePlaceholderView extends StatelessWidget {
  const FeaturePlaceholderView({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.actionLabel,
  });

  final IconData icon;
  final String title;
  final String body;
  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: HoomiCard(
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 64),
                    const SizedBox(height: HoomiSpacing.lg),
                    Text(
                      title,
                      style: theme.textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Text(
                      body,
                      style: theme.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    if (actionLabel != null) ...[
                      const SizedBox(height: HoomiSpacing.lg),
                      FilledButton(onPressed: null, child: Text(actionLabel!)),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
