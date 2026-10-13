enum ServerUrlStatus { validHttps, validHttpInsecure, invalid }

class ServerUrlValidationResult {
  const ServerUrlValidationResult({
    required this.status,
    required this.input,
    this.normalizedValue,
  });

  final ServerUrlStatus status;
  final String input;
  final String? normalizedValue;

  bool get isValid => status != ServerUrlStatus.invalid;
  bool get isInsecure => status == ServerUrlStatus.validHttpInsecure;
}

ServerUrlValidationResult validateServerUrl(String value) {
  final trimmed = value.trim();
  if (trimmed.isEmpty) {
    return ServerUrlValidationResult(
      status: ServerUrlStatus.invalid,
      input: value,
    );
  }

  final normalized = _normalizeServerUrl(trimmed);
  final uri = Uri.tryParse(normalized);
  if (uri == null ||
      !uri.hasScheme ||
      !uri.hasAuthority ||
      (uri.scheme != 'http' && uri.scheme != 'https') ||
      // A base URL must name a host and must not carry a query or fragment:
      // Dio appends request paths to it verbatim.
      uri.host.isEmpty ||
      uri.host.contains('%') ||
      uri.port > 65535 ||
      uri.hasQuery ||
      uri.hasFragment) {
    return ServerUrlValidationResult(
      status: ServerUrlStatus.invalid,
      input: value,
    );
  }

  return ServerUrlValidationResult(
    status: uri.scheme == 'https'
        ? ServerUrlStatus.validHttps
        : ServerUrlStatus.validHttpInsecure,
    input: value,
    normalizedValue: normalized,
  );
}

String normalizeServerUrl(String value) => _normalizeServerUrl(value.trim());

String _normalizeServerUrl(String value) {
  var result = value;
  while (result.endsWith('/')) {
    result = result.substring(0, result.length - 1);
  }
  return result;
}
