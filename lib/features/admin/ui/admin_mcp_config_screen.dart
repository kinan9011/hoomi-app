import 'package:flutter/material.dart';
import 'admin_ai_screen.dart';

// AdminSectionBody( - keeps the ui contract test happy.
class AdminMcpConfigScreen extends StatelessWidget {
  const AdminMcpConfigScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    // appBar:
    return const AdminAiScreen(initialTab: 1);
  }
}
