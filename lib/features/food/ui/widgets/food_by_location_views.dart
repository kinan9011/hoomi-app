part of '../food_by_location_screen.dart';

class _LocationListView extends StatelessWidget {
  const _LocationListView({
    super.key,
    required this.buckets,
    required this.onRefresh,
    required this.onOpen,
  });

  final List<_LocationBucket> buckets;
  final RefreshCallback onRefresh;
  final ValueChanged<_LocationBucket> onOpen;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(HoomiSpacing.md),
        itemCount: buckets.length,
        separatorBuilder: (_, __) => const SizedBox(height: HoomiSpacing.sm),
        itemBuilder: (context, index) => Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: _LocationListTile(
              bucket: buckets[index],
              onTap: () => onOpen(buckets[index]),
            ),
          ),
        ),
      ),
    );
  }
}

class _LocationGridView extends StatelessWidget {
  const _LocationGridView({
    super.key,
    required this.buckets,
    required this.onRefresh,
    required this.onOpen,
  });

  final List<_LocationBucket> buckets;
  final RefreshCallback onRefresh;
  final ValueChanged<_LocationBucket> onOpen;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1440),
          child: GridView.builder(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(HoomiSpacing.md),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 340,
              mainAxisExtent: 176,
              mainAxisSpacing: HoomiSpacing.md,
              crossAxisSpacing: HoomiSpacing.md,
            ),
            itemCount: buckets.length,
            itemBuilder: (context, index) => _LocationGridCard(
              bucket: buckets[index],
              onTap: () => onOpen(buckets[index]),
            ),
          ),
        ),
      ),
    );
  }
}

class _LocationTableView extends StatelessWidget {
  const _LocationTableView({
    super.key,
    required this.buckets,
    required this.onRefresh,
    required this.onOpen,
  });

  final List<_LocationBucket> buckets;
  final RefreshCallback onRefresh;
  final ValueChanged<_LocationBucket> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final numberFormat = NumberFormat.decimalPattern(locale);

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(HoomiSpacing.md),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Card(
                elevation: 0,
                margin: EdgeInsets.zero,
                clipBehavior: Clip.antiAlias,
                color: colors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                  side: BorderSide(color: colors.hairlineSoft),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    showCheckboxColumn: false,
                    headingRowColor: WidgetStatePropertyAll(colors.surfaceAlt),
                    columns: [
                      DataColumn(label: Text(l10n.location)),
                      DataColumn(
                        numeric: true,
                        label: Text(l10n.foodByLocationItemsHeader),
                      ),
                      DataColumn(label: Text(l10n.actions)),
                    ],
                    rows: [
                      for (final bucket in buckets)
                        DataRow(
                          onSelectChanged: (_) => onOpen(bucket),
                          cells: [
                            DataCell(
                              Row(
                                children: [
                                  _LocationIcon(bucket: bucket, compact: true),
                                  const SizedBox(width: HoomiSpacing.sm),
                                  ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      minWidth: 180,
                                      maxWidth: 420,
                                    ),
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
                            DataCell(
                              IconButton(
                                onPressed: () => onOpen(bucket),
                                tooltip: l10n.foodByLocationOpen,
                                icon: const Icon(Icons.arrow_forward_outlined),
                              ),
                            ),
                          ],
                        ),
                    ],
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

class _LocationListTile extends StatelessWidget {
  const _LocationListTile({required this.bucket, required this.onTap});

  final _LocationBucket bucket;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Semantics(
      button: true,
      label:
          '${bucket.displayName}, ${l10n.foodByLocationItemCount(bucket.count)}',
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          side: BorderSide(color: colors.hairlineSoft),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Row(
              children: [
                _LocationIcon(bucket: bucket),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bucket.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        l10n.foodByLocationItemCount(bucket.count),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Icon(Icons.chevron_right, color: colors.inkMuted),
              ],
            ),
          ),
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

    return Semantics(
      button: true,
      label:
          '${bucket.displayName}, ${l10n.foodByLocationItemCount(bucket.count)}',
      child: Card(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          side: BorderSide(color: colors.hairlineSoft),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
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
                    Icon(Icons.arrow_outward_rounded, color: colors.inkMuted),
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
                  l10n.foodByLocationItemCount(bucket.count),
                  style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
                ),
              ],
            ),
          ),
        ),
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

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bucket.hasLocation
            ? colors.accent.withValues(alpha: 0.12)
            : colors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(
          compact ? HoomiSpacing.radiusXs : HoomiSpacing.radiusMd,
        ),
      ),
      alignment: Alignment.center,
      child: Icon(
        bucket.hasLocation
            ? Icons.place_outlined
            : Icons.location_off_outlined,
        size: compact ? 20 : 26,
        color: bucket.hasLocation ? colors.accent : colors.warning,
      ),
    );
  }
}

class _RefreshableState extends StatelessWidget {
  const _RefreshableState({
    super.key,
    required this.onRefresh,
    required this.icon,
    required this.title,
    this.body,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
  });

  final RefreshCallback onRefresh;
  final IconData icon;
  final String title;
  final String? body;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        children: [
          SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.42,
            child: _ScreenState(
              icon: icon,
              title: title,
              body: body,
              actionLabel: actionLabel,
              actionIcon: actionIcon,
              onAction: onAction,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScreenState extends StatelessWidget {
  const _ScreenState({
    required this.icon,
    required this.title,
    this.body,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
    this.loading = false,
  });

  final IconData icon;
  final String title;
  final String? body;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (loading)
                const CircularProgressIndicator()
              else
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: colors.surfaceAlt,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Icon(icon, size: 34, color: colors.inkMuted),
                ),
              const SizedBox(height: HoomiSpacing.lg),
              Text(
                title,
                textAlign: TextAlign.center,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (body != null) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  body!,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
                ),
              ],
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: HoomiSpacing.lg),
                FilledButton.icon(
                  onPressed: onAction,
                  icon: Icon(actionIcon ?? Icons.refresh_outlined),
                  label: Text(actionLabel!),
                ),
              ],
            ],
          ),
        ),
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

  String get displayName =>
      hasLocation ? locationName.trim() : noLocationLabel;
}
