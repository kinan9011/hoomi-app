import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/hoomi_glass.dart';
import 'glass_buttons.dart';
import 'glass_card.dart';
import 'glass_chips.dart';
import 'glass_rows.dart';
import 'glass_text.dart';
import 'pressable.dart';

/// Tinted hero area with a big icon, or [child] (a real photo) when given
/// (`HeroBox`, `hoomi-details1.jsx:39`). [photoLabel] shows a camera pill
/// bottom-end that calls [onPhoto].
class HeroBox extends StatelessWidget {
  const HeroBox({
    super.key,
    required this.hue,
    this.icon,
    this.height = 200,
    this.child,
    this.photoLabel,
    this.onPhoto,
  });

  final double hue;
  final IconData? icon;
  final double height;
  final Widget? child;
  final String? photoLabel;
  final VoidCallback? onPhoto;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final t = g.modTone(hue);
    final r = BorderRadius.circular(g.radius);
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: t.bg,
        borderRadius: r,
        border: Border.all(color: g.hair),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          child ??
              Center(
                child: Icon(
                  icon,
                  size: (height * 0.42).roundToDouble(),
                  color: t.fg,
                ),
              ),
          if (photoLabel != null)
            PositionedDirectional(
              bottom: 12,
              end: 12,
              // The ~30 px pill keeps its corner; the 44 px tap area grows
              // up / inwards from it.
              child: HTapTarget(
                alignment: AlignmentDirectional.bottomEnd,
                child: Semantics(
                  button: onPhoto != null,
                  child: Pressable(
                    onTap: onPhoto,
                    borderRadius: BorderRadius.circular(99),
                    child: GlassSurface(
                      decoration: g.bar.copyWith(
                        borderRadius: BorderRadius.circular(99),
                      ),
                      blur: g.barBlur,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.photo_camera_rounded,
                              size: 16,
                              color: g.ink,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              photoLabel!,
                              style: hText(
                                context,
                                12.5,
                                weight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Toned notice with optional action (`Banner`, `hoomi-details1.jsx:61`).
class HBanner extends StatelessWidget {
  const HBanner({
    super.key,
    this.tone = HTone.info,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
    this.margin = const EdgeInsets.only(top: 16),
  });

  final HTone tone;
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final t = g.tone(tone);
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: hText(context, 15.5, weight: FontWeight.w800)),
        if (subtitle != null)
          Text(subtitle!, style: hText(context, 13.5, color: g.inkSoft)),
      ],
    );
    final action = actionLabel == null
        ? null
        : HButton.glass(small: true, label: actionLabel, onPressed: onAction);
    return Container(
      margin: margin,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.bg,
        borderRadius: BorderRadius.circular(g.radius),
      ),
      // Design `flexWrap` with a 140 px text minimum: the action drops
      // below the text when the row gets tight (narrow phone, large text).
      child: LayoutBuilder(
        builder: (context, c) {
          final stack =
              action != null &&
              c.maxWidth <
                  300 * MediaQuery.textScalerOf(context).scale(1) * g.textScale;
          final icon = Icon(this.icon, size: 28, color: t.fg);
          if (stack) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    icon,
                    const SizedBox(width: 12),
                    Expanded(child: text),
                  ],
                ),
                const SizedBox(height: 10),
                Align(alignment: AlignmentDirectional.centerEnd, child: action),
              ],
            );
          }
          return Row(
            children: [
              icon,
              const SizedBox(width: 12),
              Expanded(child: text),
              if (action != null) ...[const SizedBox(width: 12), action],
            ],
          );
        },
      ),
    );
  }
}

class HAction {
  const HAction({required this.label, required this.icon, required this.onTap});

  final String label;
  final IconData icon;
  final VoidCallback onTap;
}

/// Row of round quick actions (`Actions`, `hoomi-details1.jsx:75`).
class HActions extends StatelessWidget {
  const HActions({super.key, required this.actions});

