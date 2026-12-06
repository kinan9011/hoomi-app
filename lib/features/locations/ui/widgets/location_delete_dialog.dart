import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/locations_repository.dart';
import '../../data/taxonomy_controller.dart';

/// Thin callsite helper for location deletion confirmation.
///
/// Backend contract: a location that still holds items is refused (409
/// `location_has_items`) unless the items move to the parent or to the
/// trash; sub-locations move to the top level with their items.
class LocationDeleteDialog {
  const LocationDeleteDialog._();

  /// Resolves to where the items should go, or null when cancelled.
  /// [itemCount] is the number of items stored *directly* in the location;
  /// [parentName] enables "move to parent".
  static Future<LocationItemsOnDelete?> show(
    BuildContext context, {
    required String locationName,
    required int childCount,
    required int itemCount,
    String? parentName,
  }) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final hasItems = itemCount > 0;
    var choice = !hasItems
        ? LocationItemsOnDelete.none
        : parentName != null
        ? LocationItemsOnDelete.moveToParent
        : LocationItemsOnDelete.trash;
    final description = [
      hasItems
          ? l10n.locationsDeleteItemsQuestion(itemCount)
          : l10n.locationsDeleteEmptyNote,
      if (childCount > 0) l10n.locationsUiDeleteChildrenNote(childCount),
    ].join('\n\n');

    var confirmed = false;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.locationsUiDeleteTitle(locationName),
        description: description,
        onConfirm: () => confirmed = true,
        destructiveLabel: l10n.locationsUiDelete,
        keepLabel: l10n.locationsUiDeleteKeep,
        content: hasItems
            ? StatefulBuilder(
                builder: (context, setState) =>
                    RadioGroup<LocationItemsOnDelete>(
                      groupValue: choice,
                      onChanged: (v) => setState(() => choice = v ?? choice),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (parentName != null)
                            RadioListTile<LocationItemsOnDelete>(
                              key: const Key('locationDeleteMoveToParent'),
                              value: LocationItemsOnDelete.moveToParent,
                              title: Text(
                                l10n.locationsDeleteMoveToParent(parentName),
                              ),
                            ),
                          RadioListTile<LocationItemsOnDelete>(
                            key: const Key('locationDeleteMoveToTrash'),
                            value: LocationItemsOnDelete.trash,
                            title: Text(l10n.locationsDeleteMoveToTrash),
                          ),
                        ],
                      ),
                    ),
              )
            : null,
      ),
    );
    return confirmed ? choice : null;
  }

  /// Snackbar text for a failed delete.
  static String errorMessage(AppLocalizations l10n, Object? error) =>
      error is AppException && error.code == 'location_has_items'
      ? l10n.locationsDeleteHasItemsError
      : l10n.locationsUiDeleteError;

  /// Confirms, deletes through the taxonomy controller (which reloads the
  /// shared tree) and shows a success/failure snackbar. Resolves to `true` when
  /// the location was deleted. Safe to call from a row that disappears once
  /// the tree refreshes (uses the container, not the widget's ref).
  static Future<bool> confirmAndDelete(
    BuildContext context, {
    required String locationId,
    required String locationName,
    required int childCount,
    required int itemCount,
    String? parentName,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.maybeOf(context);
    final container = ProviderScope.containerOf(context, listen: false);
    final items = await show(
      context,
      locationName: locationName,
      childCount: childCount,
      itemCount: itemCount,
      parentName: parentName,
    );
    if (items == null) return false;

    final ok = await container
        .read(taxonomyControllerProvider.notifier)
        .deleteLocation(locationId, items: items);
    final message = ok
        ? l10n.locationsUiDeleted
        : errorMessage(
            l10n,
            container.read(taxonomyControllerProvider).mutationError,
          );
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(behavior: SnackBarBehavior.floating, content: Text(message)),
      );
    return ok;
  }
}
