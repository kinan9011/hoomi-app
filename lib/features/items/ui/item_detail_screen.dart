import 'dart:io' show File;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/items_api_paths.dart';
import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../locations/data/taxonomy_controller.dart';
import '../../locations/ui/widgets/room_identity.dart';
import '../../locations/ui/widgets/taxonomy_picker.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/activity_tab_controller.dart';
import '../data/condition_history_tab_controller.dart';
import '../data/item_detail_controller.dart';
import '../data/item_tab_permissions.dart';
import '../data/items_controller.dart';
import '../data/items_repository.dart';
import '../data/lending_tab_controller.dart';
import '../data/maintenance_tab_controller.dart';
import '../models/item_models.dart';
import '../../../core/offline/ui/conflict_review_sheet.dart';
import 'widgets/duplicate_item_dialog.dart';
import 'widgets/item_delete_dialog.dart';
import 'widgets/item_detail_attachment_adder.dart';
import 'widgets/item_detail_sections.dart';
import 'widgets/item_photo_gallery.dart';
import 'widgets/item_status_pill.dart';
import 'widgets/label_maker_dialog.dart';
import 'widgets/lending_record_tile.dart';
import 'widgets/maintenance_entry_tile.dart';
import 'widgets/tabs/item_history_section.dart';
import 'widgets/tabs/item_section_states.dart';
import 'widgets/tabs/lending_tab_view.dart';
import 'widgets/tabs/maintenance_tab_view.dart';

final showAllFieldsProvider = StateProvider.autoDispose<bool>((ref) => true);

/// Item detail (`ItemDetail`, `hoomi-screens1.jsx:65-116`): own top bar
/// (back, share, edit, overflow), [DetailLayout] with the photo hero, name,
/// room breadcrumb, status banner and quick actions, then the Details,
/// Maintenance, Lending and History sections (the old five tabs).
class ItemDetailScreen extends ConsumerStatefulWidget {
  const ItemDetailScreen({super.key, required this.itemId});

  final String itemId;

  @override
  ConsumerState<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

enum _MenuAction { showAll, duplicate, subitem, template, label, delete }

class _ItemDetailScreenState extends ConsumerState<ItemDetailScreen> {
  String get itemId => widget.itemId;

