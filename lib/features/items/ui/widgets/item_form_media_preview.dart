import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

class ItemFormMediaPreview extends StatelessWidget {
  const ItemFormMediaPreview({
    super.key,
    required this.queuedMedia,
    required this.onMediaChanged,
  });

  final List<ItemMediaUploadDraft> queuedMedia;
  final ValueChanged<List<ItemMediaUploadDraft>> onMediaChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final photoCount = queuedMedia
        .where((draft) => draft.type == 'photo')
        .length;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.itemPhotosSection,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            photoCount == 0
                ? l10n.noItemPhotosYet
                : l10n.itemPhotosQueued(photoCount),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              FilledButton.icon(
                onPressed: () => _pickPhoto(context),
                icon: const Icon(Icons.add_a_photo_outlined),
                label: Text(
                  photoCount == 0 ? l10n.addItemPhoto : l10n.changeItemPhoto,
                ),
              ),
              if (queuedMedia.isNotEmpty) ...[
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.saveItemToUploadMedia,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _pickPhoto(BuildContext context) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file == null) {
      return;
    }

    final next = [
      ...queuedMedia,
      ItemMediaUploadDraft(
        name: file.name,
        filePath: file.path,
        type: 'photo',
        primary: queuedMedia.where((draft) => draft.type == 'photo').isEmpty,
      ),
    ];
    onMediaChanged(next);
  }
}
