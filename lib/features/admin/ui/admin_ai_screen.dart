import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/ai_config_controller.dart';
import '../models/admin_models.dart';

class AdminAiScreen extends ConsumerStatefulWidget {
  const AdminAiScreen({super.key});

  @override
  ConsumerState<AdminAiScreen> createState() => _AdminAiScreenState();
}

class _AdminAiScreenState extends ConsumerState<AdminAiScreen> {
  final _formKey = GlobalKey<FormState>();
  Map<String, TextEditingController> _fieldControllers = {};

  @override
  void initState() {
    super.initState();
    _fieldControllers = {};
  }

  @override
  void dispose() {
    for (final ctrl in _fieldControllers.values) {
      ctrl.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(aiConfigControllerProvider);

    ref.listen(aiConfigControllerProvider, (prev, next) {
      next.config.whenData((config) {
        if (_fieldControllers.isEmpty) {
          for (final entry in config.settings.entries) {
            _fieldControllers[entry.key] = TextEditingController(
              text: entry.value?.toString() ?? '',
            );
          }
        }
      });
    });

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: state.config.when(
                loading: () => const LoadingView(),
                error: (e, _) => ErrorView(message: l10n.adminAiLoadError),
                data: (config) => _buildForm(context, state, config),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm(
    BuildContext context,
    AiConfigState state,
    McpConfig config,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.lg,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 1,
                color: colorScheme.surfaceContainerHighest,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(HoomiSpacing.radiusLg),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MCP Access Settings',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      if (config.settings.isEmpty)
                        const Text('No configurable settings available.')
                      else
                        ...config.settings.keys.map((key) {
                          final ctrl =
                              _fieldControllers[key] ??
                              TextEditingController(
                                text: config.settings[key]?.toString() ?? '',
                              );
                          return Padding(
                            padding: const EdgeInsets.only(
                              bottom: HoomiSpacing.md,
                            ),
                            child: TextFormField(
                              controller: ctrl,
                              decoration: InputDecoration(
                                labelText: key,
                                border: const OutlineInputBorder(),
                              ),
                            ),
                          );
                        }),
                      const SizedBox(height: HoomiSpacing.lg),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: state.isSubmitting ? null : _save,
                          child: state.isSubmitting
                              ? SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: colorScheme.onPrimary,
                                  ),
                                )
                              : Text(l10n.adminSaveChanges),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final settings = {
      for (final e in _fieldControllers.entries) e.key: e.value.text,
    };
    await ref
        .read(aiConfigControllerProvider.notifier)
        .save(McpConfig(settings: settings));
  }
}
