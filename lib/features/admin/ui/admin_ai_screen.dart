import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/ai_config_controller.dart';
import '../models/admin_models.dart';
import 'widgets/admin_form_helpers.dart';
import 'widgets/admin_section_body.dart';

/// AI / MCP access for the active collection (GET/PUT /api/v1/mcp/config).
/// API keys themselves are personal and live on the API keys screen.
class AdminAiScreen extends ConsumerWidget {
  const AdminAiScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(aiConfigControllerProvider);
    final notifier = ref.read(aiConfigControllerProvider.notifier);

    Future<void> save() async {
      final ok = await notifier.save();
      if (ok && context.mounted) showAdminSnack(context, l10n.mcpConfigSaved);
    }

    Future<void> refresh() async {
      if (state.isDirty && !await confirmAdminDiscard(context)) return;
      await notifier.load();
    }

    return AdminUnsavedGuard(
      dirty: state.isDirty,
      child: Scaffold(
        // appBar: showAppBar ? _buildAppBar(context) : null,
        bottomNavigationBar: state.config.hasValue
            ? AdminSaveBar(
                dirty: state.isDirty,
                saving: state.isSubmitting,
                onSave: save,
                onDiscard: notifier.discard,
              )
            : null,
        body: AdminSectionBody(
          title: l10n.adminAiTitle,
          subtitle: l10n.adminAiSubtitle,
          maxWidth: 720,
          errorMessage: state.sectionError == null
              ? null
              : adminErrorText(
                  l10n,
                  state.sectionError,
                  l10n.mcpConfigSaveError,
                ),
          retryLabel: l10n.retry,
          onRetry: state.isDirty ? save : notifier.load,
          onRefresh: refresh,
          slivers: state.config.when(
            skipLoadingOnRefresh: true,
            loading: () => const [
              SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
            ],
            error: (_, _) => [
              SliverFillRemaining(
                hasScrollBody: false,
                child: ErrorView(
                  message: l10n.mcpConfigLoadError,
                  retryLabel: l10n.retry,
                  onRetry: notifier.load,
                ),
              ),
            ],
            data: (_) => [
              SliverToBoxAdapter(
                child: _McpForm(
                  config: state.effective!,
                  enabled: !state.isSubmitting,
                  onChanged: notifier.update,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _McpForm extends StatelessWidget {
  const _McpForm({
    required this.config,
    required this.enabled,
    required this.onChanged,
  });

  final McpConfig config;
  final bool enabled;
  final void Function(McpConfig Function(McpConfig)) onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final level = mcpAccessLevels.contains(config.accessLevel)
        ? config.accessLevel
        : mcpAccessLevels.first;
    final active = enabled && config.enabled;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HoomiOneUiFormSection(
          title: l10n.adminMcpRuntimeSection,
          description: l10n.adminMcpScopeNote,
          focus: true,
          child: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.mcpConfigEnabled),
            subtitle: Text(l10n.adminMcpRuntimeDescription),
            value: config.enabled,
            onChanged: enabled
                ? (value) => onChanged((c) => c.copyWith(enabled: value))
                : null,
          ),
        ),
        const SizedBox(height: HoomiOneUi.sectionSpacing),
        HoomiOneUiFormSection(
          title: l10n.mcpConfigAccessLevel,
          description: l10n.adminMcpAccessLevelDescription,
          child: RadioGroup<String>(
            groupValue: level,
            onChanged: (value) {
              if (value == null || !active) return;
              onChanged((c) => c.copyWith(accessLevel: value));
            },
            child: Column(
              children: [
                for (final option in mcpAccessLevels)
                  RadioListTile<String>(
                    value: option,
                    enabled: active,
                    contentPadding: EdgeInsets.zero,
                    title: Text(_levelTitle(l10n, option)),
                    subtitle: Text(_levelHelp(l10n, option)),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: HoomiOneUi.sectionSpacing),
        HoomiOneUiFormSection(
          title: l10n.mcpConfigAdminOperations,
          description: l10n.adminMcpAdminOperationsDescription,
          child: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.mcpConfigAdminOperations),
            value: config.adminOperations,
            onChanged: active
                ? (value) =>
                      onChanged((c) => c.copyWith(adminOperations: value))
                : null,
          ),
        ),
        const SizedBox(height: HoomiOneUi.sectionSpacing),
        HoomiOneUiInteractionBlock(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.vpn_key_outlined, color: colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.adminMcpApiKeysTitle,
                      style: HoomiOneUi.mainList(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                l10n.adminMcpApiKeysBody,
                style: HoomiOneUi.subList(
                  context,
                )?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                icon: const Icon(Icons.open_in_new),
                label: Text(l10n.adminMcpManageApiKeys),
                onPressed: () => context.push(Routes.apiKeys_),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static String _levelTitle(AppLocalizations l10n, String level) =>
      switch (level) {
        'read_write' => l10n.adminMcpAccessReadWrite,
        'full' => l10n.adminMcpAccessFull,
        _ => l10n.adminMcpAccessReadOnly,
      };

  static String _levelHelp(AppLocalizations l10n, String level) =>
      switch (level) {
        'read_write' => l10n.adminMcpAccessReadWriteHelp,
        'full' => l10n.adminMcpAccessFullHelp,
        _ => l10n.adminMcpAccessReadOnlyHelp,
      };
}
