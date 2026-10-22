import 'package:flutter/material.dart';

/// One way to support the developer, shown on the Support page.
class SupportLink {
  const SupportLink({required this.id, required this.icon, required this.url});

  /// Selects the localized label (see `SupportLink` rows in the support
  /// screen).
  final String id;
  final IconData icon;
  final String url;
}

/// Hardcoded on purpose: no server, no remote config.
/// TODO(release): replace the CHANGE_ME handles with the real pages.
const List<SupportLink> kSupportLinks = [
  SupportLink(
    id: 'buymeacoffee',
    icon: Icons.coffee_rounded,
    url: 'https://buymeacoffee.com/CHANGE_ME',
  ),
  SupportLink(
    id: 'paypal',
    icon: Icons.favorite_rounded,
    url: 'https://paypal.me/CHANGE_ME',
  ),
];
