import 'package:flutter/material.dart';

import 'admin_branding_screen.dart';

/// `/admin/support-links` opens the Branding page on its links tab
/// (AdminShell selects the Branding destination). The page body is an
/// AdminSectionBody( owned by [AdminBrandingScreen].
class AdminSupportLinksScreen extends StatelessWidget {
  const AdminSupportLinksScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    // appBar: provided by AdminBrandingScreen / AdminShell.
    return const AdminBrandingScreen(initialTab: 1);
  }
}
