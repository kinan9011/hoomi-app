import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'group_switcher_sheet.dart';

/// Collection ("household") header of the drawer and sidebar
/// (`hoomi-core.jsx:421`, `hoomi-app.jsx:26`): logo, collection name and
/// "Switch"; opens the collection switcher. [compact] is the sidebar size
/// (40 px logo, 16 px name), [iconOnly] the collapsed rail.
// ponytail: the design's "{n} members" needs a members fetch per open;
// shown as "Switch" until the collection payload carries a member count.
class HouseholdHeader extends ConsumerWidget {
  const HouseholdHeader({
    super.key,
    this.compact = false,
    this.iconOnly = false,
  });

  final bool compact;
  final bool iconOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final name = ref.watch(activeGroupNotifierProvider)?.name.trim() ?? '';
    final groupName = name.isEmpty ? l10n.settingsSectionCollection : name;
    final logoSize = compact || iconOnly ? 40.0 : 44.0;
    final logo = Container(
      width: logoSize,
      height: logoSize,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: g.dark ? Colors.white.withValues(alpha: 0.08) : Colors.white,
        borderRadius: BorderRadius.circular(compact || iconOnly ? 12 : 14),
      ),
      child: Image.asset(
        'assets/branding/hoomi_logo.png',
        errorBuilder: (_, _, _) =>
            Icon(Icons.home_work_rounded, color: g.accentText),
      ),
    );
    void open() => showGroupSwitcher(context);
    final body = iconOnly
        ? Tooltip(message: groupName, child: logo)
        : Row(
            children: [
              logo,
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      groupName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: hText(
                        context,
                        compact ? 16 : 17,
                        weight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      l10n.shellSwitch,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: hText(
                        context,
                        compact ? 12.5 : 13,
                        color: g.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.unfold_more_rounded, color: g.inkMuted),
            ],
          );
    return Semantics(
      button: true,
      label: l10n.semanticsSwitchCollection,
      value: groupName,
      excludeSemantics: true,
      onTap: open,
      child: Pressable(
        onTap: open,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: iconOnly
              ? const EdgeInsets.symmetric(vertical: 4)
              : const EdgeInsetsDirectional.fromSTEB(6, 4, 6, 4),
          child: body,
        ),
      ),
    );
  }
}
