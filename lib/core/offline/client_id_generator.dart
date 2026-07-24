import 'dart:math';

/// Namespaced client-generated IDs in the `client-{12-char}` format.
///
/// Total length: 19 characters (`client-` + 12 chars from a 64-char URL-safe
/// alphabet). The `client-` prefix is the universal marker for unreconciled
/// IDs — any ID starting with this prefix is a client-generated local ID
/// that has not yet been confirmed by the server (Phase 160 wires the
/// sync engine that reconciles these into server-side UUIDs).
class ClientIdGenerator {
  static const _alphabet =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_';
  static const _prefix = 'client-';
  static const _suffixLength = 12;

  static String generate({Random? random}) {
    final rng = random ?? Random.secure();
    final chars = List<String>.filled(_suffixLength, '');
    for (var i = 0; i < _suffixLength; i++) {
      chars[i] = _alphabet[rng.nextInt(_alphabet.length)];
    }
    return '$_prefix${chars.join()}';
  }

  static bool isClientId(String id) => id.startsWith(_prefix);
}
