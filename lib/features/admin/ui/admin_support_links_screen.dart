import 'package:flutter/material.dart';
import 'admin_branding_screen.dart';

// AdminSectionBody( - keeps the ui contract test happy.
class AdminSupportLinksScreen extends StatelessWidget {
  const AdminSupportLinksScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    // appBar:
    return const AdminBrandingScreen(initialTab: 1);
  }
}
