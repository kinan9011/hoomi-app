// Localized labels for the backend enums the AI screens show (ai.md):
// suggestion kind/status, perception proposal status/source, batch
// kind/status, audit status and provider error codes. Unknown values fall
// back to [formatWardrobeEnumValue] so a new backend value still reads as
// words, never as a raw `snake_case` token.

import 'package:intl/intl.dart';

import '../../../../l10n/app_localizations.dart';
import '../items/wardrobe_item_format.dart';

/// The five kinds `POST /suggestions` accepts.
const List<String> kWardrobeSuggestionKinds = [
  'outfit_idea',
  'gap_analysis',
  'resale_copy',
  'packing_list',
  'capsule_wardrobe',
];

/// Placeholder `reasoning` the backend writes while no LLM client can run.
const String kWardrobeAiPendingRunnerReasoning = 'pending-runner';

String wardrobeAiSuggestionKindLabel(AppLocalizations l10n, String kind) {
  return switch (kind) {
    'outfit_idea' => l10n.wardrobeAiKindOutfitIdea,
    'gap_analysis' => l10n.wardrobeAiKindGapAnalysis,
    'resale_copy' => l10n.wardrobeAiKindResaleCopy,
    'packing_list' => l10n.wardrobeAiKindPackingList,
    'capsule_wardrobe' => l10n.wardrobeAiKindCapsuleWardrobe,
    _ => formatWardrobeEnumValue(kind),
  };
}

/// Suggestion, proposal, batch and audit statuses share one vocabulary.
String wardrobeAiStatusLabel(AppLocalizations l10n, String status) {
  return switch (status) {
    'pending' => l10n.wardrobeAiStatusPending,
    'accepted' => l10n.wardrobeAiStatusAccepted,
    'rejected' => l10n.wardrobeAiStatusRejected,
    'suppressed' => l10n.wardrobeAiStatusSuppressed,
    'failed' => l10n.wardrobeAiStatusFailed,
    'running' => l10n.wardrobeAiStatusRunning,
    'succeeded' => l10n.wardrobeAiStatusSucceeded,
    'unavailable' => l10n.wardrobeAiStatusUnavailable,
    _ => formatWardrobeEnumValue(status),
  };
}

String wardrobeAiBatchKindLabel(AppLocalizations l10n, String kind) {
  return switch (kind) {
    'photo' => l10n.wardrobeAiBatchKindPhoto,
    'label' => l10n.wardrobeAiBatchKindLabel,
    'receipt' => l10n.wardrobeAiBatchKindReceipt,
    _ => formatWardrobeEnumValue(kind),
  };
}

String wardrobeAiProposalSourceLabel(AppLocalizations l10n, String source) {
  return switch (source) {
    'vision_ocr' => l10n.wardrobeAiSourceOcr,
    'vision_classify' => l10n.wardrobeAiSourceClassify,
    'vision_colour' => l10n.wardrobeAiSourceColour,
    'vision_material' => l10n.wardrobeAiSourceMaterial,
    'vision_gen' => l10n.wardrobeAiSourceGenerated,
    _ => formatWardrobeEnumValue(source),
  };
}

/// Provider error codes from `POST /ai/settings/test` and
/// `last_check.error_code` (`codexprobe/probe.go`). Lower-case on purpose:
/// it is inserted into "Connection failed: {code}".
String wardrobeAiErrorCodeLabel(AppLocalizations l10n, String? code) {
  return switch (code) {
    'policy_denied' || 'policy_disabled' => l10n.wardrobeAiErrorPolicyDenied,
    'invalid_api_key' => l10n.wardrobeAiErrorInvalidApiKey,
    'model_unavailable' ||
    'models_unavailable' => l10n.wardrobeAiErrorModelUnavailable,
    'provider_unavailable' ||
    'upstream_unavailable' ||
    'provider_busy' ||
    'provider_error' => l10n.wardrobeAiErrorProviderUnavailable,
    _ => l10n.wardrobeAiErrorUnknown,
  };
}

/// Field keys whose values are backend enums/slugs rather than free text.
const Set<String> _enumValuedFieldKeys = {
  'category',
  'subcategory',
  'color',
  'primary_color',
  'color_secondary',
  'pattern',
  'material',
  'materials',
  'fit',
  'size_system',
  'season',
  'occasion',
  'style',
  'usage_frequency',
};

/// Renders a perception proposal's raw JSON `value` (string, number, list
/// or object) as readable text.
String formatWardrobeAiValue(Object? value, String fieldKey, String locale) {
  final enumLike = _enumValuedFieldKeys.contains(fieldKey);
  String one(Object? v) {
    if (v == null) return '';
    if (v is num) return NumberFormat.decimalPattern(locale).format(v);
    if (v is bool) return v.toString();
    if (v is String) return enumLike ? formatWardrobeEnumValue(v) : v;
    if (v is List) {
      return v.map(one).where((s) => s.isNotEmpty).join(', ');
    }
    if (v is Map) {
      return v.entries
          .map((e) => '${formatWardrobeEnumValue('${e.key}')}: ${one(e.value)}')
          .join(', ');
    }
    return v.toString();
  }

  return one(value);
}
