import 'package:flutter/material.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';

/// Thin callsite helper for tag deletion confirmation.
class TagDeleteDialog {
  const TagDeleteDialog._();

  /// Resolves to true when the user confirmed. The caller performs the
  /// delete afterwards so it can report the outcome on its own screen.
  static Future<bool> show(
    BuildContext context, {
    required String tagName,
    int? itemCount,
  }) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    var confirmed = false;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.tagsDeleteTitle(tagName),
        // Backend deletes only the tag and its item links; items stay.
        description: l10n.tagsDeleteDescription(itemCount ?? 0),
        onConfirm: () => confirmed = true,
        destructiveLabel: l10n.tagsMenuDelete,
        keepLabel: l10n.tagsDeleteKeep,
      ),
    );
    return confirmed;
  }
}

/// User-facing message for a failed tag create/update/delete.
String tagMutationErrorMessage(
  Object error,
  AppLocalizations l10n, {
  required bool deleting,
}) {
  if (error is ForbiddenException) return l10n.tagsActionForbidden;
  if (error is NetworkException) return l10n.tagsActionOffline;
  // TG1/TG2: unknown or deleted elsewhere; TG4: 409 `tag_name_taken`.
  if (error is NotFoundException) return l10n.tagsNoLongerExists;
  if (error is ConflictException) return l10n.tagsNameTaken;
  return deleting ? l10n.tagsDeleteFailed : l10n.tagsSaveFailed;
}
