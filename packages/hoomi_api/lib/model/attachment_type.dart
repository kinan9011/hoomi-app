//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class AttachmentType {
  /// Instantiate a new enum with the provided [value].
  const AttachmentType._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const DefaultType = AttachmentType._(r'attachment');
  static const TypePhoto = AttachmentType._(r'photo');
  static const TypeManual = AttachmentType._(r'manual');
  static const TypeWarranty = AttachmentType._(r'warranty');
  static const TypeAttachment = AttachmentType._(r'attachment');
  static const TypeReceipt = AttachmentType._(r'receipt');
  static const TypeThumbnail = AttachmentType._(r'thumbnail');

  /// List of all possible values in this [enum][AttachmentType].
  static const values = <AttachmentType>[
    DefaultType,
    TypePhoto,
    TypeManual,
    TypeWarranty,
    TypeAttachment,
    TypeReceipt,
    TypeThumbnail,
  ];

  static AttachmentType? fromJson(dynamic value) => AttachmentTypeTypeTransformer().decode(value);

  static List<AttachmentType> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AttachmentType>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AttachmentType.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AttachmentType] to String,
/// and [decode] dynamic data back to [AttachmentType].
class AttachmentTypeTypeTransformer {
  factory AttachmentTypeTypeTransformer() => _instance ??= const AttachmentTypeTypeTransformer._();

  const AttachmentTypeTypeTransformer._();

  String encode(AttachmentType data) => data.value;

  /// Decodes a [dynamic value][data] to a AttachmentType.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AttachmentType? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'attachment': return AttachmentType.DefaultType;
        case r'photo': return AttachmentType.TypePhoto;
        case r'manual': return AttachmentType.TypeManual;
        case r'warranty': return AttachmentType.TypeWarranty;
        case r'attachment': return AttachmentType.TypeAttachment;
        case r'receipt': return AttachmentType.TypeReceipt;
        case r'thumbnail': return AttachmentType.TypeThumbnail;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AttachmentTypeTypeTransformer] instance.
  static AttachmentTypeTypeTransformer? _instance;
}

