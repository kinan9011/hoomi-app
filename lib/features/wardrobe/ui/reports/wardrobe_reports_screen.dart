// `/wardrobe/reports` — decision reports for the six supported verbs (Phase
// 4, task 8): keep, repair, sell, donate, replace, buy — confirmed exact
// set from reports.md, never owner-gated (informational for every
// authenticated group member). Read-only: no destructive action is ever
// offered from this screen (per the plan's anti-pattern guard against
// turning reports into destructive actions without confirmation — there is
// none here at all, by design).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_reports_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_planning_models.dart';
import '../items/wardrobe_item_format.dart';
import '../looks/wardrobe_planning_labels.dart';
import '../wishlist/wardrobe_wishlist_format.dart'
    show formatWardrobeWishlistMoney;
import 'widgets/wardrobe_style_profile_card.dart';

class WardrobeReportsScreen extends ConsumerStatefulWidget {
  const WardrobeReportsScreen({super.key});

  @override
  ConsumerState<WardrobeReportsScreen> createState() =>
      _WardrobeReportsScreenState();
}

class _WardrobeReportsScreenState extends ConsumerState<WardrobeReportsScreen> {
  String _verb = kWardrobeReportVerbs.first;

  String _verbLabel(AppLocalizations l10n, String verb) => switch (verb) {
    'keep' => l10n.wardrobeReportVerbKeep,
    'repair' => l10n.wardrobeReportVerbRepair,
    'sell' => l10n.wardrobeReportVerbSell,
    'donate' => l10n.wardrobeReportVerbDonate,
    'replace' => l10n.wardrobeReportVerbReplace,
    'buy' => l10n.wardrobeReportVerbBuy,
    _ => formatWardrobeEnumValue(verb),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageItems;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: () async {
          await ref
              .read(wardrobeReportControllerProvider(_verb).notifier)
              .refresh();
          if (canManage) ref.invalidate(wardrobeStyleProfileProvider);
        },
        children: [
          BigTitle(
            title: l10n.wardrobeReportsAction,
            module: HoomiModule.wardrobe,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final verb in kWardrobeReportVerbs) ...[
                  HChip(
                    label: _verbLabel(l10n, verb),
                    selected: verb == _verb,
                    onTap: () => setState(() => _verb = verb),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          _ReportTab(
            key: ValueKey(_verb),
            verb: _verb,
            showStyleProfile: canManage,
          ),
        ],
      ),
    );
  }
}

class _ReportTab extends ConsumerWidget {
  const _ReportTab({
    super.key,
    required this.verb,
    required this.showStyleProfile,
  });

  final String verb;

  /// Owner-only — the backend GET /style-profile is owner-only too.
  final bool showStyleProfile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final provider = wardrobeReportControllerProvider(verb);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final report = state.report;

    final List<Widget> body = switch (state.status) {
      WardrobeReportStatus.initial || WardrobeReportStatus.loading => [
        SizedBox(
          height: 240,
          child: LoadingView(semanticsLabel: l10n.wardrobeReportsAction),
        ),
      ],
      WardrobeReportStatus.failure => [
        ErrorView(
          message: l10n.wardrobeReportsLoadError,
          retryLabel: l10n.retry,
          onRetry: controller.retry,
        ),
      ],
      WardrobeReportStatus.loaded => [
        if (report != null) ...[
          _CoverageCard(coverage: report.coverage),
          const SizedBox(height: 14),
        ],
        if (report == null || report.candidates.isEmpty)
          EmptyStateView(
            icon: Icons.check_circle_outline,
            title: l10n.wardrobeReportsEmptyTitle,
            subtitle: l10n.wardrobeReportsEmptyBody,
          )
        else
          GlassList(
            children: [
              for (final candidate in report.candidates)
                _CandidateRow(
                  candidate: candidate,
                  onTap: isWardrobeReportGapCandidate(candidate)
                      ? null
                      : () => context.push(
                          Routes.wardrobeItemDetail_(id: candidate.itemId),
                        ),
                ),
            ],
          ),
      ],
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showStyleProfile) ...[
          const WardrobeStyleProfileCard(),
          const SizedBox(height: 14),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            _verbDescription(l10n, verb),
            style: hText(context, 14.5, color: g.inkSoft),
          ),
        ),
        const SizedBox(height: 14),
        ...body,
      ],
    );
  }

  static String _verbDescription(AppLocalizations l10n, String verb) =>
      switch (verb) {
        'keep' => l10n.wardrobeReportKeepDescription,
        'repair' => l10n.wardrobeReportRepairDescription,
        'sell' => l10n.wardrobeReportSellDescription,
        'donate' => l10n.wardrobeReportDonateDescription,
        'replace' => l10n.wardrobeReportReplaceDescription,
        'buy' => l10n.wardrobeReportBuyDescription,
        _ => '',
      };
}

/// A Buy candidate for a gap (nothing owned yet) carries the nil UUID as its
/// item id; it has no item detail page to open.
bool isWardrobeReportGapCandidate(WardrobeReportCandidate candidate) {
  final id = candidate.itemId.trim();
  return id.isEmpty || id == '00000000-0000-0000-0000-000000000000';
}

int? _intParam(Map<String, dynamic> params, String key) =>
    (params[key] as num?)?.toInt();

String _stringParam(Map<String, dynamic> params, String key) =>
    (params[key] as String?)?.trim() ?? '';

/// Cost per wear: with the item's currency when the server sends one
/// (WR38), otherwise as a plain amount.
String formatWardrobeReportMoney(int minor, String? currency, String locale) {
  if (currency != null && currency.trim().isNotEmpty) {
    return formatWardrobeWishlistMoney(minor, currency, locale);
  }
  return NumberFormat.decimalPatternDigits(
    locale: locale,
    decimalDigits: 2,
  ).format(minor / 100);
}

