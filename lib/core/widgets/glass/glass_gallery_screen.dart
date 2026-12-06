// ponytail: debug-only gallery, sample copy not localized. The `/dev/glass`
// route is registered only when `kDebugMode` (standalone_routes.dart).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../routing/generated/manifest.dart';
import '../../theme/appearance_notifier.dart';
import '../../theme/glass_options.dart';
import '../../theme/hoomi_glass.dart';
import 'glass.dart';

/// Every glass primitive in all its kinds and sizes, plus an inline mini
/// Look & feel wired to [appearanceNotifierProvider] so each redesign wave
/// can eyeball the tokens. Debug builds only (`/dev/glass`).
class GlassGalleryScreen extends ConsumerStatefulWidget {
  const GlassGalleryScreen({super.key});

  @override
  ConsumerState<GlassGalleryScreen> createState() => _GlassGalleryScreenState();
}

class _GlassGalleryScreenState extends ConsumerState<GlassGalleryScreen> {
  bool _toggle = true;
  bool _rowToggle = false;
  double _slider = 40;
  num _qty = 2;
  String _seg = 'week';
  String _iconSeg = 'grid';
  String _chip = 'all';

  void _back() {
    final nav = Navigator.of(context);
    if (nav.canPop()) {
      nav.pop();
    } else {
      GoRouter.maybeOf(context)?.go(Routes.dashboard_);
    }
  }

