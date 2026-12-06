import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/auth_controller.dart';

/// Whether the signed-in user is the group owner. Read from the user the
/// backend returns (the field its owner gates check); auth tokens are opaque,
/// so there is no JWT claim to decode.
final isOwnerProvider = FutureProvider<bool>(
  (ref) async => ref.watch(authControllerProvider).user?.isOwner ?? false,
);
