part of '../food_by_location_screen.dart';

Widget _locationListSliver(
  List<_LocationBucket> buckets,
  ValueChanged<_LocationBucket> onOpen,
) {
  return SliverList.separated(
    itemCount: buckets.length,
    separatorBuilder: (_, _) => const SizedBox(height: 10),
    itemBuilder: (context, index) => _LocationListTile(
      bucket: buckets[index],
      onTap: () => onOpen(buckets[index]),
    ),
  );
}

Widget _locationGridSliver(
  BuildContext context,
  List<_LocationBucket> buckets,
  ValueChanged<_LocationBucket> onOpen,
) {
  // Card height grows with the text scale (two-line title + count).
  final textScale = MediaQuery.textScalerOf(context).scale(1);
  return SliverGrid(
    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: 340,
      mainAxisExtent: 176 + (textScale - 1).clamp(0, 2) * 96,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
    ),
    delegate: SliverChildBuilderDelegate(
      (context, index) => _LocationGridCard(
        bucket: buckets[index],
        onTap: () => onOpen(buckets[index]),
      ),
      childCount: buckets.length,
    ),
  );
}

class _LocationTable extends StatelessWidget {
  const _LocationTable({required this.buckets, required this.onOpen});

  final List<_LocationBucket> buckets;
  final ValueChanged<_LocationBucket> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final numberFormat = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    );

    return GlassCard(
      padding: EdgeInsets.zero,
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth),
            child: DataTable(
              showCheckboxColumn: false,
              horizontalMargin: 16,
              columnSpacing: 24,
              headingRowColor: WidgetStatePropertyAll(g.field),
              headingTextStyle: hText(
                context,
                13.5,
                weight: FontWeight.w700,
                color: g.inkSoft,
              ),
              dataTextStyle: hText(context, 14, color: g.ink),
              columns: [
                DataColumn(label: Text(l10n.location)),
                DataColumn(
                  numeric: true,
                  label: Text(l10n.foodByLocationItemsHeader),
                ),
              ],
              rows: [
                for (final bucket in buckets)
                  DataRow(
                    onSelectChanged: (_) => onOpen(bucket),
                    cells: [
                      DataCell(
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _LocationIcon(bucket: bucket, compact: true),
                            const SizedBox(width: 8),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 420),
                              child: Text(
                                bucket.displayName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: hText(
                                  context,
                                  14,
                                  weight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      DataCell(Text(numberFormat.format(bucket.count))),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LocationListTile extends StatelessWidget {
  const _LocationListTile({required this.bucket, required this.onTap});

  final _LocationBucket bucket;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final count = l10n.foodByLocationItemCount(bucket.count);

    final title = Text(
      bucket.displayName,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: hText(context, 16, weight: FontWeight.w700),
    );
    final subtitle = Text(count, style: hText(context, 14, color: g.inkSoft));
    // Mirrors itself in RTL.
    final chevron = Icon(Icons.chevron_right_rounded, color: g.inkMuted);

    return _LocationCardShell(
      semanticsLabel: '${bucket.displayName}, $count',
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // At phone width + large text a side-by-side row leaves the
            // name ~140dp; stack the icon above the text instead.
            final textScale = MediaQuery.textScalerOf(context).scale(1);
            if (constraints.maxWidth < 200 * textScale) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _LocationIcon(bucket: bucket, compact: true),
                      const Spacer(),
                      chevron,
                    ],
                  ),
                  const SizedBox(height: 8),
                  title,
                  const SizedBox(height: 4),
                  subtitle,
                ],
              );
            }
            return Row(
              children: [
                _LocationIcon(bucket: bucket),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [title, const SizedBox(height: 4), subtitle],
                  ),
                ),
                const SizedBox(width: 8),
                chevron,
              ],
            );
          },
        ),
      ),
    );
  }
}

class _LocationGridCard extends StatelessWidget {
  const _LocationGridCard({required this.bucket, required this.onTap});

  final _LocationBucket bucket;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final count = l10n.foodByLocationItemCount(bucket.count);

    return _LocationCardShell(
      semanticsLabel: '${bucket.displayName}, $count',
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _LocationIcon(bucket: bucket),
                const Spacer(),
                Icon(Icons.arrow_forward_rounded, color: g.inkMuted),
              ],
            ),
            const Spacer(),
            Text(
              bucket.displayName,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 20, weight: FontWeight.w800, height: 1.15),
            ),
            const SizedBox(height: 4),
            Text(
              count,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 14, color: g.inkSoft),
            ),
          ],
        ),
      ),
    );
  }
}

/// Glass tappable card shared by list tiles and grid cards.
class _LocationCardShell extends StatelessWidget {
  const _LocationCardShell({
    required this.semanticsLabel,
    required this.onTap,
    required this.child,
  });

  final String semanticsLabel;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticsLabel,
      excludeSemantics: true,
      onTap: onTap,
      child: GlassCard(padding: EdgeInsets.zero, onTap: onTap, child: child),
    );
  }
}

class _LocationIcon extends StatelessWidget {
  const _LocationIcon({required this.bucket, this.compact = false});

  final _LocationBucket bucket;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final size = compact ? 36.0 : 52.0;
    final tone = bucket.hasLocation ? g.modTone(HoomiModule.food.hue) : g.warn;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tone.bg,
        borderRadius: BorderRadius.circular(compact ? 10 : 15),
      ),
      alignment: Alignment.center,
      child: Icon(
        bucket.hasLocation ? Icons.place_rounded : Icons.location_off_rounded,
        size: compact ? 20 : 26,
        color: tone.fg,
      ),
    );
  }
}

class _LocationBucket {
  const _LocationBucket({
    required this.locationId,
    required this.locationName,
    required this.count,
    required this.noLocationLabel,
  });

  final String? locationId;
  final String locationName;
  final int count;
  final String noLocationLabel;

  bool get hasLocation =>
      locationId != null &&
      locationId!.trim().isNotEmpty &&
      locationName.trim().isNotEmpty;

  String get displayName => hasLocation ? locationName.trim() : noLocationLabel;
}
