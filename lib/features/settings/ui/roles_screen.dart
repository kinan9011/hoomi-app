import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/roles_controller.dart';
import '../models/settings_models.dart';
import 'widgets/role_list_tile.dart';
import '../../../core/widgets/responsive_scaffold.dart';

class RolesScreen extends ConsumerWidget {
  const RolesScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(rolesControllerProvider);
    final notifier = ref.read(rolesControllerProvider.notifier);
    final user = ref.watch(authControllerProvider).user;
    final canManageRoles = user?.can('roles:manage') ?? false;

    return ResponsiveScaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      appBar: AppBar(title: Text(l10n.rolesTitle)),
      floatingActionButton: canManageRoles
          ? FloatingActionButton(
              onPressed: () => _showRoleDialog(context, ref),
              tooltip: l10n.roleCreate,
              backgroundColor: colorScheme.primary,
              foregroundColor: colorScheme.onPrimary,
              child: const Icon(Icons.add),
            )
          : null,
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: l10n.settingsActionError),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              HoomiSpacing.md,
              HoomiSpacing.sm,
              HoomiSpacing.md,
              0,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 14,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    canManageRoles
                        ? l10n.rolesReadOnlyHint
                        : l10n.rolesManagePermissionHint,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => notifier.load(),
              child: state.roles.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) => Center(
                  child: AuthErrorBanner(message: l10n.rolesLoadError),
                ),
                data: (roles) {
                  if (roles.isEmpty) {
                    return _buildEmpty(context, theme, colorScheme);
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 80),
                    itemCount: roles.length,
                    itemBuilder: (_, i) => RoleListTile(
                      role: roles[i],
                      onEdit: canManageRoles
                          ? () => _showRoleDialog(
                              context,
                              ref,
                              existing: roles[i],
                            )
                          : null,
                      canManage: canManageRoles,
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
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shield_outlined,
            size: 48,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.rolesEmpty,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            l10n.rolesEmptyHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showRoleDialog(
    BuildContext context,
    WidgetRef ref, {
    GroupRole? existing,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final categories = ref.read(rolesControllerProvider).permissions;
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final selected = <String>{...?existing?.permissions};

    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(
            existing == null ? l10n.roleCreateTitle : l10n.roleEditTitle,
          ),
          content: StatefulBuilder(
            builder: (context, setStateLocal) => SizedBox(
              width: double.maxFinite,
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextFormField(
                      controller: nameCtrl,
                      decoration: InputDecoration(labelText: l10n.roleName),
                      textInputAction: TextInputAction.next,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? l10n.roleNameRequired
                          : null,
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextField(
                      controller: descCtrl,
                      maxLines: 2,
                      decoration: InputDecoration(
                        labelText: l10n.roleDescription,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Text(
                      l10n.rolePermissions,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Flexible(
                      child: ListView(
                        shrinkWrap: true,
                        children: categories
                            .map(
                              (cat) => ExpansionTile(
                                title: Text(
                                  cat.name,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                initiallyExpanded: false,
                                children: cat.permissions
                                    .map(
                                      (perm) => CheckboxListTile(
                                        title: Text(
                                          perm,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodySmall,
                                        ),
                                        value: selected.contains(perm),
                                        onChanged: (v) => setStateLocal(() {
                                          if (v!) {
                                            selected.add(perm);
                                          } else {
                                            selected.remove(perm);
                                          }
                                        }),
                                        dense: true,
                                        controlAffinity:
                                            ListTileControlAffinity.leading,
                                      ),
                                    )
                                    .toList(),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.cancel),
            ),
            Consumer(
              builder: (context, ref, _) {
                final isSubmitting = ref
                    .watch(rolesControllerProvider)
                    .isSubmitting;
                return FilledButton(
                  onPressed: isSubmitting
                      ? null
                      : () async {
                          if (!(formKey.currentState?.validate() ?? false)) {
                            return;
                          }
                          if (existing == null) {
                            await ref
                                .read(rolesControllerProvider.notifier)
                                .createRole(
                                  nameCtrl.text.trim(),
                                  descCtrl.text.trim(),
                                  selected.toList(),
                                );
                          } else {
                            await ref
                                .read(rolesControllerProvider.notifier)
                                .updateRole(
                                  existing.id,
                                  nameCtrl.text.trim(),
                                  descCtrl.text.trim(),
                                  selected.toList(),
                                );
                          }
                          if (!context.mounted) return;
                          final succeeded =
                              ref.read(rolesControllerProvider).sectionError ==
                              null;
                          if (succeeded) {
                            Navigator.pop(context);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(l10n.settingsActionError)),
                            );
                          }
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
                          existing == null ? l10n.roleCreate : l10n.roleSave,
                        ),
                );
              },
            ),
          ],
        ),
      );
    } finally {
      nameCtrl.dispose();
      descCtrl.dispose();
    }
  }
}
