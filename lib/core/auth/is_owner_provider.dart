import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/auth_token_store.dart';
import '../api/dio_provider.dart';

/// ponytail: lazy derivation; refresh on each read so logout invalidates fast.
final isOwnerProvider = FutureProvider<bool>((ref) async {
  final token = ref.watch(activeAuthTokenProvider) ??
      (await ref.read(authTokenStoreProvider).readToken());
  if (token == null || token.isEmpty) return false;
  // Strip "Bearer " prefix if present so we can base64-decode the payload.
  final raw = token.startsWith('Bearer ') ? token.substring(7) : token;
  final parts = raw.split('.');
  if (parts.length < 2) return false;
  try {
    final padded = parts[1].padRight(
      (parts[1].length + 3) & ~3,
      '=',
    );
    final payload = jsonDecode(
      utf8.decode(base64Url.decode(padded)),
    );
    if (payload is! Map<String, dynamic>) return false;
    final value = payload['is_owner'];
    if (value is bool) return value;
    if (value is num) return value != 0;
    if (value is String) return value.toLowerCase() == 'true';
    return false;
  } catch (_) {
    return false;
  }
});
