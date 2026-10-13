import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subscription_tracker_detail_controller.dart';
import 'subscription_list_enums.dart';

/// Modal bottom sheet for pausing a subscription with an optional
/// "pause until" date.
class PauseSubscriptionSheet extends ConsumerStatefulWidget {
  const PauseSubscriptionSheet({super.key, required this.subscriptionId});

  final String subscriptionId;

  @override
  ConsumerState<PauseSubscriptionSheet> createState() =>
      _PauseSubscriptionSheetState();
}

class _PauseSubscriptionSheetState
    extends ConsumerState<PauseSubscriptionSheet> {
  bool _hasPauseUntil = false;
  DateTime? _pauseUntilDate;
  bool _isLoading = false;
  String? _dateError;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final picked = await showDatePicker(
      context: context,
      initialDate: _pauseUntilDate ?? tomorrow.add(const Duration(days: 6)),
      firstDate: tomorrow,
      lastDate: DateTime(now.year + 2, now.month, now.day),
      helpText: AppLocalizations.of(context)!.subTrackerResumeDate,
    );
    if (picked != null && mounted) {
      setState(() {
        _pauseUntilDate = picked;
        _dateError = null;
      });
    }
  }

  Future<void> _submit() async {
    if (_isLoading) return;
    final l10n = AppLocalizations.of(context)!;
    if (_hasPauseUntil && _pauseUntilDate == null) {
      setState(() => _dateError = l10n.subTrackerPauseDateRequired);
      return;
    }
    setState(() => _isLoading = true);
    final provider = subscriptionTrackerDetailControllerProvider(
      widget.subscriptionId,
    );
    final notifier = ref.read(provider.notifier);
    final ok = await notifier.pause(_hasPauseUntil ? _pauseUntilDate : null);
    if (!mounted) return;
    final error = ref.read(provider).error;
    notifier.clearMutationFeedback();
    setState(() => _isLoading = false);
    final messenger = ScaffoldMessenger.of(context);
    if (ok) Navigator.pop(context);
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? l10n.subTrackerPauseSuccess
                : error is ForbiddenException
                ? l10n.stFormNoPermission
                : l10n.subTrackerPauseError,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final dateText = _pauseUntilDate == null
        ? l10n.subTrackerSelectEndDate
        : formatSubscriptionDate(context, _pauseUntilDate!);

    final dismiss = OutlinedButton(
      style: OutlinedButton.styleFrom(minimumSize: const Size(64, 48)),
      onPressed: _isLoading ? null : () => Navigator.pop(context),
      child: Text(l10n.subTrackerDismiss, textAlign: TextAlign.center),
    );
    final confirm = FilledButton(
      style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
      onPressed: _isLoading ? null : _submit,
      child: _isLoading
          ? SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.38),
              ),
            )
          : Text(l10n.subTrackerPauseCta, textAlign: TextAlign.center),
    );

    // The actions stay pinned under the scrolling content, so at 200% text
    // on a small phone they are on screen without scrolling.
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: HoomiSpacing.md,
          end: HoomiSpacing.md,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 32,
                        height: 4,
                        margin: const EdgeInsets.only(
                          top: HoomiSpacing.sm,
                          bottom: HoomiSpacing.lg,
                        ),
                        decoration: BoxDecoration(
                          color: colors.hairline,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    Text(
                      l10n.subTrackerPause,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Text(
                      l10n.subTrackerPauseSubtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.inkMuted,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    SwitchListTile(
                      title: Text(l10n.subTrackerPauseUntilToggle),
                      value: _hasPauseUntil,
                      onChanged: _isLoading
                          ? null
                          : (v) => setState(() {
                              _hasPauseUntil = v;
                              _dateError = null;
                              if (!v) _pauseUntilDate = null;
                            }),
                      contentPadding: EdgeInsets.zero,
                    ),
                    if (_hasPauseUntil)
                      Semantics(
                        button: true,
                        label: l10n.stFormSelectDate(l10n.subTrackerResumeDate),
                        value: dateText,
                        excludeSemantics: true,
                        child: InkWell(
                          onTap: _isLoading ? null : _pickDate,
                          borderRadius: BorderRadius.circular(
                            HoomiOneUi.compactThumbnailRadius,
                          ),
                          child: InputDecorator(
                            decoration: InputDecoration(
                              labelText: l10n.subTrackerResumeDate,
                              errorText: _dateError,
                              errorMaxLines: 3,
                              suffixIcon: const Icon(
                                Icons.calendar_today_outlined,
                              ),
                            ),
                            child: Text(dateText),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            LayoutBuilder(
              builder: (context, constraints) {
                // Two half-width buttons squeezed "Abbrechen"/"إلغاء" into
                // one letter per line at 320dp + large text; stack instead.
                if (constraints.maxWidth < 400 ||
                    HoomiOneUi.isLargeText(context)) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      confirm,
                      const SizedBox(height: HoomiSpacing.sm),
                      dismiss,
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: dismiss),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(child: confirm),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
