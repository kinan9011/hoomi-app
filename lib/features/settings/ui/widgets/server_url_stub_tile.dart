import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/api/server_url.dart';
import '../../../../core/env.dart';
import '../../../payments/models/subscription_models.dart';
import '../../../payments/ui/widgets/subscription_guard.dart';
import '../../../../l10n/app_localizations.dart';

/// A read-only settings tile that displays the current server URL.
/// Always disabled in Phase 8 — no write path exists (D-10 / T-08-03-03).
/// Phase 9 will enable editing.
class ServerUrlStubTile extends ConsumerStatefulWidget {
  const ServerUrlStubTile({super.key});

  @override
  ConsumerState<ServerUrlStubTile> createState() => _ServerUrlStubTileState();
}

class _ServerUrlStubTileState extends ConsumerState<ServerUrlStubTile> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadServerUrl();
  }

  void _loadServerUrl() {
    final config = ref.read(serverConfigControllerProvider);
    final url = config.maybeWhen(
      data: (s) => s.currentBaseUrl,
      orElse: () => Env.defaultBaseUrl,
    );
    _controller.text = url;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _saveServerUrl(String value) async {
    final l10n = AppLocalizations.of(context)!;
    final result = validateServerUrl(value);
    if (!result.isValid) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.serverUrlInvalidFormat)));
      }
      return;
    }

    await ref
        .read(serverConfigControllerProvider.notifier)
        .saveServerUrl(value);
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.serverUrlSaved)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SubscriptionGuard(
      requiredTier: SubscriptionTier.selfHost,
      featureName: l10n.payFeatureServerUrl,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
        child: TextFormField(
          controller: _controller,
          enabled: true,
          keyboardType: TextInputType.url,
          onFieldSubmitted: _saveServerUrl,
          decoration: InputDecoration(
            labelText: l10n.serverUrl,
            helperText: l10n.serverUrlStubCaption,
            prefixIcon: const Icon(Icons.link),
          ),
        ),
      ),
    );
  }
}
