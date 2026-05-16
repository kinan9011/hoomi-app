import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/notifiers_controller.dart';
import '../models/settings_models.dart';
import 'widgets/notifier_list_tile.dart';

class NotifiersScreen extends ConsumerWidget {
  const NotifiersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(notifiersControllerProvider);
    final controller = ref.read(notifiersControllerProvider.notifier);

    return Scaffold(
      // TODO(l10n): replace with l10n.notifiersTitle
      appBar: AppBar(title: const Text('Notifiers')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNotifierDialog(context, ref),
        // TODO(l10n): replace with l10n.notifierCreate
        tooltip: 'Add Notifier',
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => controller.load(),
              child: state.notifiers.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) =>
                    Center(child: AuthErrorBanner(message: e.toString())),
                data: (notifiers) {
                  if (notifiers.isEmpty) {
                    return _buildEmpty(context, theme, colorScheme);
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: notifiers.length,
                    itemBuilder: (_, i) => NotifierListTile(
                      notifier: notifiers[i],
                      onEdit: () =>
                          _showNotifierDialog(context, ref, existing: notifiers[i]),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.webhook_outlined,
            size: 48,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            // TODO(l10n): replace with l10n.notifiersEmpty
            'No notifiers configured',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            // TODO(l10n): replace with l10n.notifiersEmptyHint
            'Tap + to add a webhook notifier.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  void _showNotifierDialog(
    BuildContext context,
    WidgetRef ref, {
    GroupNotifier? existing,
  }) {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final urlCtrl = TextEditingController(text: existing?.url ?? '');
    bool isActive = existing?.isActive ?? true;

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setStateLocal) {
          // Listen for text changes to rebuild Consumer for submit-disabled state.
          // We attach listeners once and use setStateLocal to trigger rebuild.
          nameCtrl.addListener(() => setStateLocal(() {}));
          urlCtrl.addListener(() => setStateLocal(() {}));

          return AlertDialog(
            // TODO(l10n): replace with l10n.notifierCreateTitle / l10n.notifierEditTitle
            title: Text(existing == null ? 'Add Notifier' : 'Edit Notifier'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    // TODO(l10n): replace with l10n.notifierName
                    labelText: 'Name',
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextField(
                  controller: urlCtrl,
                  decoration: const InputDecoration(
                    // TODO(l10n): replace with l10n.notifierUrl
                    labelText: 'URL',
                    helperText: 'Shoutrrr URL (e.g. ntfy://topic)',
                    helperMaxLines: 2,
                  ),
                  keyboardType: TextInputType.url,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // TODO(l10n): replace with l10n.notifierIsActive
                    const Text('Active'),
                    Switch(
                      value: isActive,
                      onChanged: (v) => setStateLocal(() => isActive = v),
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                // TODO(l10n): replace with l10n.cancel
                child: const Text('Cancel'),
              ),
              Consumer(
                builder: (context, ref, _) {
                  final isSubmitting =
                      ref.watch(notifiersControllerProvider).isSubmitting;
                  final isEmpty = nameCtrl.text.trim().isEmpty ||
                      urlCtrl.text.trim().isEmpty;
                  return FilledButton(
                    onPressed: isSubmitting || isEmpty
                        ? null
                        : () async {
                            if (existing == null) {
                              await ref
                                  .read(notifiersControllerProvider.notifier)
                                  .createNotifier(
                                    nameCtrl.text.trim(),
                                    urlCtrl.text.trim(),
                                    isActive,
                                  );
                            } else {
                              await ref
                                  .read(notifiersControllerProvider.notifier)
                                  .updateNotifier(
                                    existing.id,
                                    name: nameCtrl.text.trim(),
                                    url: urlCtrl.text.trim(),
                                    isActive: isActive,
                                  );
                            }
                            if (context.mounted) Navigator.pop(context);
                          },
                    child: isSubmitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            // TODO(l10n): replace with l10n.notifierCreate / l10n.notifierSave
                            existing == null ? 'Add Notifier' : 'Save',
                          ),
                  );
                },
              ),
            ],
          );
        },
      ),
    ).then((_) {
      nameCtrl.dispose();
      urlCtrl.dispose();
    });
  }
}
