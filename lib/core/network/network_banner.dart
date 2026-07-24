import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'connectivity_service.dart';
import 'force_offline_provider.dart';

/// Wraps [child] and shows a persistent red banner when the device is offline.
///
/// The banner appears at the top of the widget tree (below the system status
/// bar) and disappears automatically when connectivity is restored.
///
/// Usage:
/// ```dart
/// NetworkBanner(child: MaterialApp.router(...))
/// ```
class NetworkBanner extends ConsumerStatefulWidget {
  const NetworkBanner({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<NetworkBanner> createState() => _NetworkBannerState();
}

class _NetworkBannerState extends ConsumerState<NetworkBanner> {
  bool _isOnline = true; // optimistic initial state; updated after first check

  @override
  void initState() {
    super.initState();
    // Check initial connectivity without waiting for a stream event,
    // to avoid flickering on launch (threat T-75-04-03).
    _checkInitial();
  }

  Future<void> _checkInitial() async {
    // Honour the developer "force offline" override on first frame so the
    // banner matches what the composed stream will eventually emit.
    final forceOffline = ref.read(forceOfflineProvider);
    if (forceOffline) {
      if (mounted) setState(() => _isOnline = false);
      return;
    }
    final service = ref.read(connectivityServiceProvider);
    final online = await service.checkOnline();
    if (mounted) {
      setState(() => _isOnline = online);
    }
  }

  @override
  Widget build(BuildContext context) {
    final onlineAsync = ref.watch(onlineStatusProvider);

    return onlineAsync.when(
      data: (online) => _buildBanner(context, online),
      loading: () => _buildBanner(context, _isOnline),
      error: (_, _) => _buildBanner(context, _isOnline),
    );
  }

  Widget _buildBanner(BuildContext context, bool online) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        if (!online)
          Material(
            color: Colors.transparent,
            child: Container(
              width: double.infinity,
              height: 28,
              color: Colors.red[700],
              alignment: Alignment.center,
              child: Text(
                'No internet connection',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        Expanded(child: widget.child),
      ],
    );
  }
}
