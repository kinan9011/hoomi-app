import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/utils/subscription_http_url.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subscription_tracker_detail_controller.dart';
import '../../data/subscription_tracker_repository.dart';
import '../../models/subscription_tracker_models.dart';
import 'insights_widgets.dart';

final subscriptionTrackerDocumentsProvider = FutureProvider.autoDispose
    .family<List<SubscriptionDocumentOut>, String>((ref, id) {
      return ref.read(subscriptionTrackerRepositoryProvider).fetchDocuments(id);
    });

// ─── Documents sheet (B2) ────────────────────────────────────────────────────

class SubscriptionDocumentsSheet extends ConsumerWidget {
  const SubscriptionDocumentsSheet({super.key, required this.subscriptionId});

  final String subscriptionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final async = ref.watch(
      subscriptionTrackerDocumentsProvider(subscriptionId),
    );
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.subTrackerDocumentsHeader,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            async.when(
              data: (docs) => SizedBox(
                height: 320,
                child: docs.isEmpty
                    ? Center(
                        child: Text(
                          'No documents attached',
                          style: TextStyle(color: colors.inkMuted),
                        ),
                      )
                    : ListView.builder(
                        itemCount: docs.length,
                        itemBuilder: (_, i) {
                          final d = docs[i];
                          return ListTile(
                            title: Text(d.title),
                            subtitle: d.url != null ? Text(d.url!) : null,
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => _delete(context, ref, d),
                            ),
                          );
                        },
                      ),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('$e'),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            FilledButton.icon(
              icon: const Icon(Icons.add),
              label: Text(l10n.subTrackerAddDocument),
              onPressed: () => _add(context, ref),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final titleCtl = TextEditingController();
    final urlCtl = TextEditingController();
    final notesCtl = TextEditingController();
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.md,
          right: HoomiSpacing.md,
          top: HoomiSpacing.md,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtl,
              decoration: InputDecoration(
                labelText: l10n.subTrackerDocumentTitle,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: urlCtl,
              decoration: InputDecoration(
                labelText: l10n.subTrackerDocumentUrl,
                errorText: urlCtl.text.isEmpty
                    ? null
                    : SubscriptionHttpUrl.isValid(urlCtl.text)
                    ? null
                    : l10n.subTrackerUrlInvalid,
              ),
              onChanged: (_) => (ctx as Element).markNeedsBuild(),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: notesCtl,
              decoration: InputDecoration(
                labelText: l10n.subTrackerDocumentNotes,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(l10n.subTrackerAddDocument),
            ),
          ],
        ),
      ),
    );
    if (ok != true) return;
    final title = titleCtl.text.trim();
    if (title.isEmpty) return;
    if (urlCtl.text.isNotEmpty && !SubscriptionHttpUrl.isValid(urlCtl.text)) {
      return;
    }
    await ref
        .read(subscriptionTrackerRepositoryProvider)
        .createDocument(
          subscriptionId,
          SubscriptionDocumentCreate(
            title: title,
            url: urlCtl.text.trim().isEmpty ? null : urlCtl.text.trim(),
            notes: notesCtl.text.trim(),
          ),
        );
    ref.invalidate(subscriptionTrackerDocumentsProvider(subscriptionId));
    ref
        .read(
          subscriptionTrackerDetailControllerProvider(subscriptionId).notifier,
        )
        .load();
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    SubscriptionDocumentOut d,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: d.title,
        description: l10n.subTrackerConfirmDelete,
        destructiveLabel: l10n.subTrackerDelete,
        onConfirm: () => Navigator.of(context).pop(true),
      ),
    );
    if (ok != true) return;
    await ref
        .read(subscriptionTrackerRepositoryProvider)
        .deleteDocument(subscriptionId, d.id);
    ref.invalidate(subscriptionTrackerDocumentsProvider(subscriptionId));
  }
}

// ─── Bulk reminder sheet (B3) ────────────────────────────────────────────────

class SubscriptionBulkReminderSheet extends ConsumerStatefulWidget {
  const SubscriptionBulkReminderSheet({
    super.key,
    required this.subscriptionIds,
  });

  final List<String> subscriptionIds;

  @override
  ConsumerState<SubscriptionBulkReminderSheet> createState() =>
      _SubscriptionBulkReminderSheetState();
}

