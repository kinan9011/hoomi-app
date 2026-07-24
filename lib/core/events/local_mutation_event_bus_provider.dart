import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'local_mutation_event.dart';

/// Production bus for local-mutation events (Phase 159).
///
/// Consumers subscribe via `ref.read(localMutationEventBusProvider).events`
/// in their controllers. The bus is broadcast — multiple listeners are
/// supported.
final localMutationEventBusProvider = Provider<LocalMutationEvent>((ref) {
  final bus = LocalMutationEvent(0, '', '', '');
  ref.onDispose(() => bus.close());
  return bus;
});