  /// A Move picker or PATCH is running; a second tap is ignored.
  bool _moving = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // The edit form returns here with `context.go(detail)`, which builds a
      // fresh screen while the (still-listened) provider keeps the pre-edit
      // detail. Re-fetch whenever we mount onto an already-loaded provider.
      if (ref.read(itemDetailControllerProvider(itemId)).detail != null) {
        ref.read(itemDetailControllerProvider(itemId).notifier).refresh();
      }
      // The status banner needs loans and maintenance before their sections
      // scroll into view.
      _loadSections(onlyInitial: true);
    });
  }

  void _loadSections({bool onlyInitial = false}) {
    if (ref.read(itemTabPermissionsProvider('lending')).view) {
      final p = lendingTabControllerProvider(itemId);
      if (!onlyInitial || ref.read(p).status == LendingTabStatus.initial) {
        ref.read(p.notifier).load();
      }
    }
    if (ref.read(itemTabPermissionsProvider('maintenance')).view) {
      final p = maintenanceTabControllerProvider(itemId);
      if (!onlyInitial || ref.read(p).status == MaintenanceTabStatus.initial) {
        ref.read(p.notifier).load();
      }
    }
  }

  Future<void> _copyLink(BuildContext context, AppLocalizations l10n) async {
    // App deep link (registered in AndroidManifest / Info.plist), not a bare
    // route path that nothing can open.
    final link = Uri(scheme: 'hoomi', host: 'items', path: '/$itemId');
    await Clipboard.setData(ClipboardData(text: link.toString()));
    if (context.mounted) showHToast(context, l10n.itemDetailShareLinkCopied);
  }

  Future<void> _showAttachmentAdder(
    BuildContext context,
    WidgetRef ref,
    String category,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    const fileTooLargeBytes =
        25 * 1024 * 1024; // matches form guard (file_picker.dart path)
    final tooLarge = l10n.fileTooLargeAttachment;

    showItemDetailAttachmentSourceSheet(
      context,
      category: category,
      onDraft: (draft) async {
        // ponytail: server is the real gate; this client check covers
        // web (draft.bytes) and native (draft.filePath via dart:io).
        // Camera/gallery paths skip the guard because XFile exposes size
        // only on some versions; add async file length there if needed.
        int? size;
        if (draft.bytes != null) {
          size = draft.bytes!.length;
        } else if (!kIsWeb && draft.filePath.isNotEmpty) {
          size = File(draft.filePath).lengthSync();
        }
        if (size != null && size > fileTooLargeBytes) {
          messenger
            ..clearSnackBars()
            ..showSnackBar(SnackBar(content: Text(tooLarge)));
          return;
        }
        await ref
            .read(itemDetailControllerProvider(itemId).notifier)
            .uploadAttachment(draft);
        if (!context.mounted) return;
        if (ref
                .read(itemDetailControllerProvider(itemId))
                .mediaMutationStatus ==
            ItemMediaMutationStatus.failure) {
          messenger
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(l10n.itemMediaMutationFailure)),
            );
        }
      },
    );
  }

  /// Shared by the loading / not-found / error states so the user always has
  /// a way back (deep links have nothing to pop to).
  /// The body fills the space under the bar; [scrolls] bodies (ErrorView)
  /// scroll themselves, the others scroll here when 2× text outgrows a
  /// short phone.
  Widget _stateScaffold(
    BuildContext context,
    Widget body, {
    bool scrolls = false,
  }) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          GlassTopBar(
            leading: TopBarLeading.back,
            onLeading: () => _leave(context),
            actions: const [],
          ),
          Expanded(
            child: scrolls
                ? body
                : LayoutBuilder(
                    builder: (context, box) => SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: box.maxHeight),
                        child: Center(child: body),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  void _leave(BuildContext context) {
    final router = GoRouter.of(context);
    if (router.canPop()) {
      router.pop();
    } else {
      router.go(Routes.items_);
    }
  }

  Future<void> _delete(BuildContext context, ItemDetail detail) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final controller = ref.read(itemDetailControllerProvider(itemId).notifier);
    // Captured now: the list provider outlives this screen, the detail one
    // does not.
    final itemsNotifier = ref.exists(itemsControllerProvider)
        ? ref.read(itemsControllerProvider.notifier)
        : null;

    await ItemDeleteDialog.show(
      context,
      itemName: detail.name,
      onConfirm: () async {
        await controller.deleteItem();
        if (!context.mounted) return;
        final deleteState = ref.read(itemDetailControllerProvider(itemId));
        final ok = deleteState.deleteStatus == ItemDeleteStatus.success;
        final queued = deleteState.deleteError is QueuedOfflineException;
        if (!ok) {
          messenger.showSnackBar(SnackBar(content: Text(l10n.deleteItemError)));
          return;
        }
        itemsNotifier?.refreshAfterItemMutation();
        // A snackbar, not a toast: it carries the Undo action.
        messenger
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(
                queued
                    ? l10n.savedOfflineWillSync
                    : l10n.itemDetailMovedToTrash,
              ),
              // Undo needs the server's trash; an offline-queued delete has
              // not reached it yet.
              action: queued
                  ? null
                  : SnackBarAction(
                      label: l10n.itemDetailUndo,
                      onPressed: () async {
                        final restored = await controller.restoreItem();
                        itemsNotifier?.refreshAfterItemMutation();
                        messenger.showSnackBar(
                          SnackBar(
                            content: Text(
                              restored
                                  ? l10n.trashRestoreSuccess
                                  : l10n.trashRestoreError,
                            ),
                          ),
                        );
                      },
                    ),
            ),
          );
        if (router.canPop()) {
          router.pop();
        } else {
          router.go(Routes.items_);
        }
      },
    );
  }

  Future<void> _saveAsTemplate(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(itemDetailControllerProvider(itemId).notifier);
    final success = await controller.saveAsTemplate();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          success ? l10n.saveAsTemplateSuccess : l10n.saveAsTemplateError,
        ),
        action: success
            ? null
            : SnackBarAction(
                label: l10n.saveAsTemplateRetry,
                onPressed: () => _saveAsTemplate(context),
              ),
      ),
    );
  }

  void _openLabel(BuildContext context, ItemDetail detail) {
    final useAsset = detail.assetId.isNotEmpty;
    LabelMakerDialog.show(
      context,
      qrPayload: useAsset ? detail.assetId : detail.id,
      labelPath: useAsset
          ? ItemsApiPaths.labelmakerAsset(detail.assetId)
          : ItemsApiPaths.labelmakerItem(detail.id),
      title: detail.name,
    );
  }

  Future<void> _duplicate(BuildContext context) => showDialog<void>(
    context: context,
    builder: (_) => DuplicateItemDialog(itemId: itemId),
  );

  /// "Move": location picker → partial `PATCH /items/{id}` with only the
  /// new `locationId` (same call the quantity stepper uses).
  Future<void> _move(BuildContext context, ItemDetail detail) async {
    if (_moving) return;
    _moving = true;
    try {
      await _doMove(context, detail);
    } finally {
      _moving = false;
    }
  }

  Future<void> _doMove(BuildContext context, ItemDetail detail) async {
    final l10n = AppLocalizations.of(context)!;
    String? picked;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => LocationSingleSelectPicker(
        initialSelectedId: detail.location?.id,
        title: l10n.itemsBulkSetLocation,
        onApply: (id) => picked = id,
      ),
    );
    if (picked == null || picked == detail.location?.id) return;
    final repository = ref.read(itemsRepositoryProvider);
    final controller = ref.read(itemDetailControllerProvider(itemId).notifier);
    final itemsNotifier = ref.exists(itemsControllerProvider)
        ? ref.read(itemsControllerProvider.notifier)
        : null;
    String message;
    var failed = false;
    try {
      await repository.patchItem(itemId, ItemPatchRequest(locationId: picked));
      message = l10n.itemDetailMoved;
      controller.refresh();
      itemsNotifier?.refreshAfterItemMutation();
    } on QueuedOfflineException {
      // Still in the outbox: a refresh would show the old location.
      message = l10n.savedOfflineWillSync;
    } catch (_) {
      message = l10n.itemDetailMoveError;
      failed = true;
    }
    if (context.mounted) {
      showHToast(
        context,
        message,
        icon: failed ? Icons.error_outline_rounded : Icons.check_circle_rounded,
      );
    }
  }

  Future<void> _markReturned(BuildContext context, LendingRecord loan) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await confirmLendingReturned(context, loan.borrowerName);
    if (confirmed != true) return;
    final ok = await ref
        .read(lendingTabControllerProvider(itemId).notifier)
        .markReturned(loan.id);
    if (context.mounted) {
      showHToast(
        context,
        ok ? l10n.lendingReturnSuccess : l10n.lendingReturnError,
        icon: ok ? Icons.check_circle_rounded : Icons.error_outline_rounded,
      );
    }
  }

  Future<void> _markDone(
    BuildContext context,
    MaintenanceEntrySummary entry,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(
      maintenanceTabControllerProvider(itemId).notifier,
    );
    final ok = await controller.markComplete(entry);
    if (context.mounted) {
      showHToast(
        context,
        !ok
            ? l10n.maintenanceMarkCompleteError
            : controller.lastSaveQueued
            ? l10n.savedOfflineWillSync
            : l10n.maintenanceMarkCompleteSuccess,
        icon: ok ? Icons.check_circle_rounded : Icons.error_outline_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(itemDetailControllerProvider(itemId));
    final controller = ref.read(itemDetailControllerProvider(itemId).notifier);
    final showAll = ref.watch(showAllFieldsProvider);
    final detail = state.detail;

    if (detail == null) {
      switch (state.status) {
        case ItemDetailStatus.notFound:
          return _stateScaffold(
            context,
            Center(
              child: EmptyStateView(
                icon: Icons.search_off_outlined,
                title: l10n.itemDetailNotFoundTitle,
                subtitle: l10n.itemDetailNotFoundBody,
                action: FilledButton(
                  onPressed: () => _leave(context),
                  child: Text(l10n.itemBackToInventory),
                ),
              ),
            ),
          );
        case ItemDetailStatus.failure:
          return _stateScaffold(
            context,
            scrolls: true,
            ErrorView(
              message: l10n.itemDetailLoadError,
              retryLabel: l10n.itemDetailRetry,
              onRetry: controller.retry,
            ),
          );
        case ItemDetailStatus.initial ||
            ItemDetailStatus.loading ||
            ItemDetailStatus.loaded:
          return _stateScaffold(
            context,
            LoadingView(
              message: l10n.itemDetailLoading,
              semanticsLabel: l10n.itemDetailLoading,
            ),
          );
      }
    }

    // Backend permission names (routes.go): items:create / items:edit /
    // items:delete, attachments:create. `items:write` is never granted by
    // the server; it is kept only as a legacy alias.
    final items = ref.watch(itemTabPermissionsProvider('items'));
    final legacyWrite = ref.watch(
      authControllerProvider.select((s) => s.user?.can('items:write') ?? false),
    );
    final canCreate = legacyWrite || items.create;
    final canEdit = ref.watch(canEditItemProvider);
    final canDelete = items.delete;
    final canAttach =
        legacyWrite ||
        ref.watch(itemTabPermissionsProvider('attachments')).create;
    final lendingPerms = ref.watch(itemTabPermissionsProvider('lending'));
    final maintenancePerms = ref.watch(
      itemTabPermissionsProvider('maintenance'),
    );
    final isActionInFlight = state.actionStatus == ItemActionStatus.submitting;
    final day = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    );

    // ── Status banner: lent > maintenance due ≤ 7 days > warranty ≤ 30 ──
    final loans = lendingPerms.view
        ? ref.watch(lendingTabControllerProvider(itemId)).records
        : const <LendingRecord>[];
    final activeLoan = loans.where((r) => !r.isReturned).firstOrNull;
    final today = DateUtils.dateOnly(DateTime.now());
    final dueSoon = maintenancePerms.view
        ? sortMaintenanceEntries(
            ref.watch(maintenanceTabControllerProvider(itemId)).entries,
          ).where((e) {
            final s = e.scheduledDate;
            return e.completedDate == null &&
                s != null &&
                DateTime(s.year, s.month, s.day).difference(today).inDays <= 7;
          }).firstOrNull
        : null;
    final warrantyEnds =
        !detail.lifetimeWarranty &&
        ItemStatusPill.warrantyEndsSoon(detail.warrantyExpires);
    final Widget? banner = activeLoan != null
        ? HBanner(
            tone: HTone.info,
            icon: Icons.handshake_rounded,
            title: l10n.itemStatusLentTo(activeLoan.borrowerName),
            subtitle: activeLoan.lentDate == null
                ? null
                : l10n.itemDetailLentSince(day.format(activeLoan.lentDate!)),
            actionLabel: lendingPerms.edit
                ? l10n.lendingMarkReturnedAction
                : null,
            onAction: () => _markReturned(context, activeLoan),
          )
        : dueSoon != null
        ? HBanner(
            tone: HTone.warn,
            icon: Icons.build_rounded,
            title: dueSoon.name,
            subtitle: isMaintenanceOverdue(dueSoon)
                ? l10n.itemDetailOverdue
                : l10n.itemDetailServiceDueOn(
                    day.format(dueSoon.scheduledDate!),
                  ),
            actionLabel: maintenancePerms.edit ? l10n.itemDetailMarkDone : null,
            onAction: () => _markDone(context, dueSoon),
          )
        : warrantyEnds
        ? HBanner(
            tone: HTone.warn,
            icon: Icons.verified_user_rounded,
            title: l10n.itemStatusWarrantySoon,
            subtitle: l10n.itemDetailWarrantyUntil(
              day.format(detail.warrantyExpires!),
            ),
            actionLabel: canAttach ? l10n.itemDetailSaveReceipt : null,
            onAction: () => _showAttachmentAdder(context, ref, 'receipt'),
          )
        : null;

    // ── Breadcrumb + room hue ──────────────────────────────────────────────
    final crumbs = [
      ...(state.path.isNotEmpty
          ? state.path
          : [
              if (detail.location != null)
                ItemPathEntry(
                  type: ItemPathEntryType.location,
                  id: detail.location!.id,
                  name: detail.location!.name,
                ),
            ]),
    ].where((e) => e.id != detail.id).toList();
    // The room is the top-level location: the taxonomy knows it once its
    // tree is loaded; until then the server path starts with it.
    final room = roomFor(
      ref.watch(taxonomyControllerProvider),
      detail.location?.id,
    );
    final hue =
        room?.hue ??
        roomHue(
          crumbs
                  .where((e) => e.type == ItemPathEntryType.location)
                  .firstOrNull
                  ?.id ??
              detail.id,
        );

    final actions = [
      if (canEdit)
        HAction(
          label: l10n.itemDetailActionMove,
          icon: Icons.drive_file_move_rounded,
          onTap: () => _move(context, detail),
        ),
      // One open loan at a time (409 `already_lent`).
      if (canEdit && lendingPerms.create && activeLoan == null)
        HAction(
          label: l10n.itemDetailActionLend,
          icon: Icons.handshake_rounded,
          onTap: () => showLendItemSheet(context, itemId),
        ),
      HAction(
        label: l10n.itemDetailActionLabel,
        icon: Icons.qr_code_2_rounded,
        onTap: () => _openLabel(context, detail),
      ),
      if (canCreate)
        HAction(
          label: l10n.itemDetailActionCopy,
          icon: Icons.content_copy_rounded,
          onTap: () => _duplicate(context),
        ),
    ];

    final hero = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ItemPhotoGallery(
          itemId: itemId,
          photos: detail.photos,
          hue: hue,
          onAddPhoto: canAttach
              ? () => _showAttachmentAdder(context, ref, 'photo')
              : null,
          onSetPrimary: canAttach ? controller.setPrimaryPhoto : null,
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 18, 4, 8),
          child: Text(
            detail.name,
            style: hText(
              context,
              28,
              weight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
        ),
        if (detail.archived)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: HPill(
                label: l10n.itemFormArchivedLabel,
                tone: HTone.warn,
                icon: Icons.archive_rounded,
              ),
            ),
          ),
        _Breadcrumb(crumbs: crumbs, hue: hue),
        ?banner,
        if (actions.isNotEmpty) HActions(actions: actions),
      ],
    );

    final overflow = PopupMenuButton<_MenuAction>(
      enabled: !isActionInFlight,
      tooltip: l10n.itemDetailMoreActions,
      icon: Icon(Icons.more_horiz_rounded, color: context.glass.ink),
      onSelected: (value) async {
        switch (value) {
          case _MenuAction.showAll:
            ref.read(showAllFieldsProvider.notifier).state = !showAll;
          case _MenuAction.duplicate:
            await _duplicate(context);
          case _MenuAction.subitem:
            context.push(
              Uri(
                path: Routes.itemsNew_,
                queryParameters: {'parentId': itemId},
              ).toString(),
            );
          case _MenuAction.template:
            await _saveAsTemplate(context);
          case _MenuAction.label:
            _openLabel(context, detail);
          case _MenuAction.delete:
            await _delete(context, detail);
        }
      },
      itemBuilder: (context) => [
        CheckedPopupMenuItem(
          value: _MenuAction.showAll,
          checked: showAll,
          child: Text(l10n.showAllFieldsTooltip),
        ),
        if (canCreate) ...[
          _menuItem(
            _MenuAction.duplicate,
            Icons.copy_all_outlined,
            l10n.duplicateItemMenuLabel,
          ),
          _menuItem(
            _MenuAction.subitem,
            Icons.add_box_outlined,
            l10n.createSubItemMenuLabel,
          ),
          _menuItem(
            _MenuAction.template,
            Icons.save_outlined,
            l10n.saveAsTemplateMenuLabel,
          ),
        ],
        _menuItem(_MenuAction.label, Icons.qr_code, l10n.printLabelTooltip),
        if (canDelete) ...[
          const PopupMenuDivider(),
          _menuItem(
            _MenuAction.delete,
            Icons.delete_outline,
            l10n.itemDeleteTooltip,
            color: Theme.of(context).colorScheme.error,
          ),
        ],
      ],
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        onRefresh: () async {
          _loadSections();
          ref.read(activityTabControllerProvider(itemId).notifier).load();
          ref
              .read(conditionHistoryTabControllerProvider(itemId).notifier)
              .load();
          await controller.refresh();
        },
        top: GlassTopBar(
          leading: TopBarLeading.back,
          onLeading: () => _leave(context),
          actions: [
            HIconButton(
              icon: Icons.share_rounded,
              label: l10n.itemDetailShare,
              onPressed: () => _copyLink(context, l10n),
            ),
            if (canEdit)
              HIconButton(
                icon: Icons.edit_rounded,
                label: l10n.edit,
                onPressed: () async {
                  await context.push(Routes.itemsEdit_(id: itemId));
                  // Back-button return (save returns via `go`, handled in
                  // initState).
                  if (mounted) controller.refresh();
                },
              ),
            overflow,
          ],
        ),
        children: [
          if (isActionInFlight || state.isRefreshing)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: LinearProgressIndicator(minHeight: 2),
            ),
          if (state.error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: HoomiInlineErrorBanner(
                message: l10n.itemDetailStaleWarning,
                retryLabel: l10n.retry,
                onRetry: controller.retry,
              ),
            ),
          if (state.mediaMutationStatus == ItemMediaMutationStatus.failure)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: HoomiInlineErrorBanner(
                message: l10n.itemMediaMutationFailure,
                retryLabel: l10n.dismiss,
                onRetry: controller.clearMediaMutationFeedback,
              ),
            ),
          // CONFLICT-04: compact badge when the item has an unreviewed
          // conflict trace; collapses when 0.
          ConflictResolvedBadge(entityType: 'item', entityId: detail.id),
          DetailLayout(
            hero: hero,
            body: [
              ItemDetailSections(
                item: detail,
                path: state.path,
                showAll: showAll,
                onSetPrimary: canAttach ? controller.setPrimaryPhoto : null,
                canWrite: canAttach,
                canEditQuantity: canEdit,
                onAddAttachment: (category) =>
                    _showAttachmentAdder(context, ref, category),
              ),
              MaintenanceTabView(itemId: itemId),
              LendingTabView(itemId: itemId),
              ItemHistorySection(itemId: itemId),
            ],
          ),
        ],
      ),
    );
  }

  PopupMenuItem<_MenuAction> _menuItem(
    _MenuAction value,
    IconData icon,
    String label, {
    Color? color,
  }) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 12),
          // Flexible: long German labels at large text wrap instead of
          // overflowing the menu's 280dp max width.
          Flexible(
            child: Text(label, style: TextStyle(color: color)),
          ),
        ],
      ),
    );
  }
}

