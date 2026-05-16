import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/roles_controller.dart';
import '../models/settings_models.dart';
import 'widgets/role_list_tile.dart';

class RolesScreen extends ConsumerWidget {
  const RolesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(rolesControllerProvider);
    final notifier = ref.read(rolesControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        // TODO(l10n): replace with l10n.rolesTitle when Plan 08 adds the key
        title: const Text('Roles'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showRoleDialog(context, ref),
        // TODO(l10n): replace with l10n.roleCreate when Plan 08 adds the key
        tooltip: 'Create Role',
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
              onRefresh: () async => notifier.load(),
              child: state.roles.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) =>
                    Center(child: AuthErrorBanner(message: e.toString())),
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
                      onEdit: () =>
                          _showRoleDialog(context, ref, existing: roles[i]),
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
            Icons.shield_outlined,
            size: 48,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            // TODO(l10n): replace with l10n.rolesEmpty when Plan 08 adds the key
            'No custom roles yet',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            // TODO(l10n): replace with l10n.rolesEmptyHint when Plan 08 adds the key
            'Tap + to create a custom role.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  void _showRoleDialog(
    BuildContext context,
    WidgetRef ref, {
    GroupRole? existing,
  }) {
    final categories = ref.read(rolesControllerProvider).permissions;
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final selected = <String>{...?existing?.permissions};

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        // TODO(l10n): replace with l10n.roleCreateTitle / l10n.roleEditTitle when Plan 08 adds keys
        title: Text(existing == null ? 'Create Role' : 'Edit Role'),
        content: StatefulBuilder(
          builder: (context, setStateLocal) => SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    // TODO(l10n): replace with l10n.roleName when Plan 08 adds the key
                    labelText: 'Name',
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextField(
                  controller: descCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    // TODO(l10n): replace with l10n.roleDescription when Plan 08 adds the key
                    labelText: 'Description',
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  // TODO(l10n): replace with l10n.rolePermissions when Plan 08 adds the key
                  'Permissions',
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
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall,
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
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            // TODO(l10n): replace with l10n.cancel when confirmed key exists
            child: const Text('Cancel'),
          ),
          Consumer(
            builder: (context, ref, _) {
              final isSubmitting =
                  ref.watch(rolesControllerProvider).isSubmitting;
              return FilledButton(
                onPressed: isSubmitting
                    ? null
                    : () async {
                        if (existing == null) {
                          await ref
                              .read(rolesControllerProvider.notifier)
                              .createRole(
                                nameCtrl.text,
                                descCtrl.text,
                                selected.toList(),
                              );
                        } else {
                          await ref
                              .read(rolesControllerProvider.notifier)
                              .updateRole(
                                existing.id,
                                nameCtrl.text,
                                descCtrl.text,
                                selected.toList(),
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
                        // TODO(l10n): replace with l10n.roleCreate / l10n.roleSave when Plan 08 adds keys
                        existing == null ? 'Create Role' : 'Save',
                      ),
              );
            },
          ),
        ],
      ),
    );
  }
}
