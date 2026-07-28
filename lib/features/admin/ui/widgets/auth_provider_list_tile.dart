import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/auth_providers_controller.dart';
import '../../models/admin_models.dart';

class AuthProviderListTile extends ConsumerWidget {
  const AuthProviderListTile({
    super.key,
    required this.provider,
    required this.onEdit,
  });

  final AuthProvider provider;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();
    final l10n = AppLocalizations.of(context)!;
    final isDeleting = ref.watch(
      authProvidersControllerProvider.select(
        (state) => state.deletingId == provider.id,
      ),
    );

    return ListTile(
      leading: Icon(Icons.security_outlined, color: colorScheme.primary),
      title: Text(provider.name, style: theme.textTheme.bodyLarge),
      subtitle: Text(
        l10n.adminAuthProviderMetadata(
          provider.clientId,
          provider.enabled ? l10n.adminAuthEnabled : l10n.disabled,
        ),
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: isDeleting
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : PopupMenuButton<String>(
              tooltip: l10n.moreOptions,
              icon: const Icon(Icons.more_vert),
              onSelected: (value) => _onAction(
                context,
                ref,
                l10n,
                hoomiColors,
                colorScheme,
                value,
              ),
              itemBuilder: (_) => _buildItems(l10n, hoomiColors, colorScheme),
            ),
    );
  }

  List<PopupMenuEntry<String>> _buildItems(
    AppLocalizations l10n,
    HoomiColors? hoomiColors,
    ColorScheme colorScheme,
  ) {
    final dangerColor = hoomiColors?.danger ?? colorScheme.error;
    return [
      PopupMenuItem<String>(
        value: 'edit',
        child: Row(
          children: [
            Icon(Icons.edit_outlined, color: colorScheme.onSurface),
            const SizedBox(width: 8),
            Text(l10n.adminAuthEditProvider),
          ],
        ),
      ),
      PopupMenuItem<String>(
        value: 'delete',
        child: Row(
          children: [
            Icon(Icons.delete_outline, color: dangerColor),
            const SizedBox(width: 8),
            Text(
              l10n.adminAuthDeleteTitle,
              style: TextStyle(color: dangerColor),
            ),
          ],
        ),
      ),
    ];
  }

  Future<void> _onAction(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    HoomiColors? hoomiColors,
    ColorScheme colorScheme,
    String value,
  ) async {
    switch (value) {
      case 'edit':
        onEdit();
      case 'delete':
        final confirmed = await _showDeleteConfirm(
          context,
          l10n,
          hoomiColors,
          colorScheme,
        );
        if (confirmed == true && context.mounted) {
          await ref
              .read(authProvidersControllerProvider.notifier)
              .deleteProvider(provider.id);
        }
    }
  }

  Future<bool?> _showDeleteConfirm(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors? hoomiColors,
    ColorScheme colorScheme,
  ) {
    final dangerColor = hoomiColors?.danger ?? colorScheme.error;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminAuthDeleteTitle),
        content: Text(l10n.adminAuthDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: dangerColor),
            child: Text(l10n.adminDelete),
          ),
        ],
      ),
    );
  }
}