/// The display name of a candidate. A Buy look-slot gap is named by the
/// server in English (`top slot (Office)`), so it is rebuilt from params.
String wardrobeReportCandidateName(
  AppLocalizations l10n,
  WardrobeReportCandidate candidate,
) {
  final role = _stringParam(candidate.params, 'role');
  final look = _stringParam(candidate.params, 'look_name');
  if (candidate.code == 'buy_look_slot_gap' && role.isNotEmpty) {
    return l10n.wardrobeReportSlotGapName(
      wardrobeLookRoleLabel(l10n, role),
      look,
    );
  }
  return candidate.name;
}

/// Localized reason for a candidate, chosen by its stable `code` and
/// `params` (WR37). Unknown codes show the server's English `reason`.
String wardrobeReportCandidateReason(
  AppLocalizations l10n,
  WardrobeReportCandidate candidate,
  String locale,
) {
  final p = candidate.params;
  final wears = _intParam(p, 'wears');
  final windowDays = _intParam(p, 'window_days');
  final staleDays = _intParam(p, 'stale_days');
  switch (candidate.code) {
    case 'keep_high_rotation' when wears != null && windowDays != null:
      return l10n.wardrobeReportReasonKeep(wears, windowDays);
    case 'replace_damaged_worn' when wears != null && windowDays != null:
      return l10n.wardrobeReportReasonReplace(wears, windowDays);
    case 'donate_underused' when staleDays != null:
      return l10n.wardrobeReportReasonDonate(staleDays);
    case 'sell_underused' when staleDays != null:
      final price = _intParam(p, 'price_minor');
      return price == null
          ? l10n.wardrobeReportReasonSell(staleDays)
          : l10n.wardrobeReportReasonSellPrice(
              staleDays,
              formatWardrobeReportMoney(price, candidate.currency, locale),
            );
    case 'repair_in_repair':
      return l10n.wardrobeReportReasonInRepair;
    case 'repair_damage_note':
      return l10n.wardrobeReportReasonDamageNote;
    case 'repair_rule_warning':
      return l10n.wardrobeReportReasonRuleWarning;
    case 'buy_rule_category_gap' when _stringParam(p, 'category').isNotEmpty:
      return l10n.wardrobeReportReasonCategoryGap(_stringParam(p, 'category'));
    case 'buy_look_slot_gap' when _stringParam(p, 'role').isNotEmpty:
      return l10n.wardrobeReportReasonSlotGap(
        wardrobeLookRoleLabel(l10n, _stringParam(p, 'role')),
        _stringParam(p, 'look_name'),
      );
  }
  return candidate.reason.trim();
}

class _CoverageCard extends StatelessWidget {
  const _CoverageCard({required this.coverage});

  final WardrobeCoverage coverage;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final number = NumberFormat.decimalPattern(locale);
    final logged = coverage.loggedFraction.clamp(0, 1).toDouble();

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero figure: how much of the wardrobe has wear data.
          Text(
            NumberFormat.percentPattern(locale).format(logged),
            style: hText(
              context,
              36,
              weight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            l10n.wardrobeReportsCoverageLoggedFraction,
            style: hText(context, 13.5, color: g.inkSoft),
          ),
          const SizedBox(height: 10),
          HBar(
            value: logged,
            hue: HoomiModule.wardrobe.hue,
            semanticLabel: l10n.wardrobeReportsCoverageLoggedFraction,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 24,
            runSpacing: 12,
            children: [
              _Stat(
                label: l10n.wardrobeReportsCoverageWornAtLeastOnce,
                value: number.format(coverage.wornAtLeastOnce),
              ),
              _Stat(
                label: l10n.wardrobeReportsCoverageNeverWorn,
                value: number.format(coverage.neverWorn),
              ),
              _Stat(
                label: l10n.wardrobeReportsCoverageWearsLast30Days,
                value: number.format(coverage.wearsLast30Days),
              ),
            ],
          ),
          if (coverage.stale) ...[
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, size: 18, color: g.warn.fg),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.wardrobeReportsCoverageStale,
                    style: hText(context, 13.5),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: hText(context, 20, weight: FontWeight.w800)),
        Text(label, style: hText(context, 13, color: g.inkSoft)),
      ],
    );
  }
}

class _CandidateRow extends StatelessWidget {
  const _CandidateRow({required this.candidate, required this.onTap});

  final WardrobeReportCandidate candidate;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final isGap = isWardrobeReportGapCandidate(candidate);
    final costPerWear = candidate.costPerWearMinor;
    final reason = wardrobeReportCandidateReason(l10n, candidate, locale);

    final facts = <String>[
      if (isGap)
        l10n.wardrobeReportsGapLabel
      else ...[
        if (candidate.daysOwned > 0)
          l10n.wardrobeReportsDaysOwned(candidate.daysOwned),
        candidate.wears == 0
            ? l10n.wardrobeReportsNeverWorn
            : l10n.wardrobeReportsWearCount(candidate.wears),
        if (costPerWear != null)
          l10n.wardrobeReportsCostPerWearValue(
            formatWardrobeReportMoney(costPerWear, candidate.currency, locale),
          ),
      ],
    ];

    return HRow(
      onTap: onTap,
      leading: HThumb(
        icon: isGap ? Icons.add_shopping_cart_rounded : Icons.checkroom_rounded,
        hue: HoomiModule.wardrobe.hue,
        size: 44,
      ),
      title: Text(wardrobeReportCandidateName(l10n, candidate)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(facts.join(' · ')),
          if (reason.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(reason),
            ),
        ],
      ),
      trailing: onTap != null
          ? Icon(Icons.chevron_right, color: g.inkMuted)
          : null,
    );
  }
}
