import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/data/settings_repository.dart';
import '../../settings/models/mcp_models.dart' as settings_mcp;
import '../controllers/ai_config_controller.dart';
import '../models/admin_models.dart' as admin_mcp;
import 'widgets/admin_section_body.dart';

class AdminAiScreen extends ConsumerStatefulWidget {
  const AdminAiScreen({
    super.key,
    this.initialTab = 0,
    // this.showAppBar = true,
  });

  final int initialTab;
  // final bool showAppBar;

  @override
  ConsumerState<AdminAiScreen> createState() => _AdminAiScreenState();
}

class _AdminAiScreenState extends ConsumerState<AdminAiScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Tab 1: AI Config Form State
  final _aiFormKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> _aiFieldControllers = {};

  // Tab 2: MCP Config State
  settings_mcp.McpConfig? _mcpConfig;
  bool _mcpLoading = true;
  bool _mcpSaving = false;
  bool _mcpLoadFailed = false;
  bool _mcpSaveFailed = false;

  @override
  void initState() {
    super.initState();
    _tabController =
        TabController(length: 2, vsync: this, initialIndex: widget.initialTab)
          ..addListener(() {
            if (mounted && !_tabController.indexIsChanging) {
              setState(() {});
            }
          });
    _loadMcpConfig();
  }

  @override
  void dispose() {
    _tabController.dispose();
    for (final controller in _aiFieldControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _loadMcpConfig() async {
    if (mounted) {
      setState(() {
        _mcpLoading = true;
        _mcpLoadFailed = false;
      });
    }
    try {
      final loaded = await ref.read(settingsRepositoryProvider).getMcpConfig();
      if (!mounted) return;
      setState(() {
        _mcpConfig = loaded;
        _mcpLoading = false;
        _mcpLoadFailed = false;
        _mcpSaveFailed = false;
      });
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[AdminAiScreen] mcp load failed');
      if (!mounted) return;
      setState(() {
        _mcpLoading = false;
        _mcpLoadFailed = true;
      });
    }
  }

  Future<void> _saveMcpConfig() async {
    final config = _mcpConfig;
    if (config == null || _mcpSaving) return;
    setState(() {
      _mcpSaving = true;
      _mcpSaveFailed = false;
    });
    try {
      final updated = await ref
          .read(settingsRepositoryProvider)
          .updateMcpConfig(config);
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      setState(() {
        _mcpConfig = updated;
        _mcpSaving = false;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.mcpConfigSaved)));
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[AdminAiScreen] mcp save failed');
      if (!mounted) return;
      setState(() {
        _mcpSaving = false;
        _mcpSaveFailed = true;
      });
    }
  }

  void _syncAiControllers(admin_mcp.McpConfig config) {
    for (final entry in config.settings.entries) {
      _aiFieldControllers.putIfAbsent(
        entry.key,
        () => TextEditingController(text: entry.value?.toString() ?? ''),
      );
    }
    final removedKeys = _aiFieldControllers.keys
        .where((key) => !config.settings.containsKey(key))
        .toList();
    for (final key in removedKeys) {
      _aiFieldControllers.remove(key)?.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final aiState = ref.watch(aiConfigControllerProvider);
    final aiNotifier = ref.read(aiConfigControllerProvider.notifier);

    ref.listen(aiConfigControllerProvider.select((value) => value.config), (
      previous,
      next,
    ) {
      next.whenData(_syncAiControllers);
    });
    aiState.config.whenData(_syncAiControllers);

    final isAiTab = _tabController.index == 0;

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      bottomNavigationBar: isAiTab
          ? (aiState.config.hasValue
                ? HoomiOneUiBottomActionBar(
                    child: FilledButton(
                      onPressed: aiState.isSubmitting ? null : _saveAiConfig,
                      child: aiState.isSubmitting
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(l10n.adminSaveChanges),
                    ),
                  )
                : null)
          : (_mcpConfig != null && !_mcpLoading
                ? HoomiOneUiBottomActionBar(
                    child: FilledButton(
                      onPressed: _mcpSaving ? null : _saveMcpConfig,
                      child: _mcpSaving
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(l10n.save),
                    ),
                  )
                : null),
      body: AdminSectionBody(
        title: l10n.adminAiTitle,
        subtitle: l10n.adminAiSubtitle,
        maxWidth: HoomiOneUi.formMaxContentWidth,
        errorMessage: isAiTab
            ? (aiState.sectionError == null ? null : l10n.adminAiSaveError)
            : (_mcpSaveFailed ? l10n.mcpConfigSaveError : null),
        retryLabel: l10n.retry,
        onRetry: isAiTab ? aiNotifier.load : _loadMcpConfig,
        onRefresh: isAiTab ? aiNotifier.load : _loadMcpConfig,
        slivers: [
          SliverToBoxAdapter(
            child: TabBar(
              controller: _tabController,
              tabs: [
                Tab(text: l10n.adminAiTitle),
                Tab(text: l10n.adminMcpConfigurationTitle),
              ],
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: HoomiOneUi.sectionSpacing),
          ),
          if (isAiTab)
            ...aiState.config.when(
              loading: () => const [
                SliverFillRemaining(hasScrollBody: false, child: LoadingView()),
              ],
              error: (_, __) => [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: ErrorView(
                    message: l10n.adminAiLoadError,
                    retryLabel: l10n.retry,
                    onRetry: aiNotifier.load,
                  ),
                ),
              ],
              data: (config) => [
                SliverToBoxAdapter(
                  child: _buildAiForm(context, config, aiState),
                ),
              ],
            )
          else
            ..._mcpLoading
                ? const [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: LoadingView(),
                    ),
                  ]
                : _mcpLoadFailed || _mcpConfig == null
                ? [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: ErrorView(
                        message: l10n.mcpConfigLoadError,
                        retryLabel: l10n.retry,
                        onRetry: _loadMcpConfig,
                      ),
                    ),
                  ]
                : [
                    SliverToBoxAdapter(
                      child: _buildMcpForm(context, _mcpConfig!),
                    ),
                  ],
        ],
      ),
    );
  }

  // --- Tab 1: AI Config Form ---
  Widget _buildAiForm(
    BuildContext context,
    admin_mcp.McpConfig config,
    AiConfigState state,
  ) {
    final l10n = AppLocalizations.of(context)!;

    return Form(
      key: _aiFormKey,
      child: HoomiOneUiFormSection(
        title: l10n.adminMcpAccessSettings,
        description: l10n.adminMcpAccessSettingsDescription,
        focus: true,
        child: config.settings.isEmpty
            ? Text(l10n.adminNoConfigurableSettings)
            : Column(
                children: [
                  for (final key in config.settings.keys) ...[
                    TextFormField(
                      controller: _aiFieldControllers[key],
                      enabled: !state.isSubmitting,
                      decoration: InputDecoration(labelText: key),
                      textInputAction: TextInputAction.next,
                    ),
                    if (key != config.settings.keys.last)
                      const SizedBox(height: HoomiOneUi.internalPadding),
                  ],
                ],
              ),
      ),
    );
  }

  Future<void> _saveAiConfig() async {
    final formState = _aiFormKey.currentState;
    if (formState == null || !formState.validate()) return;
    final settings = {
      for (final entry in _aiFieldControllers.entries)
        entry.key: entry.value.text.trim(),
    };
    await ref
        .read(aiConfigControllerProvider.notifier)
        .save(admin_mcp.McpConfig(settings: settings));
  }

  // --- Tab 2: MCP Config Form ---
  Widget _buildMcpForm(BuildContext context, settings_mcp.McpConfig config) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        HoomiOneUiFormSection(
          title: l10n.adminMcpRuntimeSection,
          description: l10n.adminMcpRuntimeDescription,
          focus: true,
          child: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.mcpConfigEnabled),
            value: config.enabled,
            onChanged: _mcpSaving
                ? null
                : (value) => setState(
                    () => _mcpConfig = config.copyWith(enabled: value),
                  ),
          ),
        ),
        const SizedBox(height: HoomiOneUi.sectionSpacing),
        HoomiOneUiFormSection(
          title: l10n.mcpConfigAccessLevel,
          description: l10n.adminMcpAccessLevelDescription,
          child: DropdownButtonFormField<String>(
            initialValue: config.accessLevel,
            decoration: InputDecoration(labelText: l10n.mcpConfigAccessLevel),
            items: [
              DropdownMenuItem(
                value: 'read',
                child: Text(l10n.mcpConfigAccessRead),
              ),
              DropdownMenuItem(
                value: 'write',
                child: Text(l10n.mcpConfigAccessWrite),
              ),
              DropdownMenuItem(
                value: 'admin',
                child: Text(l10n.mcpConfigAccessAdmin),
              ),
            ],
            onChanged: _mcpSaving
                ? null
                : (value) {
                    if (value != null) {
                      setState(
                        () => _mcpConfig = config.copyWith(accessLevel: value),
                      );
                    }
                  },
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
            onChanged: _mcpSaving
                ? null
                : (value) => setState(
                    () => _mcpConfig = config.copyWith(adminOperations: value),
                  ),
          ),
        ),
      ],
    );
  }
}
