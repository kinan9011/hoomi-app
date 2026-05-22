import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/env.dart';
import '../../../../core/logging/logs.dart';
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

  Future<void> _loadServerUrl() async {
    try {
      final store = ref.read(serverPreferencesStoreProvider);
      final url = await store.getString(environment['KEY_CUSTOM_SERVER_URL'] as String);
      if (mounted) {
        final resolved = url ?? environment['DEFAULT_BASE_URL'] as String;
        setState(() {
          _controller.text = resolved;
        });
      }
    } catch (e) {
      printLog('[ServerUrlStubTile] _loadServerUrl: $e');
      if (mounted) {
        setState(() {
          _controller.text = environment['DEFAULT_BASE_URL'] as String;
        });
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _saveServerUrl(String value) async {
    final l10n = AppLocalizations.of(context)!;
    final trimmed = value.trim();

    if (trimmed.isEmpty ||
        (!trimmed.startsWith('http://') && !trimmed.startsWith('https://'))) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.serverUrlInvalidFormat)));
      }
      return;
    }

    final store = ref.read(serverPreferencesStoreProvider);
    await store.setString(environment['KEY_CUSTOM_SERVER_URL'] as String, trimmed);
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
