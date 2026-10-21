import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(authProvidersControllerProvider);
    final isDeleting = state.deletingSlug == provider.slug;
    final isToggling = state.togglingSlug == provider.slug;
    final busy = state.deletingSlug != null || state.togglingSlug != null;
    final name = provider.displayName.isEmpty
        ? provider.slug
        : provider.displayName;

    return HRow(
      leading: Opacity(
        opacity: provider.enabled ? 1 : 0.55,
        child: ModIcon(hue: g.hue, icon: _iconFor(provider), size: 40),
      ),
      title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        l10n.adminAuthProviderMetadata(
          authProviderTypeLabel(l10n, provider.preset, provider.type),
          provider.slug,
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: busy ? null : onEdit,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isToggling || isDeleting)
            const SizedBox.square(
              dimension: 44,
              child: Padding(
                padding: EdgeInsets.all(10),
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          else
            Opacity(
              opacity: busy ? 0.5 : 1,
              child: IgnorePointer(
                ignoring: busy,
                child: HToggle(
                  value: provider.enabled,
                  semanticLabel: l10n.adminAuthToggleSemantics(name),
                  onChanged: (value) => ref
                      .read(authProvidersControllerProvider.notifier)
                      .setEnabled(provider, value),
                ),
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
            itemBuilder: (_) => _buildItems(g, l10n),
          ),
        ],
      ),
    );
  }

  List<PopupMenuEntry<String>> _buildItems(
    HoomiGlass g,
    AppLocalizations l10n,
  ) {
    final danger = g.danger.fg;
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
