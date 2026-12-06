import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/utils/subscription_http_url.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/subscription_tracker_repository.dart';
import '../../data/subscription_tracker_sync.dart';
import '../../models/subscription_tracker_models.dart';
import 'subscription_form_utils.dart';
import 'subscription_list_enums.dart';

final subscriptionTrackerDocumentsProvider = FutureProvider.autoDispose
    .family<List<SubscriptionDocumentOut>, String>((ref, id) {
      watchSubscriptionTrackerChanges(ref);
      return ref
          .watch(subscriptionTrackerRepositoryProvider)
          .fetchDocuments(id);
    });

/// Opens an http(s) [url] in the external browser. Anything else is refused.
Future<void> openSubscriptionLink(BuildContext context, String url) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  var opened = false;
  if (SubscriptionHttpUrl.isValid(url)) {
    try {
      opened = await launchUrl(
        Uri.parse(url.trim()),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      opened = false;
    }
  }
  if (!opened) {
    messenger
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.stFormOpenLinkError)));
  }
}

const _documentTypes = ['document', 'invoice', 'contract', 'receipt'];

String _documentTypeLabel(AppLocalizations l10n, String type) {
  return switch (type) {
    'invoice' => l10n.stFormDocTypeInvoice,
    'contract' => l10n.stFormDocTypeContract,
    'receipt' => l10n.stFormDocTypeReceipt,
    _ => l10n.stFormDocTypeDocument,
  };
}

IconData _documentTypeIcon(String type) {
  return switch (type) {
    'invoice' => Icons.receipt_long_outlined,
    'contract' => Icons.handshake_outlined,
    'receipt' => Icons.receipt_outlined,
    _ => Icons.description_outlined,
  };
}

/// Documents attached to one subscription. The backend stores links (title,
/// type, URL, date, notes); "download" opens the link externally.
class SubscriptionDocumentsSheet extends ConsumerWidget {
  const SubscriptionDocumentsSheet({
    super.key,
    required this.subscriptionId,
    this.canEdit = true,
  });

  final String subscriptionId;

  /// Adding and deleting is owner-only on the backend.
  final bool canEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(
      subscriptionTrackerDocumentsProvider(subscriptionId),
    );
    final maxListHeight = MediaQuery.sizeOf(context).height * 0.55;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.subTrackerDocumentsHeader,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            ConstrainedBox(
              constraints: BoxConstraints(maxHeight: maxListHeight),
              child: async.when(
                data: (docs) => docs.isEmpty
                    ? SingleChildScrollView(
                        child: EmptyStateView(
                          icon: Icons.description_outlined,
                          title: l10n.subTrackerDocumentsEmpty,
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        itemCount: docs.length,
                        itemBuilder: (_, i) => _DocumentTile(
                          document: docs[i],
                          canEdit: canEdit,
                          onDelete: () => _delete(context, ref, docs[i]),
                        ),
                      ),
                loading: () => const LoadingView(),
                error: (e, _) => SingleChildScrollView(
                  child: ErrorView(
                    message: l10n.subTrackerDocumentsError,
                    retryLabel: l10n.retry,
                    onRetry: () => ref.invalidate(
                      subscriptionTrackerDocumentsProvider(subscriptionId),
                    ),
                  ),
                ),
              ),
            ),
            if (canEdit) ...[
              const SizedBox(height: HoomiSpacing.md),
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
                icon: const Icon(Icons.add),
                label: Text(l10n.subTrackerAddDocument),
                onPressed: () => _add(context, ref),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _changed(WidgetRef ref) {
    ref.invalidate(subscriptionTrackerDocumentsProvider(subscriptionId));
    // Detail insights show the document count.
    ref.read(subscriptionTrackerDataRevisionProvider.notifier).bump();
  }

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final added = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _AddDocumentSheet(subscriptionId: subscriptionId),
    );
    if (added != true) return;
    _changed(ref);
    messenger
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(l10n.stFormDocumentAdded)));
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    SubscriptionDocumentOut d,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    var confirmed = false;
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.stFormDocumentDeleteTitle(d.title),
        description: l10n.stFormDocumentDeleteBody,
        destructiveLabel: l10n.stFormDocumentDelete,
        keepLabel: l10n.subTrackerDismiss,
        onConfirm: () => confirmed = true,
      ),
    );
    if (!confirmed) return;
    try {
      await ref
          .read(subscriptionTrackerRepositoryProvider)
          .deleteDocument(subscriptionId, d.id);
      _changed(ref);
      messenger
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(l10n.stFormDocumentDeleted)));
    } catch (error) {
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              error is ForbiddenException
                  ? l10n.stFormNoPermission
                  : l10n.subTrackerMutationError,
            ),
          ),
        );
    }
  }
}

