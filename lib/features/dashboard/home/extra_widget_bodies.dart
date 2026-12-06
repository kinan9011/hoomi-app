// Bodies of the extra Home widgets: focused per-module widgets beyond the
// one-per-module blocks, most with an inline action (check off, mark done,
// log the outfit). A `part` of widget_bodies.dart so they share its frame
// helpers (`_fit`, `_Big`, `_whenAsync`, ...) without exporting them.

part of 'widget_bodies.dart';

/// Body of the extra widget [id] (see `kHomeExtraWidgetIds`).
class ExtraHomeBody extends StatelessWidget {
  const ExtraHomeBody({super.key, required this.id, required this.size});

  final String id;
  final HomeBlockSize size;

  @override
  Widget build(BuildContext context) {
    final wide = size == HomeBlockSize.wide;
    return switch (id) {
      'subscriptionTracker.upcoming' => _SubsUpcomingBody(wide: wide),
      'subscriptionTracker.byCategory' => _SubsCategoryBody(wide: wide),
      'shopping.checklist' => _ShoppingChecklistBody(wide: wide),
      'wardrobe.outfit' => _OutfitBody(wide: wide),
      'calendar.agenda' => _AgendaBody(wide: wide),
      'calendar.month' => const _MonthBody(),
      'maintenance.due' => _DueBody(wide: wide),
      'food.expiring' => _UseSoonBody(wide: wide),
      'recipes.cookNow' => _CookNowBody(wide: wide),
      'expenses.wallets' => _WalletsBody(wide: wide),
      'utilities.meters' => _MetersBody(wide: wide),
      'quickActions' => _QuickActionsBody(wide: wide),
      _ => const SizedBox.shrink(),
    };
  }
}

// ─── Shared pieces ────────────────────────────────────────────────────────────