  void _noop() {}

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        top: _GalleryTopBar(
          children: [
            HIconButton(
              icon: Icons.arrow_back_rounded,
              label: 'Back',
              onPressed: _back,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Glass gallery',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 18, weight: FontWeight.w800),
              ),
            ),
          ],
        ),
        children: [
          _lookAndFeel(context),
          ..._titles(),
          ..._cards(context, g),
          ..._buttons(),
          ..._chipsAndPills(),
          ..._inputs(),
          ..._icons(),
          ..._data(),
          ..._detail(context),
          ..._overlays(context),
          const SizedBox(height: 24),
          Center(
            child: Text(
              'End of gallery',
              style: hText(context, 13, color: g.inkMuted),
            ),
          ),
        ],
      ),
    );
  }

  // --- Look & feel -------------------------------------------------------

  Widget _lookAndFeel(BuildContext context) {
    final s = ref.watch(appearanceNotifierProvider);
    final n = ref.read(appearanceNotifierProvider.notifier);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SecTitle(title: 'Look & feel'),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HSlider(
                label: 'Accent hue',
                value: s.accentHue,
                min: 0,
                max: 359,
                step: 1,
                format: (v) => '${v.round()}°',
                onChanged: (v) => n.setAccentHue(v),
              ),
              HRow(
                title: const Text('Dark mode'),
                trailing: HToggle(
                  value: dark,
                  semanticLabel: 'Dark mode',
                  onChanged: (v) =>
                      n.setThemeMode(v ? ThemeMode.dark : ThemeMode.light),
                ),
              ),
              const SizedBox(height: 8),
              HSeg<HoomiCardStyle>(
                value: s.cardStyle,
                onChanged: n.setCardStyle,
                options: const [
                  HSegOption(value: HoomiCardStyle.glass, label: 'Glass'),
                  HSegOption(value: HoomiCardStyle.solid, label: 'Solid'),
                  HSegOption(value: HoomiCardStyle.outline, label: 'Outline'),
                ],
              ),
              const SizedBox(height: 10),
              HSeg<HoomiTextSize>(
                value: s.textSize,
                onChanged: n.setTextSize,
                options: const [
                  HSegOption(value: HoomiTextSize.standard, label: 'Standard'),
                  HSegOption(value: HoomiTextSize.large, label: 'Large'),
                  HSegOption(value: HoomiTextSize.xl, label: 'XL'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- Titles ------------------------------------------------------------

  List<Widget> _titles() => [
    const SecTitle(title: 'Titles', actionLabel: 'See all', onAction: null),
    const BigTitle(
      title: 'Kitchen',
      subtitle: '24 items · 3 low',
      leading: ModIcon(hue: 40, icon: Icons.kitchen_rounded, size: 48),
    ),
    const BigTitle(title: 'Plain big title'),
    HeroTitle(
      title: 'Espresso machine',
      subtitle: 'Kitchen · Counter',
      chips: [
        const HPill(label: 'Warranty', tone: HTone.ok),
        const HPill(label: 'Service due', tone: HTone.warn),
        HChip(label: 'Appliance', icon: Icons.bolt_rounded, onTap: _noop),
      ],
    ),
    SecTitle(title: 'Section with action', actionLabel: 'Add', onAction: _noop),
  ];

  // --- Cards & rows ------------------------------------------------------

  List<Widget> _cards(BuildContext context, HoomiGlass g) => [
    const SecTitle(title: 'Cards'),
    GlassCard(child: Text('Plain GlassCard', style: hText(context, 15))),
    const SizedBox(height: 12),
    GlassCard(
      tintHue: 150,
      child: Text(
        'Tinted card (hue 150, glass style only)',
        style: hText(context, 15),
      ),
    ),
    const SizedBox(height: 12),
    GlassCard(
      flat: true,
      child: Text('Flat card (no shadow)', style: hText(context, 15)),
    ),
    const SizedBox(height: 12),
    GlassCard(
      onTap: () => showHToast(context, 'Card tapped'),
      onLongPress: () => showHToast(context, 'Card long-pressed'),
      child: Text(
        'Tappable card (tap / long-press)',
        style: hText(context, 15),
      ),
    ),
    const SecTitle(title: 'GlassList + HRow'),
    GlassList(
      children: [
        HRow(
          leading: const ModIcon(hue: 210, icon: Icons.inventory_2_rounded),
          title: const Text('ModIcon leading + pill'),
          subtitle: const Text('Subtitle in inkSoft'),
          trailing: const HPill(label: 'New', tone: HTone.info),
        ),
        HRow(
          leading: const HThumb(icon: Icons.local_cafe_rounded, hue: 40),
          title: const Text('HThumb leading + toggle'),
          subtitle: const Text('Tap the switch'),
          trailing: HToggle(
            value: _rowToggle,
            semanticLabel: 'Row toggle',
            onChanged: (v) => setState(() => _rowToggle = v),
          ),
        ),
        HRow(
          leading: const HThumb(icon: Icons.chair_rounded, hue: 300),
          title: const Text(
            'A very long row title that should wrap onto a second line '
            'and then ellipsize instead of overflowing the row',
          ),
          subtitle: const Text('Tappable row with chevron'),
          trailing: Icon(Icons.chevron_right_rounded, color: g.inkMuted),
          onTap: () => showHToast(context, 'Row tapped'),
        ),
        const HRow(title: Text('Title only')),
      ],
    ),
  ];

  // --- Buttons -----------------------------------------------------------

  List<Widget> _buttons() {
    Widget kinds({required bool small}) => Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        HButton(
          icon: Icons.add_rounded,
          label: 'Primary',
          small: small,
          onPressed: _noop,
        ),
        HButton.tonal(label: 'Tonal', small: small, onPressed: _noop),
        HButton.glass(
          icon: Icons.share_rounded,
          label: 'Glass',
          small: small,
          onPressed: _noop,
        ),
        HButton.ghost(label: 'Ghost', small: small, onPressed: _noop),
        HButton.danger(
          icon: Icons.delete_rounded,
          label: 'Danger',
          small: small,
          onPressed: _noop,
        ),
      ],
    );
    return [
      const SecTitle(title: 'HButton'),
      kinds(small: false),
      const SizedBox(height: 12),
      kinds(small: true),
      const SizedBox(height: 12),
      HButton(label: 'Full width primary', full: true, onPressed: _noop),
      const SizedBox(height: 8),
      HButton.glass(
        icon: Icons.download_rounded,
        label: 'Full width glass',
        full: true,
        onPressed: _noop,
      ),
      const SizedBox(height: 12),
      const Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          HButton(label: 'Disabled primary'),
          HButton.tonal(label: 'Disabled tonal', small: true),
          HButton(icon: Icons.add_rounded),
        ],
      ),
      const SecTitle(title: 'HIconButton + HFab'),
      Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          HIconButton(
            icon: Icons.search_rounded,
            label: 'Search',
            onPressed: _noop,
          ),
          HIconButton(
            icon: Icons.notifications_rounded,
            label: 'Notifications (dot)',
            badge: true,
            onPressed: _noop,
          ),
          HIconButton(
            icon: Icons.mail_rounded,
            label: 'Inbox (3)',
            badgeCount: 3,
            onPressed: _noop,
          ),
          HIconButton(
            icon: Icons.mail_rounded,
            label: 'Inbox (120)',
            badgeCount: 120,
            onPressed: _noop,
          ),
          HIconButton(
            icon: Icons.add_rounded,
            label: 'Add (accent)',
            accent: true,
            onPressed: _noop,
          ),
          const HIconButton(icon: Icons.block_rounded, label: 'Disabled'),
        ],
      ),
      const SizedBox(height: 12),
      // Inline sample; as a real FAB it lifts itself over the bottom bar.
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: HFab(label: 'Add item', onPressed: _noop),
      ),
    ];
  }

  // --- Chips & pills -----------------------------------------------------

  List<Widget> _chipsAndPills() => [
    const SecTitle(title: 'HChip'),
    Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final (id, label, icon) in const [
          ('all', 'All', null),
          ('low', 'Low stock', Icons.warning_amber_rounded),
          ('exp', 'Expiring', Icons.schedule_rounded),
          ('fav', 'Favourites', Icons.star_rounded),
        ])
          HChip(
            label: label,
            icon: icon,
            selected: _chip == id,
            onTap: () => setState(() => _chip = id),
          ),
      ],
    ),
    const SecTitle(title: 'HPill'),
    const Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        HPill(label: 'OK', tone: HTone.ok, icon: Icons.check_rounded),
        HPill(label: 'Warn', tone: HTone.warn, icon: Icons.schedule_rounded),
        HPill(label: 'Danger', tone: HTone.danger),
        HPill(label: 'Info', tone: HTone.info, icon: Icons.info_rounded),
      ],
    ),
  ];

  // --- Inputs ------------------------------------------------------------

  List<Widget> _inputs() => [
    const SecTitle(title: 'Inputs'),
    const HField(hint: 'Search everything', icon: Icons.search_rounded),
    const SizedBox(height: 10),
    const HField(hint: 'No icon'),
    const SizedBox(height: 12),
    HSeg<String>(
      value: _seg,
      onChanged: (v) => setState(() => _seg = v),
      options: const [
        HSegOption(value: 'day', label: 'Day'),
        HSegOption(value: 'week', label: 'Week'),
        HSegOption(value: 'month', label: 'Month'),
      ],
    ),
    const SizedBox(height: 10),
    HSeg<String>(
      value: _iconSeg,
      onChanged: (v) => setState(() => _iconSeg = v),
      options: const [
        HSegOption(
          value: 'grid',
          icon: Icons.grid_view_rounded,
          tooltip: 'Grid view',
        ),
        HSegOption(
          value: 'list',
          icon: Icons.view_list_rounded,
          tooltip: 'List view',
        ),
        HSegOption(value: 'map', icon: Icons.map_rounded, label: 'Map'),
      ],
    ),
    const SizedBox(height: 10),
    GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HRow(
            title: const Text('HToggle'),
            trailing: HToggle(
              value: _toggle,
              semanticLabel: 'Sample toggle',
              onChanged: (v) => setState(() => _toggle = v),
            ),
          ),
          HSlider(
            label: 'HSlider',
            value: _slider,
            min: 0,
            max: 100,
            step: 5,
            format: (v) => '${v.round()} %',
            onChanged: (v) => setState(() => _slider = v),
          ),
          const SizedBox(height: 8),
          HStepper(
            value: _qty,
            min: 0,
            unit: 'pcs',
            onChanged: (v) => setState(() => _qty = v),
          ),
        ],
      ),
    ),
  ];

  // --- Icons & placeholders ----------------------------------------------

  List<Widget> _icons() => [
    const SecTitle(title: 'ModIcon · HThumb · HPlaceholder'),
    const Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ModIcon(hue: 25, icon: Icons.home_rounded, size: 30),
        ModIcon(hue: 90, icon: Icons.restaurant_rounded, size: 48),
        ModIcon(hue: 160, icon: Icons.eco_rounded, size: 52),
        ModIcon(hue: 260, icon: Icons.checkroom_rounded, size: 64),
        HThumb(icon: Icons.local_cafe_rounded, hue: 40, size: 40),
        HThumb(icon: Icons.chair_rounded, hue: 300),
        HThumb(icon: Icons.tv_rounded, hue: 210, size: 64),
      ],
    ),
    const SizedBox(height: 12),
    const HPlaceholder(label: 'photo · 4:3', height: 160),
  ];

  // --- Data --------------------------------------------------------------

  List<Widget> _data() => [
    const SecTitle(title: 'HBar · HRing · MiniBars'),
    const GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HBar(value: 0.4),
          SizedBox(height: 12),
          HBar(value: 0.9, hue: 150),
          SizedBox(height: 12),
          HBar(value: 1.2),
        ],
      ),
    ),
    const SizedBox(height: 12),
    Center(
      child: HRing(
        value: 0.68,
        child: Builder(
          builder: (context) =>
              Text('68 %', style: hText(context, 28, weight: FontWeight.w800)),
        ),
      ),
    ),
    const SizedBox(height: 12),
    const GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MiniBars(
            values: [3, 5, 2, 6, 4, 7],
            labels: ['M', 'T', 'W', 'T', 'F', 'S'],
            hue: 200,
          ),
          SizedBox(height: 16),
          MiniBars(
            values: [120, 98.5, 143, 110, 0, 160],
            labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
            hue: 40,
            height: 110,
            showValues: true,
          ),
        ],
      ),
    ),
  ];

  // --- Detail parts ------------------------------------------------------

  List<Widget> _detail(BuildContext context) {
    final hero = HeroBox(
      hue: 40,
      icon: Icons.coffee_maker_rounded,
      photoLabel: 'Add photo',
      onPhoto: () => showHToast(context, 'Photo tapped'),
    );
    return [
      const SecTitle(title: 'HeroBox'),
      hero,
      const SizedBox(height: 12),
      const HeroBox(hue: 200, icon: Icons.bed_rounded, height: 140),
      const SecTitle(title: 'HBanner'),
      HBanner(
        tone: HTone.ok,
        icon: Icons.verified_rounded,
        title: 'Under warranty',
        subtitle: 'Until 12 Mar 2027',
        margin: EdgeInsets.zero,
      ),
      HBanner(
        tone: HTone.warn,
        icon: Icons.schedule_rounded,
        title: 'Service due soon',
        subtitle: 'Descale in 5 days',
        actionLabel: 'Snooze',
        onAction: _noop,
      ),
      HBanner(
        tone: HTone.danger,
        icon: Icons.error_rounded,
        title: 'Expired',
        actionLabel: 'Renew',
        onAction: _noop,
      ),
      const HBanner(
        icon: Icons.info_rounded,
        title: 'Info banner without subtitle or action',
      ),
      const SecTitle(title: 'HActions'),
      HActions(
        actions: [
          HAction(label: 'Edit', icon: Icons.edit_rounded, onTap: _noop),
          HAction(
            label: 'Move',
            icon: Icons.drive_file_move_rounded,
            onTap: _noop,
          ),
          HAction(label: 'Share', icon: Icons.share_rounded, onTap: _noop),
          HAction(
            label: 'Print label',
            icon: Icons.print_rounded,
            onTap: _noop,
          ),
        ],
      ),
      const SecTitle(title: 'HFacts'),
      const HFacts(
        facts: [
          HFact(label: 'Price', value: '€249.00', icon: Icons.sell_rounded),
          HFact(
            label: 'Bought',
            value: '3 Feb 2025',
            icon: Icons.event_rounded,
          ),
          HFact(label: 'Serial', value: null, icon: Icons.tag_rounded),
          HFact(label: 'Brand', value: 'Sage', icon: Icons.factory_rounded),
          HFact(label: 'Odd one out', value: '', icon: Icons.help_rounded),
        ],
      ),
      const SecTitle(title: 'HHistory'),
      const HHistory(
        rows: [
          HHistoryRow(
            icon: Icons.build_rounded,
            title: 'Descaled',
            subtitle: '2 weeks ago',
            trailing: HPill(label: 'Done', tone: HTone.ok),
          ),
          HHistoryRow(icon: Icons.move_down_rounded, title: 'Moved to Kitchen'),
          HHistoryRow(
            icon: Icons.add_circle_rounded,
            title: 'Added',
            subtitle: '3 Feb 2025',
          ),
        ],
      ),
      const SecTitle(title: 'HSteps'),
      const HSteps(
        steps: [
          'Fill the tank with descaler and water.',
          'Run the descale programme; it takes about 20 minutes and the '
              'machine will pause halfway.',
          'Rinse twice with fresh water.',
        ],
      ),
      const SecTitle(title: 'DetailLayout (≥ 900 px: side by side)'),
      DetailLayout(
        hero: const HeroBox(hue: 120, icon: Icons.yard_rounded, height: 180),
        body: [
          const HeroTitle(
            title: 'Monstera',
            subtitle: 'Living room · Window',
            chips: [HPill(label: 'Water today', tone: HTone.warn)],
          ),
          const SecTitle(title: 'Facts'),
          const HFacts(
            facts: [
              HFact(
                label: 'Light',
                value: 'Bright',
                icon: Icons.wb_sunny_rounded,
              ),
              HFact(
                label: 'Water',
                value: 'Weekly',
                icon: Icons.water_drop_rounded,
              ),
            ],
          ),
        ],
      ),
    ];
  }

  // --- Overlays ----------------------------------------------------------

  List<Widget> _overlays(BuildContext context) => [
    const SecTitle(title: 'Sheets & toasts'),
    Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        HButton.glass(
          small: true,
          icon: Icons.vertical_align_top_rounded,
          label: 'Open sheet',
          onPressed: () => showGlassSheet<void>(
            context,
            title: 'Glass sheet',
            builder: (c) => _sheetBody(c),
          ),
        ),
        HButton.glass(
          small: true,
          icon: Icons.height_rounded,
          label: 'Open tall sheet',
          onPressed: () => showGlassSheet<void>(
            context,
            title: 'Tall glass sheet',
            tall: true,
            builder: (c) => _sheetBody(c),
          ),
        ),
        HButton.tonal(
          small: true,
          icon: Icons.check_circle_rounded,
          label: 'Show toast',
          onPressed: () => showHToast(context, 'Saved to Kitchen'),
        ),
      ],
    ),
  ];

  Widget _sheetBody(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    children: [
      const HField(hint: 'Name', icon: Icons.edit_rounded),
      const SizedBox(height: 12),
      GlassList(
        children: [
          for (final (i, label) in const [
            'Kitchen',
            'Garage',
            'Office',
          ].indexed)
            HRow(
              leading: HThumb(icon: Icons.room_rounded, hue: 40.0 + i * 90),
              title: Text(label),
            ),
        ],
      ),
      const SizedBox(height: 16),
      HButton(
        label: 'Close sheet',
        full: true,
        onPressed: () => Navigator.of(context).pop(),
      ),
    ],
  );
}

class _GalleryTopBar extends StatelessWidget implements PreferredSizeWidget {
  const _GalleryTopBar({required this.children});

  final List<Widget> children;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final desk = MediaQuery.sizeOf(context).width >= 900;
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
