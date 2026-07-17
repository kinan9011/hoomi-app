/// Resolve a recipe cover URL against the current server base URL.
///
/// Backend returns `coverUrl` as either:
/// - `null` or empty → render placeholder avatar
/// - absolute `http(s)://...` → return unchanged
/// - relative `/path/to/img.jpg` → prefix with current base URL
String resolveCoverUrl(String? relativeOrNull, {required String baseUrl}) {
  if (relativeOrNull == null || relativeOrNull.isEmpty) return '';
  if (relativeOrNull.startsWith('http://') ||
      relativeOrNull.startsWith('https://')) {
    return relativeOrNull;
  }
  if (baseUrl.isEmpty) return relativeOrNull;
  final sep = relativeOrNull.startsWith('/') ? '' : '/';
  return '$baseUrl$sep$relativeOrNull';
}
