import 'package:flutter/material.dart';

import '../theme/hoomi_spacing.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key, this.message, this.semanticsLabel});

  final String? message;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Semantics(
        label: semanticsLabel ?? message,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(),
            ),
            if (message != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              Text(
                message!,
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
