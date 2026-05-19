import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../data/onboarding_notifier.dart';

// ---------------------------------------------------------------------------
// Section 1 — Step data model
// ---------------------------------------------------------------------------

class _OnboardStep {
  const _OnboardStep({required this.title, required this.body});

  final String title;
  final String body;
}

const _steps = [
  _OnboardStep(
    title: 'Bring your home indoors',
    body:
        'Catalog every item, scan a barcode, snap a photo. Your couch will thank you.',
  ),
  _OnboardStep(
    title: 'Pick what you\'ll track',
    body:
        'Hoomi is modular. Toggle Pantry, Recipes, 3D Printing — turn off what you don\'t need.',
  ),
  _OnboardStep(
    title: 'Stays on your hardware',
    body:
        'Self-host on a Pi, NAS, or homelab. Nothing leaves the house unless you say so.',
  ),
];

// ---------------------------------------------------------------------------
// Section 2 — Art placeholder widgets
// ---------------------------------------------------------------------------

/// Step 0 art: accentSoft container with 3 rotated mini-cards (stack).
class _OnboardArtA extends StatelessWidget {
  const _OnboardArtA({required this.colors});

  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 240,
        height: 240,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background container
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.accentSoft,
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
            ),
            // Card 0 — rotated left, shifted left+down
            Positioned(
              left: 30,
              top: 81,
              child: Transform.rotate(
                angle: -0.15,
                child: _MiniCard(colors: colors),
              ),
            ),
            // Card 1 — no rotation, centered
            Positioned(
              left: 55,
              top: 81,
              child: Transform.rotate(
                angle: 0.0,
                child: _MiniCard(colors: colors),
              ),
            ),
            // Card 2 — rotated right, shifted right+up
            Positioned(
              left: 80,
              top: 61,
              child: Transform.rotate(
                angle: 0.15,
                child: _MiniCard(colors: colors),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Mini-card used inside OnboardArtA.
class _MiniCard extends StatelessWidget {
  const _MiniCard({required this.colors});

  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      height: 78,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.hairlineSoft, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: colors.accentSoft,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: colors.inkMuted.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  height: 8,
                  width: 60,
                  decoration: BoxDecoration(
                    color: colors.inkMuted.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(4),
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

/// Step 1 art: 2-column grid of 6 module tiles.
class _OnboardArtB extends StatelessWidget {
  const _OnboardArtB({required this.colors});

  final HoomiColors colors;

  static const _moduleLabels = [
    'Pantry',
    'Recipes',
    '3D Print',
    'Garage',
    'Library',
    'Garden',
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 260,
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: HoomiSpacing.sm,
          crossAxisSpacing: HoomiSpacing.sm,
          childAspectRatio: 1.6,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: List.generate(_moduleLabels.length, (i) {
            final isOn = i < 2; // First 2 tiles are "on-state"
            return Container(
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isOn ? colors.accent : colors.hairline,
                  width: isOn ? 1.5 : 1.0,
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: colors.accentSoft,
                        borderRadius: BorderRadius.circular(HoomiSpacing.sm),
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      _moduleLabels[i],
                      style: TextStyle(
                        fontSize: 10,
                        color: colors.inkMuted,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

/// Step 2 art: circle avatar + rounded rect + 4 badge chips.
class _OnboardArtC extends StatelessWidget {
  const _OnboardArtC({required this.colors});

  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 240,
        height: 240,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background circle
            CircleAvatar(radius: 100, backgroundColor: colors.accentSoft),
            // Center content card
            Container(
              width: 110,
              height: 70,
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Accent bar
                  Container(
                    height: 4,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: colors.accent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  // Hairline bar 1
                  Container(
                    height: 4,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: colors.hairline,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  // Hairline bar 2
                  Container(
                    height: 4,
                    width: 70,
                    decoration: BoxDecoration(
                      color: colors.hairline,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
            // Badge chips orbiting the center
            // Top chip
            Positioned(
              top: 10,
              left: 80,
              child: _BadgeChip(label: 'Local', colors: colors),
            ),
            // Right chip
            Positioned(
              right: 10,
              top: 100,
              child: _BadgeChip(label: 'Pi', colors: colors),
            ),
            // Bottom chip
            Positioned(
              bottom: 10,
              left: 80,
              child: _BadgeChip(label: 'NAS', colors: colors),
            ),
            // Left chip
            Positioned(
              left: 10,
              top: 100,
              child: _BadgeChip(label: 'Home', colors: colors),
            ),
          ],
        ),
      ),
    );
  }
}

/// Badge chip used in OnboardArtC.
class _BadgeChip extends StatelessWidget {
  const _BadgeChip({required this.label, required this.colors});

  final String label;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.hairlineSoft, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: colors.ink,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Section 3 & 4 — OnboardingScreen ConsumerStatefulWidget + build()
// ---------------------------------------------------------------------------

/// 3-step onboarding carousel screen.
///
/// Implements SCR-02. Calls [OnboardingNotifier.complete] on skip or final
/// step — the GoRouter redirect then navigates to /login. No context.go()
/// is used; all navigation is handled by the router.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;
  static const _total = 3;

  void _goNext() {
    if (_page < _total - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _complete();
    }
  }

  void _goPrev() => _controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );

  /// Marks onboarding complete. Router redirect fires automatically — no
  /// context.go() call needed.
  void _complete() => ref.read(firstRunProvider.notifier).complete();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final step = _steps[_page];

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: colors.bg,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ------ Top bar ------
              Padding(
                padding: const EdgeInsets.only(
                  top: 12,
                  left: HoomiSpacing.md,
                  right: HoomiSpacing.md,
                ),
                child: Row(
                  children: [
                    // HoomiMark tile — 32×32dp
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: colors.accentSoft,
                        borderRadius: BorderRadius.circular(HoomiSpacing.sm),
                      ),
                      child: Icon(
                        Icons.home_outlined,
                        size: 18,
                        color: colors.accent,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: _complete,
                      style: TextButton.styleFrom(
                        foregroundColor: colors.inkMuted,
                      ),
                      child: const Text('Skip setup'),
                    ),
                  ],
                ),
              ),

              // ------ Art zone (Expanded) ------
              Expanded(
                child: PageView(
                  controller: _controller,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (i) => setState(() => _page = i),
                  children: [
                    _OnboardArtA(colors: colors),
                    _OnboardArtB(colors: colors),
                    _OnboardArtC(colors: colors),
                  ],
                ),
              ),

              // ------ Text block ------
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.lg,
                ),
                child: Column(
                  children: [
                    Text(
                      step.title,
                      style: theme.textTheme.displayLarge?.copyWith(
                        color: colors.ink,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Text(
                      step.body,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colors.inkSoft,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              // ------ Page indicator row ------
              Padding(
                padding: const EdgeInsets.only(
                  top: HoomiSpacing.md,
                  left: HoomiSpacing.md,
                  right: HoomiSpacing.md,
                ),
                child: Row(
                  children: [
                    for (int i = 0; i < _total; i++) ...[
                      if (i > 0) const SizedBox(width: HoomiSpacing.xs),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeInOut,
                        width: i == _page ? 24.0 : 8.0,
                        height: 8,
                        decoration: BoxDecoration(
                          color: i == _page ? colors.accent : colors.hairline,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                    const Spacer(),
                  ],
                ),
              ),

              // ------ Action row ------
              Padding(
                padding: const EdgeInsets.only(
                  top: HoomiSpacing.md,
                  left: HoomiSpacing.md,
                  right: HoomiSpacing.md,
                  bottom: HoomiSpacing.md,
                ),
                child: Row(
                  children: [
                    if (_page > 0) ...[
                      OutlinedButton(
                        onPressed: _goPrev,
                        child: const Text('Go back'),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                    ],
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _goNext,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colors.accent,
                          foregroundColor: colors.accentInk,
                        ),
                        child: Text(
                          _page < _total - 1 ? 'Continue' : 'Set up home',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