class _DocumentTile extends StatelessWidget {
  const _DocumentTile({
    required this.document,
    required this.canEdit,
    required this.onDelete,
  });

  final SubscriptionDocumentOut document;
  final bool canEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final url = document.url?.trim() ?? '';
    final canOpen = url.isNotEmpty && SubscriptionHttpUrl.isValid(url);
    final meta = [
      _documentTypeLabel(l10n, document.documentType),
      if (document.documentDate != null)
        formatSubscriptionDate(context, document.documentDate!),
    ].join(' · ');
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(_documentTypeIcon(document.documentType)),
      title: Text(document.title, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        document.notes.isEmpty ? meta : '$meta\n${document.notes}',
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: canOpen ? () => openSubscriptionLink(context, url) : null,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (canOpen)
            IconButton(
              icon: const Icon(Icons.open_in_new),
              tooltip: l10n.stFormDocumentOpen,
              onPressed: () => openSubscriptionLink(context, url),
            ),
          if (canEdit)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.stFormDocumentDelete,
              onPressed: onDelete,
            ),
        ],
      ),
    );
  }
}

class _AddDocumentSheet extends ConsumerStatefulWidget {
  const _AddDocumentSheet({required this.subscriptionId});

  final String subscriptionId;

  @override
  ConsumerState<_AddDocumentSheet> createState() => _AddDocumentSheetState();
}

class _AddDocumentSheetState extends ConsumerState<_AddDocumentSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtl = TextEditingController();
  final _urlCtl = TextEditingController();
  final _notesCtl = TextEditingController();
  String _type = _documentTypes.first;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _titleCtl.dispose();
    _urlCtl.dispose();
    _notesCtl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;
    final url = normalizeWebsiteUrl(_urlCtl.text);
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(subscriptionTrackerRepositoryProvider)
          .createDocument(
            widget.subscriptionId,
            SubscriptionDocumentCreate(
              title: _titleCtl.text.trim(),
              documentType: _type,
              url: url.isEmpty ? null : url,
              notes: _notesCtl.text.trim(),
            ),
          );
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = error is ForbiddenException
            ? l10n.stFormNoPermission
            : l10n.subTrackerMutationError;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.subTrackerAddDocument,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _titleCtl,
                enabled: !_saving,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.subTrackerDocumentTitle,
                ),
                validator: (value) {
                  final v = value?.trim() ?? '';
                  if (v.isEmpty) return l10n.subTrackerErrorRequired;
                  if (v.length > 255) return l10n.stFormNameTooLong;
                  return null;
                },
              ),
              const SizedBox(height: HoomiSpacing.sm),
              DropdownButtonFormField<String>(
                initialValue: _type,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.stFormDocumentType),
                items: [
                  for (final t in _documentTypes)
                    DropdownMenuItem(
                      value: t,
                      child: Text(
                        _documentTypeLabel(l10n, t),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: _saving
                    ? null
                    : (v) => setState(() => _type = v ?? _documentTypes.first),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextFormField(
                controller: _urlCtl,
                enabled: !_saving,
                keyboardType: TextInputType.url,
                autocorrect: false,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: l10n.subTrackerDocumentUrl,
                  helperText: l10n.stFormDocumentUrlHint,
                  helperMaxLines: 2,
                  errorMaxLines: 2,
                ),
                validator: (value) {
                  final url = normalizeWebsiteUrl(value ?? '');
                  return url.isNotEmpty && !SubscriptionHttpUrl.isValid(url)
                      ? l10n.subTrackerUrlInvalid
                      : null;
                },
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextFormField(
                controller: _notesCtl,
                enabled: !_saving,
                minLines: 1,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: l10n.subTrackerDocumentNotes,
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  _error!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
              const SizedBox(height: HoomiSpacing.md),
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.subTrackerAddDocument),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
