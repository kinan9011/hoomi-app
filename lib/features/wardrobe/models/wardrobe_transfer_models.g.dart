// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_transfer_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardrobeImportCapabilities _$WardrobeImportCapabilitiesFromJson(
  Map<String, dynamic> json,
) => _WardrobeImportCapabilities(
  paste: json['paste'] as bool? ?? false,
  screenshot: json['screenshot'] as bool? ?? false,
  invoice: json['invoice'] as bool? ?? false,
  receipt: json['receipt'] as bool? ?? false,
  email: json['email'] as bool? ?? false,
  barcode: json['barcode'] as bool? ?? false,
  url: json['url'] as bool? ?? false,
  siteRules: json['site_rules'] as bool? ?? false,
);

Map<String, dynamic> _$WardrobeImportCapabilitiesToJson(
  _WardrobeImportCapabilities instance,
) => <String, dynamic>{
  'paste': instance.paste,
  'screenshot': instance.screenshot,
  'invoice': instance.invoice,
  'receipt': instance.receipt,
  'email': instance.email,
  'barcode': instance.barcode,
  'url': instance.url,
  'site_rules': instance.siteRules,
};

_WardrobeImportField _$WardrobeImportFieldFromJson(Map<String, dynamic> json) =>
    _WardrobeImportField(
      fieldKey: json['field_key'] as String,
      value: json['value'] as String,
      kind: json['kind'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$WardrobeImportFieldToJson(
  _WardrobeImportField instance,
) => <String, dynamic>{
  'field_key': instance.fieldKey,
  'value': instance.value,
  'kind': instance.kind,
  'status': instance.status,
};

_WardrobeUrlDiagnostics _$WardrobeUrlDiagnosticsFromJson(
  Map<String, dynamic> json,
) => _WardrobeUrlDiagnostics(
  contributors:
      (json['contributors'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  fieldsFilled: (json['fields_filled'] as num?)?.toInt() ?? 0,
  fieldsSupported: (json['fields_supported'] as num?)?.toInt() ?? 0,
  coveragePct: (json['coverage_pct'] as num?)?.toInt() ?? 0,
  sparse: json['sparse'] as bool? ?? false,
  outcome: json['outcome'] as String,
  finalUrl: json['final_url'] as String?,
);

Map<String, dynamic> _$WardrobeUrlDiagnosticsToJson(
  _WardrobeUrlDiagnostics instance,
) => <String, dynamic>{
  'contributors': instance.contributors,
  'fields_filled': instance.fieldsFilled,
  'fields_supported': instance.fieldsSupported,
  'coverage_pct': instance.coveragePct,
  'sparse': instance.sparse,
  'outcome': instance.outcome,
  'final_url': instance.finalUrl,
};

_WardrobeImportPreview _$WardrobeImportPreviewFromJson(
  Map<String, dynamic> json,
) => _WardrobeImportPreview(
  sourceId: json['source_id'] as String,
  sourceType: json['source_type'] as String? ?? '',
  sourceRef: json['source_ref'] as String? ?? '',
  fields:
      (json['fields'] as List<dynamic>?)
          ?.map((e) => WardrobeImportField.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  itemId: json['item_id'] as String?,
  unavailable: json['unavailable'] as bool? ?? false,
  unavailableReason: json['unavailable_reason'] as String? ?? '',
  urlDiagnostics: json['url_diagnostics'] == null
      ? null
      : WardrobeUrlDiagnostics.fromJson(
          json['url_diagnostics'] as Map<String, dynamic>,
        ),
  images:
      (json['images'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$WardrobeImportPreviewToJson(
  _WardrobeImportPreview instance,
) => <String, dynamic>{
  'source_id': instance.sourceId,
  'source_type': instance.sourceType,
  'source_ref': instance.sourceRef,
  'fields': instance.fields.map((e) => e.toJson()).toList(),
  'item_id': instance.itemId,
  'unavailable': instance.unavailable,
  'unavailable_reason': instance.unavailableReason,
  'url_diagnostics': instance.urlDiagnostics?.toJson(),
  'images': instance.images,
};

_WardrobeImportSiteRules _$WardrobeImportSiteRulesFromJson(
  Map<String, dynamic> json,
) => _WardrobeImportSiteRules(
  name: json['name'] as String? ?? '',
  brand: json['brand'] as String? ?? '',
  price: json['price'] as String? ?? '',
  color: json['color'] as String? ?? '',
  description: json['description'] as String? ?? '',
  images: json['images'] as String? ?? '',
  imageAttr: json['image_attr'] as String? ?? '',
);

Map<String, dynamic> _$WardrobeImportSiteRulesToJson(
  _WardrobeImportSiteRules instance,
) => <String, dynamic>{
  'name': instance.name,
  'brand': instance.brand,
  'price': instance.price,
  'color': instance.color,
  'description': instance.description,
  'images': instance.images,
  'image_attr': instance.imageAttr,
};

_WardrobeImportSite _$WardrobeImportSiteFromJson(Map<String, dynamic> json) =>
    _WardrobeImportSite(
      id: json['id'] as String? ?? '',
      domain: json['domain'] as String,
      label: json['label'] as String? ?? '',
      builtIn: json['built_in'] as bool? ?? false,
      rules: json['rules'] == null
          ? const WardrobeImportSiteRules()
          : WardrobeImportSiteRules.fromJson(
              json['rules'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$WardrobeImportSiteToJson(_WardrobeImportSite instance) =>
    <String, dynamic>{
      'id': instance.id,
      'domain': instance.domain,
      'label': instance.label,
      'built_in': instance.builtIn,
      'rules': instance.rules.toJson(),
    };

_WardrobeSpreadsheetRowError _$WardrobeSpreadsheetRowErrorFromJson(
  Map<String, dynamic> json,
) => _WardrobeSpreadsheetRowError(
  row: (json['row'] as num).toInt(),
  column: json['column'] as String,
  reason: json['reason'] as String,
);

Map<String, dynamic> _$WardrobeSpreadsheetRowErrorToJson(
  _WardrobeSpreadsheetRowError instance,
) => <String, dynamic>{
  'row': instance.row,
  'column': instance.column,
  'reason': instance.reason,
};

_WardrobeSpreadsheetImportedItem _$WardrobeSpreadsheetImportedItemFromJson(
  Map<String, dynamic> json,
) => _WardrobeSpreadsheetImportedItem(
  profileId: json['profile_id'] as String,
  itemId: json['item_id'] as String,
  name: json['name'] as String,
  photoId: json['photo_id'] as String?,
);

Map<String, dynamic> _$WardrobeSpreadsheetImportedItemToJson(
  _WardrobeSpreadsheetImportedItem instance,
) => <String, dynamic>{
  'profile_id': instance.profileId,
  'item_id': instance.itemId,
  'name': instance.name,
  'photo_id': instance.photoId,
};

_WardrobeSpreadsheetResult _$WardrobeSpreadsheetResultFromJson(
  Map<String, dynamic> json,
) => _WardrobeSpreadsheetResult(
  importSourceId: json['import_source_id'] as String,
  items:
      (json['items'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeSpreadsheetImportedItem.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList() ??
      const [],
  errors:
      (json['errors'] as List<dynamic>?)
          ?.map(
            (e) =>
                WardrobeSpreadsheetRowError.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  skippedRows:
      (json['skipped_rows'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
);

Map<String, dynamic> _$WardrobeSpreadsheetResultToJson(
  _WardrobeSpreadsheetResult instance,
) => <String, dynamic>{
  'import_source_id': instance.importSourceId,
  'items': instance.items.map((e) => e.toJson()).toList(),
  'errors': instance.errors.map((e) => e.toJson()).toList(),
  'skipped_rows': instance.skippedRows,
};

_WardrobeSharePolicy _$WardrobeSharePolicyFromJson(Map<String, dynamic> json) =>
    _WardrobeSharePolicy(
      redactPurchase: json['redact_purchase'] as bool? ?? true,
      redactPrivatePhotos: json['redact_private_photos'] as bool? ?? true,
      redactInternalNotes: json['redact_internal_notes'] as bool? ?? true,
      redactAiSuggestions: json['redact_ai_suggestions'] as bool? ?? true,
      redactSellData: json['redact_sell_data'] as bool? ?? true,
      redactLendData: json['redact_lend_data'] as bool? ?? true,
      redactExactTimestamps: json['redact_exact_timestamps'] as bool? ?? true,
      viewerLabel: json['viewer_label'] as String? ?? '',
    );

Map<String, dynamic> _$WardrobeSharePolicyToJson(
  _WardrobeSharePolicy instance,
) => <String, dynamic>{
  'redact_purchase': instance.redactPurchase,
  'redact_private_photos': instance.redactPrivatePhotos,
  'redact_internal_notes': instance.redactInternalNotes,
  'redact_ai_suggestions': instance.redactAiSuggestions,
  'redact_sell_data': instance.redactSellData,
  'redact_lend_data': instance.redactLendData,
  'redact_exact_timestamps': instance.redactExactTimestamps,
  'viewer_label': instance.viewerLabel,
};

_WardrobeShareCreateRequest _$WardrobeShareCreateRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeShareCreateRequest(
  itemIds: (json['item_ids'] as List<dynamic>).map((e) => e as String).toList(),
  recipientLabel: json['recipient_label'] as String,
  policy: WardrobeSharePolicy.fromJson(json['policy'] as Map<String, dynamic>),
  expiresAt: json['expires_at'] as String?,
);

Map<String, dynamic> _$WardrobeShareCreateRequestToJson(
  _WardrobeShareCreateRequest instance,
) => <String, dynamic>{
  'item_ids': instance.itemIds,
  'recipient_label': instance.recipientLabel,
  'policy': instance.policy.toJson(),
  'expires_at': instance.expiresAt,
};

_WardrobeShare _$WardrobeShareFromJson(Map<String, dynamic> json) =>
    _WardrobeShare(
      id: json['id'] as String,
      shareToken: json['share_token'] as String,
      recipientLabel: json['recipient_label'] as String,
      itemCount: (json['item_count'] as num?)?.toInt() ?? 0,
      expiresAt: json['expires_at'] as String?,
      revokedAt: json['revoked_at'] as String?,
      createdAt: json['created_at'] as String,
    );

Map<String, dynamic> _$WardrobeShareToJson(_WardrobeShare instance) =>
    <String, dynamic>{
      'id': instance.id,
      'share_token': instance.shareToken,
      'recipient_label': instance.recipientLabel,
      'item_count': instance.itemCount,
      'expires_at': instance.expiresAt,
      'revoked_at': instance.revokedAt,
      'created_at': instance.createdAt,
    };

_WardrobePublicShare _$WardrobePublicShareFromJson(Map<String, dynamic> json) =>
    _WardrobePublicShare(
      id: json['id'] as String,
      recipientLabel: json['recipient_label'] as String,
      policy: WardrobeSharePolicy.fromJson(
        json['policy'] as Map<String, dynamic>,
      ),
      expiresAt: json['expires_at'] as String?,
    );

Map<String, dynamic> _$WardrobePublicShareToJson(
  _WardrobePublicShare instance,
) => <String, dynamic>{
  'id': instance.id,
  'recipient_label': instance.recipientLabel,
  'policy': instance.policy.toJson(),
  'expires_at': instance.expiresAt,
};

_WardrobeRedactedPhoto _$WardrobeRedactedPhotoFromJson(
  Map<String, dynamic> json,
) => _WardrobeRedactedPhoto(
  id: json['id'] as String,
  url: json['url'] as String,
);

Map<String, dynamic> _$WardrobeRedactedPhotoToJson(
  _WardrobeRedactedPhoto instance,
) => <String, dynamic>{'id': instance.id, 'url': instance.url};

_WardrobeRedactedItem _$WardrobeRedactedItemFromJson(
  Map<String, dynamic> json,
) => _WardrobeRedactedItem(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  category: json['category'] as String?,
  categoryOther: json['category_other'] as String?,
  primaryColor: json['primary_color'] as String?,
  secondaryColors:
      (json['secondary_colors'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  pattern: json['pattern'] as String?,
  materials:
      (json['materials'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  sizeLabel: json['size_label'] as String?,
  sizeSystem: json['size_system'] as String?,
  fit: json['fit'] as String?,
  seasons:
      (json['seasons'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  occasions:
      (json['occasions'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  styleTags:
      (json['style_tags'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  photos:
      (json['photos'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeRedactedPhoto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  createdAt: json['created_at'] as String? ?? '',
);

Map<String, dynamic> _$WardrobeRedactedItemToJson(
  _WardrobeRedactedItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'category': instance.category,
  'category_other': instance.categoryOther,
  'primary_color': instance.primaryColor,
  'secondary_colors': instance.secondaryColors,
  'pattern': instance.pattern,
  'materials': instance.materials,
  'size_label': instance.sizeLabel,
  'size_system': instance.sizeSystem,
  'fit': instance.fit,
  'seasons': instance.seasons,
  'occasions': instance.occasions,
  'style_tags': instance.styleTags,
  'photos': instance.photos.map((e) => e.toJson()).toList(),
  'created_at': instance.createdAt,
};