/// Room-tinted breadcrumb pill (`hoomi-screens1.jsx:89`): room icon, then
/// each ancestor (`›` separated) as its own 44 px tap target opening that
/// location (or parent item).
class _Breadcrumb extends StatelessWidget {
  const _Breadcrumb({required this.crumbs, required this.hue});

  final List<ItemPathEntry> crumbs;
  final double hue;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final style = hText(context, 14.5, weight: FontWeight.w700);
    if (crumbs.isEmpty) {
      return Padding(
        padding: const EdgeInsetsDirectional.only(start: 4),
        child: Text(
          l10n.itemDetailsNoLocation,
          style: style.copyWith(color: g.inkSoft),
        ),
      );
    }
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: GlassCard(
        flat: true,
        radius: 22,
        padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 8, 0),
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 4),
              child: Icon(kRoomIcon, size: 20, color: g.modTone(hue).fg),
            ),
            for (var i = 0; i < crumbs.length; i++) ...[
              if (i > 0)
                Icon(Icons.chevron_right_rounded, size: 18, color: g.inkMuted),
              Semantics(
                button: true,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => context.push(
                    crumbs[i].type == ItemPathEntryType.location
                        ? Routes.locationDetail_(id: crumbs[i].id)
                        : Routes.itemsDetail_(id: crumbs[i].id),
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 44),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Align(
                        widthFactor: 1,
                        child: Text(crumbs[i].name, style: style),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
