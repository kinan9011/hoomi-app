import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/server_config_provider.dart';
import '../../../../core/env.dart';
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
  String? _serverUrl;

  @override
  void initState() {
    super.initState();
    _loadServerUrl();
  }

  Future<void> _loadServerUrl() async {
    try {
      final store = ref.read(serverPreferencesStoreProvider);
      final url = await store.getString(Env.customServerUrlKey);
      if (mounted) {
        setState(() => _serverUrl = url ?? Env.defaultBaseUrl);
      }
    } catch (_) {
      if (mounted) {
        setState(() => _serverUrl = Env.defaultBaseUrl);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TextFormField(
        initialValue: _serverUrl ?? Env.defaultBaseUrl,
        enabled: false,
        readOnly: true,
        decoration: InputDecoration(
          labelText: l10n.serverUrl,
          helperText: l10n.serverUrlStubCaption,
          prefixIcon: const Icon(Icons.lock_outline),
        ),
      ),
    );
  }
}
