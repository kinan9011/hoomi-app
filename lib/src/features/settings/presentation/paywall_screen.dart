import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../data/settings_repository.dart';

class PaywallScreen extends ConsumerWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unlock Self-Hosting')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.storage, size: 64, color: Colors.blue),
            const SizedBox(height: 24),
            Text(
              'Self-Hosting is a Premium Feature',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              'By default, Hoomi connects to our official cloud servers. '
              'If you want to use your own self-hosted backend URL, '
              'you need to unlock this feature with a one-time payment.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () async {
                // Mock payment process
                await ref.read(settingsRepositoryProvider).setSelfHostUnlocked(true);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Purchase Successful! Self-Hosting Unlocked.')),
                  );
                  context.go('/settings/server');
                }
              },
              child: const Text('Pay to Unlock (Mock)'),
            ),
            TextButton(
              onPressed: () => context.pop(),
              child: const Text('Go Back'),
            )
          ],
        ),
      ),
    );
  }
}
