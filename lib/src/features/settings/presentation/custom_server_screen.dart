import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../data/settings_repository.dart';

class CustomServerScreen extends ConsumerStatefulWidget {
  const CustomServerScreen({super.key});

  @override
  ConsumerState<CustomServerScreen> createState() => _CustomServerScreenState();
}

class _CustomServerScreenState extends ConsumerState<CustomServerScreen> {
  final _urlController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _urlController.text = ref.read(settingsRepositoryProvider).backendUrl;
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Server URL')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _urlController,
              decoration: const InputDecoration(
                labelText: 'Backend URL',
                border: OutlineInputBorder(),
                hintText: 'https://api.yourdomain.com',
              ),
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                await ref.read(settingsRepositoryProvider).setCustomBackendUrl(_urlController.text);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Server URL updated')),
                  );
                  context.go('/login');
                }
              },
              child: const Text('Save and Return to Login'),
            )
          ],
        ),
      ),
    );
  }
}