class _SubscriptionBulkReminderSheetState
    extends ConsumerState<SubscriptionBulkReminderSheet> {
  final _noteCtl = TextEditingController();
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.only(
        left: HoomiSpacing.md,
        right: HoomiSpacing.md,
        top: HoomiSpacing.md,
        bottom: MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.subTrackerBulkReminderTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _noteCtl,
            decoration: InputDecoration(
              labelText: l10n.subTrackerBulkReminderNote,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          FilledButton(
            onPressed: _saving ? null : _submit,
            child: Text(l10n.subTrackerBulkReminderApply),
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(subscriptionTrackerRepositoryProvider)
          .bulkReminder(
            SubscriptionBulkReminderRequest(
              subscriptionIds: widget.subscriptionIds,
              note: _noteCtl.text.trim(),
            ),
          );
      if (mounted) Navigator.of(context).pop(widget.subscriptionIds.length);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}

// ─── Saved views sheet (B3) ──────────────────────────────────────────────────

class SubscriptionSavedViewsSheet extends ConsumerWidget {
  const SubscriptionSavedViewsSheet({super.key, required this.onApply});

  final void Function(SubscriptionSavedView view) onApply;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.subTrackerSavedViewsTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            FutureBuilder<List<SubscriptionSavedView>>(
              future: ref
                  .read(subscriptionTrackerRepositoryProvider)
                  .fetchSavedViews(),
              builder: (_, snap) {
                if (snap.connectionState != ConnectionState.done) {
                  return const Padding(
                    padding: EdgeInsets.all(HoomiSpacing.md),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                final views = snap.data ?? const <SubscriptionSavedView>[];
                if (views.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: Text(
                      'No saved views',
                      style: TextStyle(color: colors.inkMuted),
                    ),
                  );
                }
                return SizedBox(
                  height: 240,
                  child: ListView.builder(
                    itemCount: views.length,
                    itemBuilder: (_, i) {
                      final v = views[i];
                      return ListTile(
                        title: Text(v.label),
                        subtitle: Text(
                          v.category.isEmpty ? v.search : v.category,
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () async {
                            await ref
                                .read(subscriptionTrackerRepositoryProvider)
                                .deleteSavedView(v.key);
                            if (context.mounted) {
                              (context as Element).markNeedsBuild();
                            }
                          },
                        ),
                        onTap: () {
                          Navigator.of(context).pop();
                          onApply(v);
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Export sheet (C3) ───────────────────────────────────────────────────────

class SubscriptionExportSheet extends ConsumerStatefulWidget {
  const SubscriptionExportSheet({super.key, required this.query});

  final SubscriptionListQuery query;

  @override
  ConsumerState<SubscriptionExportSheet> createState() =>
      _SubscriptionExportSheetState();
}

class _SubscriptionExportSheetState
    extends ConsumerState<SubscriptionExportSheet> {
  SubscriptionExportFormat _format = SubscriptionExportFormat.csv;
  bool _scopeAll = false;
  String? _result;
  bool _exporting = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.only(
        left: HoomiSpacing.md,
        right: HoomiSpacing.md,
        top: HoomiSpacing.md,
        bottom: MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.subTrackerExportTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(l10n.subTrackerExportFormat),
          RadioListTile<SubscriptionExportFormat>(
            title: const Text('CSV'),
            value: SubscriptionExportFormat.csv,
            groupValue: _format,
            onChanged: (v) => setState(() => _format = v!),
          ),
          RadioListTile<SubscriptionExportFormat>(
            title: const Text('JSON'),
            value: SubscriptionExportFormat.json,
            groupValue: _format,
            onChanged: (v) => setState(() => _format = v!),
          ),
          Text(l10n.subTrackerExportScope),
          RadioListTile<bool>(
            title: Text(l10n.subTrackerExportScopeCurrent),
            value: false,
            groupValue: _scopeAll,
            onChanged: (v) => setState(() => _scopeAll = v!),
          ),
          RadioListTile<bool>(
            title: Text(l10n.subTrackerExportScopeAll),
            value: true,
            groupValue: _scopeAll,
            onChanged: (v) => setState(() => _scopeAll = v!),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          FilledButton(
            onPressed: _exporting ? null : _runExport,
            child: Text(l10n.subTrackerExportShare),
          ),
          if (_result != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            SelectableText(
              _result!,
              style: const TextStyle(fontSize: 11),
              maxLines: 6,
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _runExport() async {
    setState(() => _exporting = true);
    try {
      final req = SubscriptionExportRequest(
        format: _format,
        search: widget.query.search,
        category: widget.query.category,
        status: widget.query.status,
      );
      final resp = await ref
          .read(subscriptionTrackerRepositoryProvider)
          .exportSubscriptions(req);
      // ponytail: divergence #10 — content is raw text.
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/${resp.filename}');
      await file.writeAsString(resp.content);
      await Share.shareXFiles([XFile(file.path)], subject: resp.filename);
      if (mounted) setState(() => _result = 'Saved: ${file.path}');
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }
}

// ponytail: silence unused-import warnings on roadmap paths we touch.
// ignore: unused_element
void _unusedRenewalForecastHeader() =>
    RenewalForecastHeader(forecast: const SubscriptionRenewalForecast());
