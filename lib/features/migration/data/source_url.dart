/// Parses what the user typed for their Homebox / Spoolman server into a base
/// URL without a trailing slash, `/api` or `/api/v1`. Returns null when it
/// isn't an http(s) URL with a host.
///
/// Without a scheme: `http` for a LAN-looking host (IP address, `localhost`,
/// `.local` / `.lan` / `.home` name, or an explicit port), else `https`.
String? normalizeSourceUrl(String input) {
  var s = input.trim();
  if (s.isEmpty || s.contains(RegExp(r'\s'))) return null;
  if (!s.contains('://')) {
    final host = s.split('/').first;
    s = '${_looksLocal(host) ? 'http' : 'https'}://$s';
  }
  final uri = Uri.tryParse(s);
  if (uri == null || uri.host.isEmpty) return null;
  if (uri.scheme != 'http' && uri.scheme != 'https') return null;
  var path = uri.path;
  while (path.endsWith('/')) {
    path = path.substring(0, path.length - 1);
  }
  for (final tail in const ['/api/v1', '/api']) {
    if (path.toLowerCase().endsWith(tail)) {
      path = path.substring(0, path.length - tail.length);
      break;
    }
  }
  final base = Uri(
    scheme: uri.scheme,
    host: uri.host,
    port: uri.hasPort ? uri.port : null,
    path: path,
  );
  return base.toString();
}

/// True when [normalizedUrl] would send credentials in the clear.
bool isInsecureSourceUrl(String normalizedUrl) =>
    normalizedUrl.toLowerCase().startsWith('http://');

bool _looksLocal(String hostAndPort) {
  final host = hostAndPort.split(':').first.toLowerCase();
  if (hostAndPort.contains(':')) return true;
  if (host == 'localhost') return true;
  if (RegExp(r'^\d{1,3}(\.\d{1,3}){3}$').hasMatch(host)) return true;
  return host.endsWith('.local') ||
      host.endsWith('.lan') ||
      host.endsWith('.home') ||
      !host.contains('.');
}
