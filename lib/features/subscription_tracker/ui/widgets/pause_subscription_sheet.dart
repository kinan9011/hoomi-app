import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subscription_tracker_detail_controller.dart';

/// Modal bottom sheet for pausing a subscription with an optional
/// "pause until" date.
///
/// Usage:
/// ```dart
/// showModalBottomSheet<void>(
///   context: context,
///   isScrollControlled: true,
///   builder: (_) => PauseSubscriptionSheet(subscriptionId: sub.id),
/// );
/// ```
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
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
    );
    if (picked != null) {
      setState(() {
        _pauseUntilDate = picked;
        _dateError = null;
      });
    }
  }

  Future<void> _submit() async {
    if (_isLoading) return;
    if (_hasPauseUntil && _pauseUntilDate == null) {
      setState(
        () => _dateError = AppLocalizations.of(
          context,
        )!.subTrackerPauseDateRequired,
      );
      return;
    }
    setState(() => _isLoading = true);
    final provider = subscriptionTrackerDetailControllerProvider(
      widget.subscriptionId,
    );
    await ref.read(provider.notifier).pause(_pauseUntilDate);
    if (!mounted) return;
    final succeeded =
        ref.read(provider).mutationStatus ==
        SubscriptionTrackerDetailMutationStatus.success;
    ref.read(provider.notifier).clearMutationFeedback();
    setState(() => _isLoading = false);
    if (succeeded) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.subTrackerPauseSuccess),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.subTrackerPauseError),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 32,
                height: 4,
                margin: const EdgeInsets.only(
                  top: HoomiSpacing.sm,
                  bottom: HoomiSpacing.lg,
                ),
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.lg,
              ).copyWith(bottom: HoomiSpacing.sm),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.subTrackerPause,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            // Body
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.subTrackerPauseSubtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  SwitchListTile(
                    title: Text(l10n.subTrackerPauseUntilToggle),
                    value: _hasPauseUntil,
                    onChanged: (v) => setState(() {
                      _hasPauseUntil = v;
                      if (!v) _pauseUntilDate = null;
                    }),
                    contentPadding: EdgeInsets.zero,
                  ),
                  if (_hasPauseUntil)
                    Semantics(
                      label: l10n.semanticsPauseSubscription,
                      button: true,
                      child: InkWell(
                        onTap: _pickDate,
                        borderRadius: BorderRadius.circular(
                          HoomiOneUi.compactThumbnailRadius,
                        ),
                        child: InputDecorator(
                          decoration: InputDecoration(
                            label: Text(l10n.subTrackerResumeDate),
                            errorText: _dateError,
                            suffixIcon: const Icon(
                              Icons.calendar_today_outlined,
                            ),
                          ),
                          child: Text(
                            _pauseUntilDate == null
                                ? l10n.subTrackerSelectEndDate
                                : DateFormat.yMMMd(
                                    locale,
                                  ).format(_pauseUntilDate!),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Action buttons
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(l10n.subTrackerDismiss),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: FilledButton(
                      onPressed: _isLoading ? null : _submit,
                      child: _isLoading
                          ? SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: colors.accentInk,
                              ),
                            )
                          : Text(l10n.subTrackerPauseCta),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