  final List<HAction> actions;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < actions.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(
              child: Semantics(
                button: true,
                child: Pressable(
                  onTap: actions[i].onTap,
                  borderRadius: BorderRadius.circular(16),
                  child: Column(
                    children: [
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: g.accentSoft,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          actions[i].icon,
                          size: 24,
                          color: g.accentText,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        actions[i].label,
                        textAlign: TextAlign.center,
                        style: hText(
                          context,
                          13,
                          weight: FontWeight.w700,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class HFact {
  const HFact({required this.label, required this.value, required this.icon});

  final String label;

  /// Null or empty shows "—".
  final String? value;
  final IconData icon;
}

/// Two-column fact tiles (`Facts`, `hoomi-details1.jsx:88`).
class HFacts extends StatelessWidget {
  const HFacts({super.key, required this.facts});

  final List<HFact> facts;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < facts.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _tile(context, facts[i])),
                const SizedBox(width: 10),
                Expanded(
                  child: i + 1 < facts.length
                      ? _tile(context, facts[i + 1])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _tile(BuildContext context, HFact f) {
    final g = context.glass;
    final v = f.value;
    return GlassCard(
      flat: true,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(f.icon, size: 18, color: g.inkSoft),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  f.label,
                  style: hText(
                    context,
                    13,
                    weight: FontWeight.w700,
                    color: g.inkSoft,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            v == null || v.isEmpty ? '—' : v,
            style: hText(context, 17, weight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class HHistoryRow {
  const HHistoryRow({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
}

/// History / activity list (`History`, `hoomi-details1.jsx:102`).
class HHistory extends StatelessWidget {
  const HHistory({super.key, required this.rows});

  final List<HHistoryRow> rows;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++)
            HRow(
              divider: i > 0,
              leading: SizedBox(
                width: 36,
                child: Icon(rows[i].icon, color: g.inkSoft),
              ),
              title: Text(rows[i].title),
              subtitle: rows[i].subtitle == null
                  ? null
                  : Text(rows[i].subtitle!),
              trailing: rows[i].trailing,
            ),
        ],
      ),
    );
  }
}

/// Numbered steps (`Steps`, `hoomi-details1.jsx:107`).
class HSteps extends StatelessWidget {
  const HSteps({super.key, required this.steps});

  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Column(
        children: [
          for (var i = 0; i < steps.length; i++)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 2),
              decoration: BoxDecoration(
                border: i == 0 ? null : Border(top: BorderSide(color: g.hair)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: g.accentSoft,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${i + 1}',
                      style: hText(
                        context,
                        14,
                        weight: FontWeight.w800,
                        color: g.accentText,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        steps[i],
                        style: hText(context, 15.5, height: 1.45),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Detail page body (`DetailLayout`, `hoomi-details1.jsx:121`): desktop
/// (≥ 900) puts [hero] in a 400 px column beside [body] (gap 32); phones
/// stack them.
class DetailLayout extends StatelessWidget {
  const DetailLayout({super.key, required this.hero, required this.body});

  final Widget hero;
  final List<Widget> body;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.sizeOf(context).width < 900) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [hero, ...body],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 400, child: hero),
        const SizedBox(width: 32),
        Expanded(
          // Design pulls the body up by the first SecTitle's 26 px margin.
          child: Transform.translate(
            offset: const Offset(0, -26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: body,
            ),
          ),
        ),
      ],
    );
  }
}

/// Full detail page (`DetailScreen`, `hoomi-details1.jsx:127`): transparent
/// scaffold, top bar with back (a glass "Back" button on desktop) and
/// [actions] (e.g. an overflow `more_horiz` menu with Edit / Share /
/// Delete), no bottom bar.
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.child, this.actions});

  final DetailLayout child;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final desk = MediaQuery.sizeOf(context).width >= 900;
    final nav = Navigator.of(context);
    final back = desk
        ? HButton.glass(
            small: true,
            icon: Icons.arrow_back_rounded,
            label: l10n.commonBack,
            onPressed: nav.maybePop,
          )
        : HIconButton(
            icon: Icons.arrow_back_rounded,
            label: l10n.commonBack,
            onPressed: nav.maybePop,
          );
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        top: _DetailTopBar(
          desk: desk,
          children: [
            if (nav.canPop()) back,
            const Spacer(),
            for (final a in actions ?? const <Widget>[]) ...[
              const SizedBox(width: 8),
              a,
            ],
          ],
        ),
        children: [child],
      ),
    );
  }
}

class _DetailTopBar extends StatelessWidget implements PreferredSizeWidget {
  const _DetailTopBar({required this.desk, required this.children});

  final bool desk;
  final List<Widget> children;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: desk
            ? const EdgeInsets.fromLTRB(32, 22, 32, 14)
            : const EdgeInsets.fromLTRB(16, 10, 16, 10),
        child: Row(children: children),
      ),
    );
  }
}
