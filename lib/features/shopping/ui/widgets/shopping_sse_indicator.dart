import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// "Live" chip while the list's SSE stream is connected; the server
/// broadcasts every list and item change on it, so edits by other household
/// members show up without a refresh. Adds "· N online" when others have the
/// list open. With the stream down it renders nothing.
class ShoppingSSEIndicator extends StatelessWidget {
  const ShoppingSSEIndicator({
    super.key,
    required this.isSseConnected,
    this.connectedUsers = 1,
  });

  final bool isSseConnected;
  final int connectedUsers;

  @override
  Widget build(BuildContext context) {
    if (!isSseConnected) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final others = connectedUsers > 1;
    final label = others
        ? '${l10n.shoppingSseLive} · ${l10n.shoppingSseOnline(connectedUsers)}'
        : l10n.shoppingSseLive;
    final semantics = others
        ? '${l10n.shoppingSseStatusLive}, ${l10n.shoppingSseOnline(connectedUsers)}'
        : l10n.shoppingSseStatusLive;

    return Semantics(
      container: true,
      label: semantics,
      child: ExcludeSemantics(
        child: HPill(
          icon: others ? Icons.group_outlined : Icons.sensors,
          label: label,
          tone: HTone.ok,
        ),
      ),
    );
  }
}
