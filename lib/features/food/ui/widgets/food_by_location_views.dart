part of '../food_by_location_screen.dart';

Widget _locationListSliver(
  List<_LocationBucket> buckets,
  ValueChanged<_LocationBucket> onOpen,
) {
  return SliverList.separated(
    itemCount: buckets.length,
    separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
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
      mainAxisSpacing: HoomiSpacing.md,
      crossAxisSpacing: HoomiSpacing.md,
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final numberFormat = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toString(),
    );

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth),
            child: DataTable(
              showCheckboxColumn: false,
              horizontalMargin: HoomiSpacing.md,
              columnSpacing: HoomiSpacing.lg,
              headingRowColor: WidgetStatePropertyAll(colors.surfaceAlt),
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
                            const SizedBox(width: HoomiSpacing.sm),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 420),
                              child: Text(
                                bucket.displayName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final count = l10n.foodByLocationItemCount(bucket.count);

    final title = Text(
      bucket.displayName,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
    );
    final subtitle = Text(
      count,
      style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
    );
    // Mirrors itself in RTL.
    final chevron = Icon(Icons.chevron_right, color: colors.inkMuted);

    return _LocationCardShell(
      semanticsLabel: '${bucket.displayName}, $count',
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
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
                  const SizedBox(height: HoomiSpacing.sm),
                  title,
                  const SizedBox(height: HoomiSpacing.xs),
                  subtitle,
                ],
              );
            }
            return Row(
              children: [
                _LocationIcon(bucket: bucket),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      title,
                      const SizedBox(height: HoomiSpacing.xs),
                      subtitle,
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final count = l10n.foodByLocationItemCount(bucket.count);

    return _LocationCardShell(
      semanticsLabel: '${bucket.displayName}, $count',
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _LocationIcon(bucket: bucket),
                const Spacer(),
                Icon(Icons.arrow_forward, color: colors.inkMuted),
              ],
            ),
            const Spacer(),
            Text(
              bucket.displayName,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                height: 1.15,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              count,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            ),
          ],
        ),
      ),
    );
  }
}

/// Outlined, tappable card shared by list tiles and grid cards.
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Semantics(
      button: true,
      label: semanticsLabel,
      excludeSemantics: true,
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          side: BorderSide(color: colors.hairlineSoft),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(onTap: onTap, child: child),
      ),
    );
  }
}

class _LocationIcon extends StatelessWidget {
  const _LocationIcon({required this.bucket, this.compact = false});

  final _LocationBucket bucket;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final size = compact ? 36.0 : 52.0;
    final tone = bucket.hasLocation ? colors.accent : colors.warning;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(
          compact ? HoomiSpacing.radiusXs : HoomiSpacing.radiusMd,
        ),
      ),
      alignment: Alignment.center,
      child: Icon(
        bucket.hasLocation ? Icons.place_outlined : Icons.location_off_outlined,
        size: compact ? 20 : 26,
        color: tone,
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
