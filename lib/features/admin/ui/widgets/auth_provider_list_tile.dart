import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/auth_providers_controller.dart';
import '../../models/admin_models.dart';
import 'admin_form_helpers.dart';
import 'auth_provider_dialog.dart';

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
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(authProvidersControllerProvider);
    final isDeleting = state.deletingSlug == provider.slug;
    final isToggling = state.togglingSlug == provider.slug;
    final busy = state.deletingSlug != null || state.togglingSlug != null;
    final name = provider.displayName.isEmpty
        ? provider.slug
        : provider.displayName;

    return ListTile(
      minVerticalPadding: 12,
      leading: Icon(
        _iconFor(provider),
        color: provider.enabled
            ? colorScheme.primary
            : colorScheme.onSurfaceVariant,
      ),
      title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        l10n.adminAuthProviderMetadata(
          authProviderTypeLabel(l10n, provider.preset, provider.type),
          provider.slug,
        ),
        style: theme.textTheme.bodySmall?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: busy ? null : onEdit,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isToggling || isDeleting)
            const Padding(
              padding: EdgeInsets.all(12),
              child: SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          else
            Semantics(
              label: l10n.adminAuthToggleSemantics(name),
              child: Switch(
                value: provider.enabled,
                onChanged: busy
                    ? null
                    : (value) => ref
                          .read(authProvidersControllerProvider.notifier)
                          .setEnabled(provider, value),
              ),
            ),
          PopupMenuButton<String>(
            tooltip: l10n.moreOptions,
            enabled: !busy,
            icon: const Icon(Icons.more_vert),
            onSelected: (value) => switch (value) {
              'edit' => onEdit(),
              _ => _delete(context, ref, l10n, name),
            },
            itemBuilder: (_) => _buildItems(theme, l10n),
          ),
        ],
      ),
    );
  }

  List<PopupMenuEntry<String>> _buildItems(
    ThemeData theme,
    AppLocalizations l10n,
  ) {
    final danger =
        theme.extension<HoomiColors>()?.danger ?? theme.colorScheme.error;
    return [
      PopupMenuItem<String>(
        value: 'edit',
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.edit_outlined),
          title: Text(l10n.adminAuthEditProvider),
        ),
      ),
      PopupMenuItem<String>(
        value: 'delete',
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.delete_outline, color: danger),
          title: Text(l10n.adminDelete, style: TextStyle(color: danger)),
        ),
      ),
    ];
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String name,
  ) async {
    final confirmed = await confirmAdminDanger(
      context,
      title: l10n.adminAuthDeleteNamedTitle(name),
      body: l10n.adminAuthDeleteBody,
      action: l10n.adminDelete,
      icon: Icons.delete_outline,
    );
    if (!confirmed || !context.mounted) return;
    final notifier = ref.read(authProvidersControllerProvider.notifier);
    var result = await notifier.deleteProvider(provider.slug);
    if (!context.mounted) return;
    if (result == AuthProviderDeleteResult.hasLinkedUsers) {
      final disable = await confirmAdminDanger(
        context,
        title: l10n.adminAuthLinkedUsersTitle,
        body: l10n.adminAuthLinkedUsersBody,
        action: l10n.adminAuthDisableInstead,
        icon: Icons.group_outlined,
      );
      if (!disable || !context.mounted) return;
      result = await notifier.deleteProvider(provider.slug, force: true);
      if (result == AuthProviderDeleteResult.deleted && context.mounted) {
        showAdminSnack(context, l10n.adminAuthDisabledInstead);
      }
      return;
    }
    if (result == AuthProviderDeleteResult.deleted) {
      showAdminSnack(context, l10n.adminAuthDeleted);
    }
  }

  static IconData _iconFor(AuthProvider p) => switch (p.preset) {
    'google' => Icons.g_mobiledata,
    'github' => Icons.code,
    _ => p.type == 'oidc' ? Icons.verified_user_outlined : Icons.key_outlined,
  };
}
