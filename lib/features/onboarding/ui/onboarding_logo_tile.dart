import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/hoomi_mark.dart';

/// The Hoomi logo on a glass tile (welcome step 132 px, `hoomi-screens2.jsx:
/// 372`; splash). Decorative: the screen's text names the app.
class OnboardingLogoTile extends StatelessWidget {
  const OnboardingLogoTile({super.key, this.size = 132});

  final double size;

  @override
  Widget build(BuildContext context) {
    final logo = size * 100 / 132;
    final dpr = MediaQuery.maybeDevicePixelRatioOf(context) ?? 1;
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: GlassCard(
          radius: size * 40 / 132,
          padding: EdgeInsets.zero,
          child: Center(
            child: Image.asset(
              HoomiMark.asset,
              width: logo,
              height: logo,
              fit: BoxFit.contain,
              cacheWidth: (logo * dpr).ceil(),
              filterQuality: FilterQuality.medium,
              errorBuilder: (context, _, _) => Icon(
                Icons.home_rounded,
                size: logo * 0.6,
                color: context.glass.accent,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
