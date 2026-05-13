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
      (uri.scheme != 'http' && uri.scheme != 'https')) {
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
  if (value.endsWith('/')) {
    return value.substring(0, value.length - 1);
  }

  return value;
}
