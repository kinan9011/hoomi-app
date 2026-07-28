import 'package:flutter/material.dart';
import '../../shell/ui/more_menu_screen.dart';

/// Settings screen wrapper.
///
/// Under the One UI design redesign, settings are unified inside the main
/// Shell's More tab (`MoreMenuScreen`) to prevent duplicate listings and parallel
/// structures. This screen simply returns [MoreMenuScreen] to remain compatible
/// with the deep links and GoRouter routes.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    return const MoreMenuScreen();
  }
}
