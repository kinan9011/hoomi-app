import 'package:flutter/material.dart';

import '../../../core/env.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../payments/models/subscription_models.dart';
import '../../payments/ui/widgets/subscription_guard.dart';
import '../data/module_nav_tree.dart';

/// Row sizes of the phone drawer (`hoomi-core.jsx:418`), the desktop sidebar
/// (`hoomi-app.jsx:12`) and the collapsed rail (icon only + tooltip).
enum NavDensity {
  drawer(minHeight: 50, font: 15.5, box: 34, icon: 24),
  sidebar(minHeight: 44, font: 14.5, box: 30, icon: 22),
  rail(minHeight: 44, font: 14.5, box: 30, icon: 22);

  const NavDensity({
    required this.minHeight,
    required this.font,
    required this.box,
    required this.icon,
  });

  final double minHeight, font, box, icon;
}

bool _isUnder(String route, String path) =>
    route == path || route.startsWith('$path/');

/// The menu path owning [route]: the longest of [paths] that is [route] or
/// one of its ancestors, so `/expenses/wallets/42` keeps "Accounts" lit.
String? navSelectedPath(String route, Iterable<String> paths) {
  String? best;
  for (final p in paths) {
    if (_isUnder(route, p) && (best == null || p.length > best.length)) {
      best = p;
    }
  }
  return best;
}

/// Every route a menu row can point at: [fixed] plus module roots and their
/// sub-pages.
List<String> navPaths(List<ModuleNavNode> tree, Iterable<String> fixed) => [
  ...fixed,
  for (final n in tree) ...[n.route, for (final c in n.children) c.route],
];

/// A plain menu row: selected = accentSoft fill + accentText
/// (`hoomi-app.jsx:15`).
class NavRow extends StatelessWidget {
  const NavRow({
    super.key,
    required this.leading,
    required this.label,
    required this.onTap,
    this.selected = false,
    this.trailing,
    this.density = NavDensity.drawer,
  });

