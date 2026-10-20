import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/lending_tab_controller.dart';
import 'widgets/tabs/lending_tab_view.dart';

/// Full-screen lending log (`/items/:id/lending`, deep links and the
/// dashboard "lent" card): the same Active / History groups and "Lend
/// Item" as the detail page's Lending section.
class ItemLendingScreen extends ConsumerWidget {
  const ItemLendingScreen({super.key, required this.itemId});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        onRefresh: () =>
            ref.read(lendingTabControllerProvider(itemId).notifier).load(),
        top: GlassTopBar(
          leading: TopBarLeading.back,
          onLeading: () => context.canPop()
              ? context.pop()
              : context.go(Routes.itemsDetail_(id: itemId)),
          title: Text(l10n.tabLending),
          actions: const [],
        ),
        children: [LendingTabView(itemId: itemId, showTitle: false)],
      ),
    );
  }
}
