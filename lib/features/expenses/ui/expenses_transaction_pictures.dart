import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/transaction_pictures_controller.dart';
import '../models/expenses_models.dart';

/// Pictures gallery for a transaction (Phase 107 — UI-10). Lists uploaded
/// pictures, supports add (gallery/camera) and delete-with-confirm.
class TransactionPicturesGallery extends ConsumerWidget {
  const TransactionPicturesGallery({super.key, required this.transactionId});

  final String transactionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(
      transactionPicturesControllerProvider(transactionId),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.expensesPicturesTitle,
              style: HoomiOneUi.title(context)?.copyWith(color: colors.ink),
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.photo_library_outlined),
                  tooltip: l10n.expensesPicturesAddGallery,
                  onPressed: state.uploading
                      ? null
                      : () => _pickAndUpload(
                          context,
                          ref,
                          l10n,
                          ImageSource.gallery,
                        ),
                ),
                IconButton(
                  icon: const Icon(Icons.camera_alt_outlined),
                  tooltip: l10n.expensesPicturesAddCamera,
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
          ],
        ),
        const SizedBox(height: HoomiSpacing.sm),
        if (state.uploading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: LinearProgressIndicator(),
          ),
        if (state.status == TransactionPicturesStatus.loading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(HoomiSpacing.lg),
              child: CircularProgressIndicator(),
            ),
          )
        else if (state.status == TransactionPicturesStatus.error)
          _EmptyOrError(
            icon: Icons.error_outline,
            message: l10n.expensesPicturesLoadError,
          )
        else if (state.pictures.isEmpty)
          _EmptyOrError(
            icon: Icons.image_outlined,
            message: l10n.expensesPicturesEmpty,
          )
        else
          ...state.pictures.map(
            (pic) => _PictureCard(
              picture: pic,
              onDelete: () => _confirmDeleteSheet(context, ref, l10n, pic),
            ),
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

  Future<void> _confirmDeleteSheet(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    PictureOut pic,
  ) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiOneUi.minimumSideMargin),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.expensesPictureDeleteTitle,
                style: HoomiOneUi.title(ctx),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.expensesPictureDeleteBody,
                style: HoomiOneUi.body(ctx),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: colors.danger),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.expensesPictureDeleteConfirm),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              FilledButton.tonal(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.expensesPictureDeleteCancel),
              ),
            ],
          ),
        ),
      ),
    );
    if (confirmed != true) return;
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

class _PictureCard extends StatelessWidget {
  const _PictureCard({required this.picture, required this.onDelete});

  final PictureOut picture;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final filename = picture.originalFilename.isEmpty
        ? picture.id
        : picture.originalFilename;

    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: HoomiOneUiInteractionBlock(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: colors.surfaceAlt,
              foregroundColor: colors.inkSoft,
              radius: 20,
              child: const Icon(Icons.receipt_long_outlined, size: 20),
            ),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    filename,
                    overflow: TextOverflow.ellipsis,
                    style: HoomiOneUi.mainList(
                      context,
                    )?.copyWith(color: colors.ink, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    picture.mimeType,
                    style: HoomiOneUi.subList(
                      context,
                    )?.copyWith(color: colors.inkMuted),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.delete_outline, color: colors.danger, size: 20),
              tooltip:
                  AppLocalizations.of(context)?.expensesPictureDeleteConfirm ??
                  'Delete',
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyOrError extends StatelessWidget {
  const _EmptyOrError({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
      child: Center(
        child: Column(
          children: [
            Icon(icon, size: 40, color: colors.inkMuted),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              message,
              style: HoomiOneUi.body(context)?.copyWith(color: colors.inkMuted),
            ),
          ],
        ),
      ),
    );
  }
}
