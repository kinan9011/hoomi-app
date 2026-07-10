import 'package:flutter/material.dart';

import '../../models/item_models.dart';
import 'attachment_source_sheet.dart';

void showItemDetailAttachmentSourceSheet(
  BuildContext context, {
  required String category,
  required void Function(ItemMediaUploadDraft draft) onDraft,
}) {
  showAttachmentSourceSheet(context, category: category, onDraftReady: onDraft);
}