/// A round 44 px row action. Taps are ignored while the previous one is
/// still running; a failure toasts instead of throwing.
class _RowAction extends StatefulWidget {
  const _RowAction({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;

  /// Tooltip + screen-reader label ("Mark Milk as used").
  final String label;
  final Future<void> Function() onPressed;

  @override
  State<_RowAction> createState() => _RowActionState();
}

class _RowActionState extends State<_RowAction> {
  bool _busy = false;

  Future<void> _tap() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await widget.onPressed();
    } catch (_) {
      if (mounted) {
        showHToast(
          context,
          AppLocalizations.of(context)!.homeExtraActionFailed,
          icon: Icons.error_outline_rounded,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Tooltip(
      message: widget.label,
      excludeFromSemantics: true,
      child: Semantics(
        button: true,
        label: widget.label,
        excludeSemantics: true,
        onTap: _tap,
        child: Pressable(
          onTap: _tap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: 44,
            child: Center(
              child: Opacity(
                opacity: _busy ? 0.4 : 1,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: g.hair,
                  ),
                  child: Icon(widget.icon, size: 19, color: g.accentText),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A small glass button that ignores taps while its action runs.
class _AsyncButton extends StatefulWidget {
  const _AsyncButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final Future<void> Function()? onPressed;

  @override
  State<_AsyncButton> createState() => _AsyncButtonState();
}

class _AsyncButtonState extends State<_AsyncButton> {
  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final action = widget.onPressed;
    return HButton.tonal(
      small: true,
      icon: widget.icon,
      label: widget.label,
      onPressed: action == null || _busy
          ? null
          : () async {
              setState(() => _busy = true);
              try {
                await action();
              } finally {
                if (mounted) setState(() => _busy = false);
              }
            },
    );
  }
}

/// A small body: a figure and caption over one line of the first entry with
/// its inline [action].
class _SmallAction extends StatelessWidget {
  const _SmallAction({
    required this.figure,
    required this.caption,
    this.rowText,
    this.action,
  });

  final String figure;
  final String caption;
  final String? rowText;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return _fit(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _Big(figure, caption, wide: false),
          if (rowText != null) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    rowText!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 13.5, weight: FontWeight.w700),
                  ),
                ),
                ?action,
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// A wide body's list rows (the Today list's look), [homeListCap] of them.
Widget _rows(BuildContext context, List<Widget Function(bool divider)> rows) =>
    _fit(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (i, row) in rows.take(homeListCap(context, 3)).indexed)
            row(i > 0),
        ],
      ),
    );

Widget _chevron(BuildContext context) =>
    Icon(Icons.chevron_right_rounded, color: context.glass.inkMuted);

Widget _trailingText(BuildContext context, String text, {Color? color}) =>
    ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 110),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: hText(context, 14, weight: FontWeight.w800, color: color),
      ),
    );

String _dueLabel(AppLocalizations l10n, int days) => switch (days) {
  < 0 => l10n.dashboardMaintenanceStatusOverdue,
  0 => l10n.dashboardUpcomingToday,
  1 => l10n.dashboardUpcomingTomorrow,
  final d => l10n.homeDays(d),
};

// ─── Subscriptions ────────────────────────────────────────────────────────────

class _SubsUpcomingBody extends ConsumerWidget {
  const _SubsUpcomingBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenAsync(
      ref.watch(subscriptionTrackerRootListProvider),
      onRetry: () => ref.invalidate(subscriptionTrackerRootListProvider),
      (subs) {
        final live = [
          for (final s in subs)
            if (!s.isPaused) s,
        ];
        if (live.isEmpty) {
          return _fit(
            _Big(
              l10n.homeWidgetNothingSoon,
              l10n.homeExtraNoRenewals,
              wide: wide,
            ),
          );
        }
        String price(TrackedSubscriptionOut s) =>
            formatSubscriptionMoney(context, s.amount, s.currency);
        if (!wide) {
          final s = live.first;
          return _fit(
            _Big(
              _dayLabel(context, s.nextBilling),
              '${s.name} · ${price(s)}',
              wide: false,
            ),
          );
        }
        return _rows(context, [
          for (final s in live)
            (divider) => HRow(
              divider: divider,
              leading: ModIcon.module(
                HoomiModule.subscriptionTracker,
                size: 34,
              ),
              title: Text(s.name, maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text(_dayLabel(context, s.nextBilling)),
              trailing: _trailingText(context, price(s)),
              onTap: () =>
                  context.push(Routes.subscriptionTrackerDetail_(id: s.id)),
            ),
        ]);
      },
    );
  }
}

class _SubsCategoryBody extends ConsumerWidget {
  const _SubsCategoryBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return _whenAsync(
      ref.watch(subscriptionTrackerStatsProvider),
      onRetry: () => ref.invalidate(subscriptionTrackerStatsProvider),
      (stats) {
        final currency = stats.primaryCurrency?.toUpperCase();
        // The primary currency only: totals of different currencies don't add.
        final cats = [
          for (final c in stats.byCategory)
            if (currency == null ||
                c.currency.isEmpty ||
                c.currency.toUpperCase() == currency)
              c,
        ]..sort((a, b) => b.monthlyTotal.compareTo(a.monthlyTotal));
        if (cats.isEmpty || cats.first.monthlyTotal <= 0) {
          return _fit(
            _Big(
              l10n.homeWidgetNothingSoon,
              l10n.homeExtraNoRenewals,
              wide: wide,
            ),
          );
        }
        final top = cats.first.monthlyTotal;
        String money(CategoryTotal c) => currency == null
            ? formatSubscriptionNumber(context, c.monthlyTotal)
            : formatSubscriptionMoney(context, c.monthlyTotal, currency);
        return _fit(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (i, c) in cats.take(homeListCap(context, 3)).indexed)
                Padding(
                  padding: EdgeInsets.only(top: i == 0 ? 0 : 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              c.category,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: hText(
                                context,
                                13.5,
                                weight: FontWeight.w700,
                                color: g.inkSoft,
                              ),
                            ),
                          ),
                          _trailingText(context, money(c)),
                        ],
                      ),
                      const SizedBox(height: 5),
                      HBar(
                        value: c.monthlyTotal / top,
                        hue: HoomiModule.subscriptionTracker.hue,
                        height: 8,
                        semanticLabel: c.category,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ─── Shopping ─────────────────────────────────────────────────────────────────

class _ShoppingChecklistBody extends ConsumerWidget {
  const _ShoppingChecklistBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final lists = ref.watch(shoppingListsControllerProvider);
    final list = lists.items
        .where((l) => l.status == ShoppingListStatus.active && !l.isTemplate)
        .firstOrNull;
    if (list == null) {
      return switch (lists.status) {
        ShoppingListsStatus.initial ||
        ShoppingListsStatus.loading => const _Loading(),
        ShoppingListsStatus.failure => _Error(
          onRetry: () =>
              ref.read(shoppingListsControllerProvider.notifier).retry(),
        ),
        _ => _fit(
          _Big(
            l10n.homeWidgetOpen,
            l10n.dashboardNoActiveShoppingList,
            wide: wide,
          ),
        ),
      };
    }
    final provider = shoppingDetailControllerProvider(list.id);
    final detail = ref.watch(provider);
    if (detail.items.isEmpty) {
      if (detail.status == ShoppingDetailStatus.failure) {
        return _Error(onRetry: () => ref.invalidate(provider));
      }
      if (detail.status != ShoppingDetailStatus.loaded) {
        return const _Loading();
      }
    }
    final open = [
      for (final i in detail.items)
        if (!i.checked) i,
    ];
    if (open.isEmpty) {
      return _fit(
        _Big(
          l10n.homeTodayAllDone,
          l10n.homeExtraShoppingAllBought,
          wide: wide,
        ),
      );
    }
    Future<void> check(ShoppingItemOut i) async {
      final ok = await ref
          .read(provider.notifier)
          .toggleItemChecked(i.id, ShoppingItemStatus.checked);
      if (!ok) throw StateError('check failed');
    }

    _RowAction action(ShoppingItemOut i) => _RowAction(
      icon: Icons.check_rounded,
      label: l10n.homeExtraCheckOff(i.name),
      onPressed: () => check(i),
    );
    if (!wide) {
      return _SmallAction(
        figure: _count(context, open.length),
        caption: l10n.homeShoppingLeft(open.length),
        rowText: open.first.name,
        action: action(open.first),
      );
    }
    return _rows(context, [
      for (final i in open)
        (divider) => HRow(
          divider: divider,
          title: Text(i.name, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: i.quantity > 1
              ? Text('${i.quantity} ${i.unit}'.trim())
              : null,
          trailing: action(i),
        ),
    ]);
  }
}

// ─── Wardrobe ─────────────────────────────────────────────────────────────────

class _OutfitBody extends ConsumerWidget {
  const _OutfitBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final covers =
        ref.watch(wardrobeItemCoversProvider).valueOrNull ?? const {};
    final canManage = ref.watch(
      wardrobeCapabilitiesProvider.select((c) => c.canManageItems),
    );
    return _whenAsync(
      ref.watch(wardrobeHomeTodayProvider),
      onRetry: () => ref.invalidate(wardrobeHomeTodayProvider),
      (today) {
        final outfit = today.items.take(kWardrobeOutfitSize).toList();
        if (outfit.isEmpty) {
          return _fit(
            _Big(l10n.homeWidgetOpen, l10n.homeExtraOutfitEmpty, wide: wide),
          );
        }
        final worn = outfit.every((i) => i.isWornToday);
        final button = worn
            ? HPill(
                label: l10n.homeExtraOutfitWorn,
                tone: HTone.ok,
                icon: Icons.check_circle_rounded,
              )
            : _AsyncButton(
                icon: Icons.checkroom_rounded,
                label: l10n.wardrobeHomeWearThis,
                onPressed: canManage
                    ? () => logOutfitWear(ref, context, outfit)
                    : null,
              );
        if (!wide) {
          return _fit(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _Big(
                  l10n.homeExtraOutfitPieces(outfit.length),
                  outfit.map((i) => i.name).join(', '),
                  wide: false,
                ),
                const SizedBox(height: 8),
                button,
              ],
            ),
          );
        }
        return _fit(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final (i, item) in outfit.indexed) ...[
                    if (i > 0) const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          WardrobeCoverImage(
                            coverUrl: covers[item.itemId],
                            height: 64,
                            fallback: const WardrobeSwatch(height: 64),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: hText(
                              context,
                              12.5,
                              weight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 8),
              button,
            ],
          ),
        );
      },
    );
  }
}

