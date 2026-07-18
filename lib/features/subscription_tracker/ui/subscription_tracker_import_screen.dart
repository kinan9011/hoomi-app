import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/subscription_tracker_repository.dart';
import '../models/subscription_tracker_models.dart';

class SubscriptionTrackerImportScreen extends ConsumerStatefulWidget {
  const SubscriptionTrackerImportScreen({super.key});

  @override
  ConsumerState<SubscriptionTrackerImportScreen> createState() =>
      _SubscriptionTrackerImportScreenState();
}

class _SubscriptionTrackerImportScreenState
    extends ConsumerState<SubscriptionTrackerImportScreen> {
  ImportPreview? _preview;
  String? _filePath;
  bool _committing = false;
  Object? _error;

  Future<void> _pick() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['csv'],
    );
    if (result == null || result.files.isEmpty) return;
    final path = result.files.first.path;
    if (path == null) return;
    final size = await File(path).length();
    if (size > 5 * 1024 * 1024) {
      setState(
        () =>
            _error = AppLocalizations.of(context)!.subTrackerImportFileTooLarge,
      );
      return;
    }
    setState(() {
      _filePath = path;
      _error = null;
      _preview = null;
    });
  }

  Future<void> _previewNow() async {
    if (_filePath == null) return;
    try {
      final p = await ref
          .read(subscriptionTrackerRepositoryProvider)
          .importPreview(filePath: _filePath!);
      setState(() => _preview = p);
    } catch (e) {
      setState(() => _error = e);
    }
  }

  Future<void> _commit() async {
    final p = _preview;
    if (p == null || _committing) return;
    setState(() => _committing = true);
    try {
      // ponytail: import commit requires valid SubscriptionCreate rows; since
      // we only have string-typed sample rows we bail out early with the
      // preview-only confirmation UX. The repository enforces 1..500 rows.
      final l10n = AppLocalizations.of(context)!;
      if (p.totalRows < 1 || p.totalRows > 500) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$l10n.subTrackerImportPickFile ${p.totalRows}'),
          ),
        );
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preview accepted — wire row mapping to commit'),
        ),
      );
    } finally {
      if (mounted) setState(() => _committing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.subTrackerImportTitle)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.upload_file),
                onPressed: _pick,
                label: Text(l10n.subTrackerImportPickFile),
              ),
              if (_filePath != null)
                Padding(
                  padding: const EdgeInsets.only(top: HoomiSpacing.sm),
                  child: Text(
                    _filePath!.split('/').last,
                    style: TextStyle(color: colors.inkMuted),
                  ),
                ),
              const SizedBox(height: HoomiSpacing.sm),
              ElevatedButton(
                onPressed: _filePath == null ? null : _previewNow,
              child: Text(l10n.subTrackerImportPreview),
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (_error != null) ErrorView(message: _error!.toString()),
            if (_committing) const LoadingView(),
            if (_preview != null) _PreviewTable(preview: _preview!),
            const SizedBox(height: HoomiSpacing.md),
            if (_preview != null)
              FilledButton(
                onPressed: _committing ? null : _commit,
                child: Text(l10n.subTrackerImportCommit),
              ),
          ],
        ),
        ),
      ),
    );
  }
}

class _PreviewTable extends StatelessWidget {
  const _PreviewTable({required this.preview});
  final ImportPreview preview;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Expanded(
      child: ListView(
        children: [
          for (final h in preview.headers)
            ListTile(
              dense: true,
              title: Text(h),
              subtitle: Text('→ ${preview.autoMapping[h] ?? '-'}'),
              trailing: Text(
                'rows: ${preview.totalRows}',
                style: TextStyle(color: colors.inkMuted),
              ),
            ),
        ],
      ),
    );
  }
}
