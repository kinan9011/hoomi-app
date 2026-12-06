import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../auth/secure_storage_provider.dart';
import '../env.dart';
import '../logging/logs.dart';
import 'server_config_provider.dart';

/// Optional extra request headers for self-hosters whose backend sits behind a
/// proxy (Cloudflare Access, an API gateway, ...). Empty for normal users.
///
/// Values may be secrets, so they live in secure storage. They are only ever
/// sent to the configured server's origin — see [customHeadersFor].

/// Headers the app manages itself; a custom header must not shadow them.
const Set<String> reservedHeaderNames = {
  'authorization',
  'x-tenant',
  'host',
  'content-length',
  'content-type',
  'accept',
  'idempotency-key',
  'if-match',
};

final RegExp _tokenChars = RegExp(r"^[!#$%&'*+\-.^_`|~0-9A-Za-z]+$");

enum HeaderNameError { empty, invalid, reserved }

/// Null when [name] is a usable header name.
HeaderNameError? validateHeaderName(String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) return HeaderNameError.empty;
  if (!_tokenChars.hasMatch(trimmed)) return HeaderNameError.invalid;
  if (reservedHeaderNames.contains(trimmed.toLowerCase())) {
    return HeaderNameError.reserved;
  }
  return null;
}

/// True when [value] is non-empty and has no control characters (CR/LF would
/// allow header injection).
bool isValidHeaderValue(String value) {
  final trimmed = value.trim();
  if (trimmed.isEmpty) return false;
  return !trimmed.codeUnits.any((c) => c < 0x20 && c != 0x09 || c == 0x7f);
}

bool _sameOrigin(Uri a, Uri b) =>
    a.scheme == b.scheme && a.host == b.host && a.port == b.port;

/// [headers] when [url] points at [baseUrl]'s origin, else empty. Keeps the
/// secrets away from third-party hosts (recipe covers, shop CDNs, ...).
Map<String, String> customHeadersFor(
  Uri url,
  String baseUrl,
  Map<String, String> headers,
) {
  if (headers.isEmpty) return const {};
  final base = Uri.tryParse(baseUrl);
  if (base == null || !_sameOrigin(url, base)) return const {};
  return headers;
}

/// Headers for an image fetched from the backend. [url] may be relative.
Map<String, String> serverImageHeaders(WidgetRef ref, String url) {
  final headers = ref.watch(customHeadersProvider);
  if (headers.isEmpty) return const {};
  final baseUrl = ref.watch(currentBaseUrlProvider);
  final uri = Uri.tryParse(url);
  if (uri == null) return const {};
  return customHeadersFor(
    uri.hasAuthority ? uri : Uri.parse(baseUrl).resolveUri(uri),
    baseUrl,
    headers,
  );
}

/// Parses the stored JSON; anything malformed reads as "no headers".
Map<String, String> decodeCustomHeaders(String? json) {
  if (json == null || json.isEmpty) return const {};
  try {
    final decoded = jsonDecode(json);
    if (decoded is! Map) return const {};
    return {
      for (final e in decoded.entries)
        if (e.key is String && e.value is String)
          e.key as String: e.value as String,
    };
  } catch (_) {
    return const {};
  }
}

/// Shared by `main()` and the background isolate (no Riverpod there).
Future<Map<String, String>> readCustomHeaders(
  FlutterSecureStorage storage,
) async {
  try {
    return decodeCustomHeaders(await storage.read(key: Env.keyCustomHeaders));
  } catch (e) {
    printLog('[CustomHeaders] read failed: $e');
    return const {};
  }
}

/// Overridden in `main.dart` with the value read before `runApp`.
final initialCustomHeadersProvider = Provider<Map<String, String>>(
  (ref) => const {},
);

final customHeadersProvider =
    StateNotifierProvider<CustomHeadersController, Map<String, String>>((ref) {
      return CustomHeadersController(
        ref.read(secureStorageProvider),
        ref.read(initialCustomHeadersProvider),
      );
    });

class CustomHeadersController extends StateNotifier<Map<String, String>> {
  CustomHeadersController(this._storage, Map<String, String> initial)
    : super(initial);

  final FlutterSecureStorage _storage;

  /// Replaces all headers. Callers validate first; invalid entries are
  /// dropped here too so storage never holds one.
  Future<void> save(Map<String, String> headers) async {
    final clean = <String, String>{
      for (final e in headers.entries)
        if (validateHeaderName(e.key) == null && isValidHeaderValue(e.value))
          e.key.trim(): e.value.trim(),
    };
    if (clean.isEmpty) {
      await _storage.delete(key: Env.keyCustomHeaders);
    } else {
      await _storage.write(key: Env.keyCustomHeaders, value: jsonEncode(clean));
    }
    state = clean;
  }
}

/// Adds the custom headers to requests aimed at the server's origin. Read per
/// request, so editing the headers needs no Dio rebuild. Never overwrites a
/// header the request already carries.
class CustomHeadersInterceptor extends Interceptor {
  CustomHeadersInterceptor({
    required this.readHeaders,
    required this.readBaseUrl,
  });

  final Map<String, String> Function() readHeaders;
  final String Function() readBaseUrl;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final extra = customHeadersFor(options.uri, readBaseUrl(), readHeaders());
    for (final e in extra.entries) {
      final exists = options.headers.keys.any(
        (k) => k.toLowerCase() == e.key.toLowerCase(),
      );
      if (!exists) options.headers[e.key] = e.value;
    }
    handler.next(options);
  }
}
