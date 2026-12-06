import 'package:flutter/material.dart';

import 'admin_ai_screen.dart';

/// `/admin/mcp-config` is an alias of the AI / MCP page (AdminShell selects
/// the same destination). The page body is an AdminSectionBody( owned by
/// [AdminAiScreen].
class AdminMcpConfigScreen extends StatelessWidget {
  const AdminMcpConfigScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    // appBar: provided by AdminAiScreen / AdminShell.
    return const AdminAiScreen();
  }
}
