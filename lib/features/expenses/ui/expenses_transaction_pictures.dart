import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../data/transaction_pictures_controller.dart';
import '../models/expenses_models.dart';

/// Pictures gallery for a transaction (Phase 107 — UI-10). Lists uploaded
/// pictures, supports add (gallery/camera) and delete-with-confirm.
class TransactionPicturesGallery extends ConsumerWidget {
  const TransactionPicturesGallery({
    super.key,
    required this.transactionId,
    this.title,
    this.emptyLabel,
  });

  final String transactionId;

  /// Header text; defaults to "Pictures".
  final String? title;

  /// Empty placeholder text; defaults to "No pictures yet".
  final String? emptyLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(
      transactionPicturesControllerProvider(transactionId),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 0, 8),
          child: Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title ?? l10n.expensesPicturesTitle,
                    overflow: TextOverflow.ellipsis,
                    style: hText(
                      context,
                      18,
                      weight: FontWeight.w800,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ),
              HIconButton(
                icon: Icons.photo_library_outlined,
                label: l10n.expensesPicturesAddGallery,
                onPressed: state.uploading
                    ? null
                    : () => _pickAndUpload(
                        context,
                        ref,
                        l10n,
                        ImageSource.gallery,
                      ),
              ),
              const SizedBox(width: 8),
              HIconButton(
                icon: Icons.camera_alt_outlined,
                label: l10n.expensesPicturesAddCamera,
                onPressed: state.uploading
                    ? null
                    : () => _pickAndUpload(
                        context,
                        ref,
                        l10n,
                        ImageSource.camera,
                      ),
              ),
            ],
          ),
        ),
        if (state.uploading)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: const LinearProgressIndicator(minHeight: 4),
            ),
          ),
        if (state.status == TransactionPicturesStatus.loading)
          const LoadingView()
        else if (state.status == TransactionPicturesStatus.error)
          ErrorView(
            message: l10n.expensesPicturesLoadError,
            onRetry: ref
                .read(
                  transactionPicturesControllerProvider(transactionId).notifier,
                )
                .load,
            retryLabel: l10n.commonRetry,
          )
        else if (state.pictures.isEmpty)
          HPlaceholder(
            label: emptyLabel ?? l10n.expensesPicturesEmpty,
            height: 140,
          )
        else
          GlassList(
            children: [
              for (final (i, pic) in state.pictures.indexed)
                _PictureRow(
                  picture: pic,
                  divider: i > 0,
                  onDelete: () => _confirmDelete(context, ref, l10n, pic),
                ),
            ],
          ),
      ],
    );
  }

  Future<void> _pickAndUpload(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    ImageSource source,
  ) async {
    final xFile = await ImagePicker().pickImage(
      source: source,
      imageQuality: 85,
    );
    if (xFile == null) return;
    try {
      await ref
          .read(transactionPicturesControllerProvider(transactionId).notifier)
          .upload(xFile.path, filename: xFile.name);
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesPictureUploadError)));
    }
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    PictureOut pic,
  ) async {
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.delete_outline_rounded,
      title: l10n.expensesPictureDeleteTitle,
      description: l10n.expensesPictureDeleteBody,
      destructiveLabel: l10n.expensesPictureDeleteConfirm,
      keepLabel: l10n.expensesPictureDeleteCancel,
    );
    if (!confirmed) return;
    try {
      await ref
          .read(transactionPicturesControllerProvider(transactionId).notifier)
          .delete(pic.id);
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesPictureDeleteError)));
    }
  }
}

class _PictureRow extends StatelessWidget {
  const _PictureRow({
    required this.picture,
    required this.divider,
    required this.onDelete,
  });

  final PictureOut picture;
  final bool divider;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final filename = picture.originalFilename.isEmpty
        ? picture.id
        : picture.originalFilename;

    return HRow(
      divider: divider,
      leading: HThumb(
        icon: Icons.receipt_long_outlined,
        hue: HoomiModule.expenses.hue,
        size: 42,
      ),
      title: Text(filename, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(picture.mimeType),
      trailing: IconButton(
        tooltip: AppLocalizations.of(context)!.expensesPictureDeleteConfirm,
        constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
        icon: Icon(Icons.delete_outline, color: g.danger.fg, size: 20),
        onPressed: onDelete,
      ),
    );
  }
}