// ─── Calendar ─────────────────────────────────────────────────────────────────

class _AgendaBody extends ConsumerWidget {
  const _AgendaBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenAsync(
      ref.watch(dashboardUpcomingProvider),
      onRetry: () => ref.invalidate(dashboardUpcomingProvider),
      (events) {
        if (events.isEmpty) {
          return _fit(
            _Big(
              l10n.homeWidgetNothingSoon,
              l10n.dashboardUpcomingEmpty,
              wide: wide,
            ),
          );
        }
        if (!wide) {
          final e = events.first;
          return _fit(_Big(_dayLabel(context, e.date), e.title, wide: false));
        }
        return _rows(context, [
          for (final e in events)
            (divider) => HRow(
              divider: divider,
              leading: ModIcon(
                hue: HoomiModule.calendar.hue,
                icon: e.icon,
                size: 34,
              ),
              title: Text(
                e.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(_dayLabel(context, e.date)),
              trailing: _chevron(context),
              onTap: () => _open(context, e.route),
            ),
        ]);
      },
    );
  }
}

/// This month's days, a dot under each with events. The calendar controller
/// does not load itself, so the widget asks for the current month.
class _MonthBody extends ConsumerStatefulWidget {
  const _MonthBody();

  @override
  ConsumerState<_MonthBody> createState() => _MonthBodyState();
}

