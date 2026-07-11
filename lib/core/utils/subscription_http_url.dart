// ponytail: validator lives outside `subscription_tracker` so other features
// (locations, items) can reuse it when their fields get http_url constraints.

const _allowedSchemes = <String>{'http', 'https'};

class SubscriptionHttpUrl {
  const SubscriptionHttpUrl._();

  /// Whitelist-only URL check used by the subscriptions module (divergence
  /// #18). Empty / null → valid (treat as "no URL"). Anything else must parse
  /// and have an http/https scheme.
  static String? validate(String? input) {
    if (input == null || input.trim().isEmpty) return null;
    final uri = Uri.tryParse(input.trim());
    if (uri == null) return 'invalid_url';
    if (uri.scheme.isEmpty) return 'invalid_scheme';
    if (!_allowedSchemes.contains(uri.scheme.toLowerCase())) {
      return 'invalid_scheme';
    }
    if (uri.host.isEmpty) return 'invalid_host';
    return null;
  }

  static bool isValid(String? input) => validate(input) == null;
}