  final Widget leading;
  final String label;
  final VoidCallback onTap;
  final bool selected;
  final Widget? trailing;
  final NavDensity density;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final color = selected ? g.accentText : g.ink;
    final rail = density == NavDensity.rail;
    final radius = BorderRadius.circular(14);
    // One semantics node for icon + label; [trailing] (the expand chevron,
    // the premium lock) keeps its own nodes so screen readers reach it.
    // The node spans the full row height (≥ 44 px tap target), not just
    // the icon/label line.
    final labelled = Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: density.minHeight),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            rail ? 0 : 10,
            4,
            rail ? 0 : (trailing == null ? 10 : 0),
            4,
          ),
          child: rail
              ? Center(child: leading)
              : Row(
                  children: [
                    SizedBox(
                      width: density.box,
                      child: Center(child: leading),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: hText(
                          context,
                          density.font,
                          weight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
    Widget row = Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        excludeFromSemantics: true,
        borderRadius: radius,
        hoverColor: HoomiColors.oklch(0.5, 0.02, 0, 0.06),
        child: Ink(
          decoration: BoxDecoration(
            color: selected ? g.accentSoft : Colors.transparent,
            borderRadius: radius,
          ),
          child: IconTheme.merge(
            data: IconThemeData(color: color, size: density.icon),
            child: trailing == null || rail
                ? labelled
                : Row(
                    children: [
                      Expanded(child: labelled),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: trailing,
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
    if (rail) row = Tooltip(message: label, child: row);
    return row;
  }
}

/// Section label ("Your apps", "Favourites", `hoomi-app.jsx:21`).
class NavSectionLabel extends StatelessWidget {
  const NavSectionLabel(this.text, {super.key, this.top = 16});

  final String text;
  final double top;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.fromSTEB(10, top, 10, 6),
    child: Semantics(
      header: true,
      child: Text(
        text,
        style: hText(
          context,
          13,
          weight: FontWeight.w800,
          color: context.glass.inkMuted,
        ),
      ),
    ),
  );
}

/// Hairline between menu sections.
class NavDivider extends StatelessWidget {
  const NavDivider({super.key});

  @override
  Widget build(BuildContext context) => Container(
    height: 1,
    margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
    color: context.glass.hair,
  );
}

Widget? _premiumLock(BuildContext context, bool premium) {
  if (!Env.paymentsEnabled || !premium) return null;
  return Icon(
    Icons.lock_outline_rounded,
    size: 18,
    color: context.glass.inkMuted,
    semanticLabel: AppLocalizations.of(context)!.payTierPremium,
  );
}

Widget _premiumGuard(BuildContext context, bool premium, Widget child) {
  if (!premium) return child;
  return SubscriptionGuard(
    requiredTier: SubscriptionTier.premium,
    featureName: AppLocalizations.of(context)!.payFeatureModules,
    child: child,
  );
}

/// A module sub-page the user promoted to its own top-level row.
class PromotedNavRow extends StatelessWidget {
  const PromotedNavRow({
    super.key,
    required this.child,
    required this.selectedPath,
    required this.onNavigate,
    this.density = NavDensity.drawer,
  });

  final ModuleNavChild child;
  final String? selectedPath;
  final ValueChanged<String> onNavigate;
  final NavDensity density;

  @override
  Widget build(BuildContext context) => _premiumGuard(
    context,
    child.premium,
    NavRow(
      density: density,
      leading: Icon(child.icon),
      label: child.label(AppLocalizations.of(context)!),
      selected: selectedPath == child.route,
      trailing: _premiumLock(context, child.premium),
      onTap: () => onNavigate(child.route),
    ),
  );
}

/// A module row (D3): tap opens the module root, the chevron reveals its
/// sub-pages (indented 44, 40 high, outlined 20 px icons). In the rail the
/// row is the module icon only; sub-pages live in the full drawer there.
class ModuleNavRow extends StatefulWidget {
  const ModuleNavRow({
    super.key,
    required this.node,
    required this.selectedPath,
    required this.onNavigate,
    this.density = NavDensity.drawer,
  });

  final ModuleNavNode node;
  final String? selectedPath;
  final ValueChanged<String> onNavigate;
  final NavDensity density;

  @override
  State<ModuleNavRow> createState() => _ModuleNavRowState();
}

class _ModuleNavRowState extends State<ModuleNavRow> {
  late bool _expanded = _inside(widget);

  static bool _inside(ModuleNavRow w) =>
      w.selectedPath != null &&
      (w.selectedPath == w.node.route ||
          w.node.children.any((c) => c.route == w.selectedPath));

  @override
  void didUpdateWidget(ModuleNavRow old) {
    super.didUpdateWidget(old);
    // Follow navigation into the module (search, deep link).
    if (_inside(widget) && !_inside(old)) _expanded = true;
  }

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final node = widget.node;
    final m = node.module;
    final density = widget.density;
    final premium = m.isPremium;
    final hasChildren = node.children.isNotEmpty && density != NavDensity.rail;
    final materialL10n = MaterialLocalizations.of(context);
    final still = MediaQuery.disableAnimationsOf(context);
    final duration = still ? Duration.zero : const Duration(milliseconds: 200);

    final trailing = <Widget>[
      ?_premiumLock(context, premium),
      if (hasChildren)
        Tooltip(
          message: _expanded
              ? materialL10n.expandedIconTapHint
              : materialL10n.collapsedIconTapHint,
          child: Semantics(
            button: true,
            expanded: _expanded,
            label: _expanded
                ? materialL10n.expandedIconTapHint
                : materialL10n.collapsedIconTapHint,
            excludeSemantics: true,
            onTap: () => setState(() => _expanded = !_expanded),
            child: Pressable(
              onTap: () => setState(() => _expanded = !_expanded),
              customBorder: const CircleBorder(),
              child: SizedBox(
                width: 44,
                height: 44,
                child: AnimatedRotation(
                  turns: _expanded ? 0.5 : 0,
                  duration: duration,
                  child: Icon(
                    Icons.expand_more_rounded,
                    color: g.inkMuted,
                    size: 22,
                  ),
                ),
              ),
            ),
          ),
        ),
    ];

    final header = NavRow(
      density: density,
      leading: ModIcon.module(m, size: density.box),
      label: m.shortLabel(l10n),
      selected: widget.selectedPath == node.route,
      trailing: trailing.isEmpty
          ? null
          : Row(mainAxisSize: MainAxisSize.min, children: trailing),
      onTap: () {
        if (hasChildren) setState(() => _expanded = true);
        widget.onNavigate(node.route);
      },
    );
    if (!hasChildren) return _premiumGuard(context, premium, header);

    return _premiumGuard(
      context,
      premium,
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header,
          _MaybeAnimatedSize(
            animate: !still,
            child: _expanded
                ? Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 44,
                      bottom: 4,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final c in node.children)
                          _premiumGuard(
                            context,
                            c.premium,
                            _ChildRow(
                              child: c,
                              selected: c.route == widget.selectedPath,
                              onTap: () => widget.onNavigate(c.route),
                            ),
                          ),
                      ],
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// [AnimatedSize] asserts with a zero duration, so reduce-motion skips it.
class _MaybeAnimatedSize extends StatelessWidget {
  const _MaybeAnimatedSize({required this.animate, required this.child});

  final bool animate;
  final Widget child;

  @override
  Widget build(BuildContext context) => animate
      ? AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: AlignmentDirectional.topStart,
          child: child,
        )
      : child;
}

class _ChildRow extends StatelessWidget {
  const _ChildRow({
    required this.child,
    required this.selected,
    required this.onTap,
  });

  final ModuleNavChild child;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final color = selected ? g.accentText : g.inkSoft;
    final label = child.label(l10n);
    final radius = BorderRadius.circular(12);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Ink(
            decoration: BoxDecoration(
              color: selected ? g.accentSoft : Colors.transparent,
              borderRadius: radius,
            ),
            child: ConstrainedBox(
              // 40 in the design; 44 keeps the tap-target minimum.
              constraints: const BoxConstraints(minHeight: 44),
              child: Padding(
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    Icon(child.icon, size: 20, color: color),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: hText(
                          context,
                          14.5,
                          weight: selected ? FontWeight.w700 : FontWeight.w600,
                          color: color,
                        ),
                      ),
                    ),
                    ?_premiumLock(context, child.premium),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