class _MonthBodyState extends ConsumerState<_MonthBody> {
  void _ensureLoaded(CalendarState s, DateTime month) {
    if (s.isMonthLoaded(month) ||
        s.status == CalendarLoadStatus.loading ||
        s.status == CalendarLoadStatus.failure) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      unawaited(
        ref
            .read(calendarControllerProvider.notifier)
            .loadMonth(month, usableModules: ref.read(usableModulesProvider)),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final now = DateTime.now();
    final month = DateTime(now.year, now.month);
    final state = ref.watch(calendarControllerProvider);
    // `_ensureLoaded` skips failures, so this month's failure needs a retry.
    if (state.status == CalendarLoadStatus.failure &&
        !state.isMonthLoaded(month)) {
      return _Error(
        onRetry: () => unawaited(
          ref
              .read(calendarControllerProvider.notifier)
              .loadMonth(
                month,
                usableModules: ref.read(usableModulesProvider),
                force: true,
              ),
        ),
      );
    }
    _ensureLoaded(state, month);
    final locale = Localizations.localeOf(context).toString();
    final firstDow = MaterialLocalizations.of(context).firstDayOfWeekIndex;
    final lead = (month.weekday % 7 - firstDow + 7) % 7;
    final days = DateUtils.getDaysInMonth(month.year, month.month);
    final weeks = ((lead + days) / 7).ceil();
    final marked = {for (final d in state.eventDaysInMonth(month)) d.day};
    final narrow = DateFormat.E(locale).dateSymbols.NARROWWEEKDAYS;
    return LayoutBuilder(
      builder: (context, c) {
        final height = c.hasBoundedHeight ? c.maxHeight : 134.0;
        const head = 18.0;
        const weekdays = 14.0;
        final cell = ((height - head - weekdays) / weeks).clamp(12.0, 28.0);
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 280),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: head,
                  child: Text(
                    DateFormat.yMMMM(locale).format(month),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: hText(
                      context,
                      13,
                      weight: FontWeight.w800,
                      color: g.inkSoft,
                    ),
                  ),
                ),
                SizedBox(
                  height: weekdays,
                  child: Row(
                    children: [
                      for (var i = 0; i < 7; i++)
                        Expanded(
                          child: Text(
                            narrow[(firstDow + i) % 7],
                            textAlign: TextAlign.center,
                            style: hText(context, 10.5, color: g.inkMuted),
                          ),
                        ),
                    ],
                  ),
                ),
                for (var w = 0; w < weeks; w++)
                  SizedBox(
                    height: cell,
                    child: Row(
                      children: [
                        for (var d = 0; d < 7; d++)
                          Expanded(
                            child: _MonthCell(
                              day: w * 7 + d - lead + 1,
                              days: days,
                              today: now.day,
                              marked: marked,
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MonthCell extends StatelessWidget {
  const _MonthCell({
    required this.day,
    required this.days,
    required this.today,
    required this.marked,
  });

  final int day;
  final int days;
  final int today;
  final Set<int> marked;

  @override
  Widget build(BuildContext context) {
    if (day < 1 || day > days) return const SizedBox.shrink();
    final g = context.glass;
    final isToday = day == today;
    return Stack(
      alignment: Alignment.center,
      children: [
        if (isToday)
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(shape: BoxShape.circle, color: g.accent),
          ),
        Text(
          '$day',
          style: hText(
            context,
            11.5,
            weight: isToday ? FontWeight.w800 : FontWeight.w600,
            color: isToday ? g.accentInk : g.ink,
          ),
        ),
        if (marked.contains(day))
          Positioned(
            bottom: 0,
            child: Container(
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isToday ? g.accentInk : g.accentText,
              ),
            ),
          ),
      ],
    );
  }
}

// ─── Maintenance ──────────────────────────────────────────────────────────────

class _DueBody extends ConsumerWidget {
  const _DueBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenSection(
      ref.watch(dashboardControllerProvider.select((s) => s.maintenanceAlerts)),
      onRetry: () => ref
          .read(dashboardControllerProvider.notifier)
          .reloadMaintenanceAlerts(),
      (alerts) {
        final open =
            alerts
                .where(
                  (a) => a.completedDate == null && a.scheduledDate != null,
                )
                .toList()
              ..sort((a, b) => a.scheduledDate!.compareTo(b.scheduledDate!));
        if (open.isEmpty) {
          return _fit(
            _Big(
              l10n.homeTodayAllDone,
              l10n.dashboardMaintenanceEmptyTitle,
              wide: wide,
            ),
          );
        }
        String when(MaintenanceAlert a) =>
            _dueLabel(l10n, daysUntilExpiry(a.scheduledDate!, DateTime.now()));
        _RowAction done(MaintenanceAlert a) => _RowAction(
          icon: Icons.check_rounded,
          label: l10n.homeExtraMarkDone(a.name),
          onPressed: () => completeMaintenanceTask(ref, context, a.id),
        );
        if (!wide) {
          final a = open.first;
          return _SmallAction(
            figure: _count(context, open.length),
            caption: l10n.homeExtraTasksToDo(open.length),
            rowText: '${when(a)} · ${a.name}',
            action: done(a),
          );
        }
        return _rows(context, [
          for (final a in open)
            (divider) => HRow(
              divider: divider,
              title: Text(a.name, maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text(
                a.itemName.isEmpty ? when(a) : '${when(a)} · ${a.itemName}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: done(a),
              onTap: () => context.push(Routes.maintenanceDetail_(id: a.id)),
            ),
        ]);
      },
    );
  }
}

// ─── Food & recipes ───────────────────────────────────────────────────────────

class _UseSoonBody extends ConsumerWidget {
  const _UseSoonBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return _whenAsync(
      ref.watch(attentionFoodProvider),
      onRetry: () => ref.invalidate(attentionFoodProvider),
      (food) {
        if (food.items.isEmpty) {
          return _fit(
            _Big(l10n.homeAllGood, l10n.homeTodayNothing, wide: wide),
          );
        }
        // Consumes the earliest batch only, so the row may stay: toast either
        // way. Other failures reach `_RowAction`'s generic toast.
        Future<void> used(FoodItemOut f) async {
          final revision = ref.read(foodDataRevisionProvider.notifier);
          var message = l10n.foodMarkConsumedSuccess;
          try {
            await ref.read(foodRepositoryProvider).markConsumed(f.id);
          } on ConflictException {
            message = l10n.foodMarkConsumedNothingLeft;
          }
          revision.bump();
          if (context.mounted) showHToast(context, message);
        }

        _RowAction action(FoodItemOut f) => _RowAction(
          icon: Icons.check_rounded,
          label: l10n.homeExtraMarkUsed(f.name),
          onPressed: () => used(f),
        );
        if (!wide) {
          return _SmallAction(
            figure: l10n.homeFoodCount(food.total),
            caption: l10n.homeFoodCaption(food.total),
            rowText: _foodLabel(l10n, food.items.first),
            action: action(food.items.first),
          );
        }
        return _rows(context, [
          for (final f in food.items)
            (divider) => HRow(
              divider: divider,
              leading: Icon(
                _foodExpired(f) ? Icons.error_rounded : Icons.schedule_rounded,
                color: _foodExpired(f)
                    ? context.glass.danger.fg
                    : context.glass.warn.fg,
              ),
              title: Text(f.name, maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Text(
                _foodLabel(l10n, f).replaceFirst('${f.name} · ', ''),
              ),
              trailing: action(f),
              onTap: () => context.push(Routes.pantryFoodDetail_(id: f.id)),
            ),
        ]);
      },
    );
  }
}

class _CookNowBody extends ConsumerWidget {
  const _CookNowBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(recipePickerControllerProvider);
    if (state.recipes.isEmpty) {
      if (state.status == RecipeListStatus.initial ||
          state.status == RecipeListStatus.loading) {
        return const _Loading();
      }
      if (state.status == RecipeListStatus.failure) {
        return _Error(
          onRetry: () =>
              ref.read(recipePickerControllerProvider.notifier).retry(),
        );
      }
    }
    bool isReady(RecipeOutSummary r) =>
        r.readiness?.status == RecipeReadinessStatus.ready;
    final ready = state.recipes.where(isReady).toList();
    // Ready first, then the ones missing the fewest ingredients.
    final rest = [
      for (final r in state.recipes)
        if (!isReady(r) && r.readiness != null) r,
    ]..sort((a, b) => a.readiness!.missingCount - b.readiness!.missingCount);
    final shown = [...ready, ...rest];
    if (shown.isEmpty) {
      return _fit(
        _Big(l10n.homeWidgetOpen, l10n.homeExtraCookEmpty, wide: wide),
      );
    }
    String sub(RecipeOutSummary r) => isReady(r)
        ? l10n.homeExtraRecipeReady
        : l10n.homeExtraRecipeMissing(r.readiness?.missingCount ?? 0);
    _RowAction cook(RecipeOutSummary r) => _RowAction(
      icon: Icons.play_arrow_rounded,
      label: l10n.homeExtraCook(r.name),
      onPressed: () async {
        unawaited(context.push(Routes.recipesCook_(id: r.id)));
      },
    );
    if (!wide) {
      return _SmallAction(
        figure: _count(context, ready.length),
        caption: l10n.homeRecipesCaption(ready.length),
        rowText: shown.first.name,
        action: cook(shown.first),
      );
    }
    return _rows(context, [
      for (final r in shown)
        (divider) => HRow(
          divider: divider,
          title: Text(r.name, maxLines: 1, overflow: TextOverflow.ellipsis),
          subtitle: Text(sub(r)),
          trailing: cook(r),
          onTap: () => context.push(Routes.recipesDetail_(id: r.id)),
        ),
    ]);
  }
}

// ─── Money & utilities ────────────────────────────────────────────────────────

class _WalletsBody extends ConsumerWidget {
  const _WalletsBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return _whenAsync(
      ref.watch(expensesDashboardRawProvider),
      onRetry: () => ref.invalidate(expensesDashboardRawProvider),
      (d) {
        final wallets = [
          for (final a in d.accounts)
            if (!a.hidden && !a.deleted) a,
        ];
        if (wallets.isEmpty) {
          return _fit(
            _Big(l10n.homeWidgetOpen, l10n.homeExtraWalletsEmpty, wide: wide),
          );
        }
        String money(AccountOut a) => formatExpensesMoney(
          context,
          a.displayBalance,
          currency: a.currency,
        );
        final add = HButton.glass(
          small: true,
          icon: Icons.add_rounded,
          label: l10n.homeExtraAddExpense,
          onPressed: () => unawaited(showExpenseQuickSheet(context)),
        );
        final top = wide
            ? _rows(context, [
                for (final a in wallets)
                  (divider) => HRow(
                    divider: divider,
                    leading: ModIcon.module(HoomiModule.expenses, size: 34),
                    title: Text(
                      a.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: _trailingText(
                      context,
                      money(a),
                      color: a.displayBalance < 0 ? g.danger.fg : null,
                    ),
                  ),
              ])
            : _fit(_Big(money(wallets.first), wallets.first.name, wide: false));
        return _Shortcuts(top: top, links: [add]);
      },
    );
  }
}

class _MetersBody extends ConsumerWidget {
  const _MetersBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    return _whenAsync(
      ref.watch(dashboardMeterRowsProvider),
      onRetry: () => ref.invalidate(dashboardMeterRowsProvider),
      (rows) {
        final active = [
          for (final r in rows)
            if (r.meter.active) r,
        ];
        if (active.isEmpty) {
          return _fit(
            _Big(l10n.homeWidgetOpen, l10n.homeExtraMetersEmpty, wide: wide),
          );
        }
        final number = NumberFormat.decimalPattern(locale)
          ..maximumFractionDigits = 1;
        String used(DashboardMeterRow r) => r.stats == null
            ? '—'
            : '${number.format(r.stats!.consumed)} ${r.meter.unit}'.trim();
        final add = HButton.glass(
          small: true,
          icon: Icons.add_rounded,
          label: l10n.homeExtraAddReading,
          onPressed: () async {
            final saved = await showUtilitiesReadingSheet(
              context,
              meterId: active.first.meter.id,
              meters: [for (final r in active) r.meter],
            );
            if (saved == true) ref.invalidate(dashboardMeterRowsProvider);
          },
        );
        final top = wide
            ? _rows(context, [
                for (final r in active)
                  (divider) => HRow(
                    divider: divider,
                    leading: ModIcon.module(HoomiModule.utilities, size: 34),
                    title: Text(
                      r.meter.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: r.meter.lastReadingAt == null
                        ? null
                        : Text(
                            DateFormat.MMMd(
                              locale,
                            ).format(r.meter.lastReadingAt!),
                          ),
                    trailing: _trailingText(context, used(r)),
                  ),
              ])
            : _fit(
                _Big(
                  used(active.first),
                  l10n.homeUtilitiesCaption(active.first.meter.name),
                  wide: false,
                ),
              );
        return _Shortcuts(top: top, links: [add]);
      },
    );
  }
}

// ─── Quick actions ────────────────────────────────────────────────────────────

class _QuickActionsBody extends ConsumerWidget {
  const _QuickActionsBody({required this.wide});

  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final usable = ref.watch(shellModulesProvider);
    final actions = <(HoomiModule, String, VoidCallback)>[
      (
        HoomiModule.inventory,
        l10n.homeQuickAddItem,
        () => context.push(Routes.itemsNew_),
      ),
      (
        HoomiModule.food,
        l10n.homeQuickAddFood,
        () => context.push(Routes.pantryFoodNew_),
      ),
      (HoomiModule.scanner, l10n.scanTitle, () => context.push(Routes.scan_)),
      (
        HoomiModule.shopping,
        l10n.homeQuickNewList,
        () => context.push(Routes.shoppingNew_),
      ),
      (
        HoomiModule.expenses,
        l10n.homeExtraAddExpense,
        () => unawaited(showExpenseQuickSheet(context)),
      ),
      (
        HoomiModule.subscriptionTracker,
        l10n.homeQuickAddSubscription,
        () => context.push(Routes.subscriptionTrackerCreate_),
      ),
      (
        HoomiModule.wardrobe,
        l10n.wardrobeHomeTodaysOutfit,
        () => context.push(Routes.wardrobeToday_),
      ),
    ];
    final shown = [
      for (final a in actions)
        if (usable.contains(a.$1.id)) a,
    ];
    if (shown.isEmpty) return const SizedBox.shrink();
    return _fit(
      Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final (module, label, onTap) in shown)
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 220),
              child: HButton.glass(
                small: true,
                icon: module.glyph,
                label: label,
                onPressed: onTap,
              ),
            ),
        ],
      ),
    );
  }
}
