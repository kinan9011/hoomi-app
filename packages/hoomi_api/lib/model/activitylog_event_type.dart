//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ActivitylogEventType {
  /// Instantiate a new enum with the provided [value].
  const ActivitylogEventType._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const EventTypeCreated = ActivitylogEventType._(r'created');
  static const EventTypeDeleted = ActivitylogEventType._(r'deleted');
  static const EventTypeFieldChange = ActivitylogEventType._(r'field_change');
  static const EventTypeMove = ActivitylogEventType._(r'move');
  static const EventTypeConditionChange = ActivitylogEventType._(r'condition_change');

  /// List of all possible values in this [enum][ActivitylogEventType].
  static const values = <ActivitylogEventType>[
    EventTypeCreated,
    EventTypeDeleted,
    EventTypeFieldChange,
    EventTypeMove,
    EventTypeConditionChange,
  ];

  static ActivitylogEventType? fromJson(dynamic value) => ActivitylogEventTypeTypeTransformer().decode(value);

  static List<ActivitylogEventType> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ActivitylogEventType>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ActivitylogEventType.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ActivitylogEventType] to String,
/// and [decode] dynamic data back to [ActivitylogEventType].
class ActivitylogEventTypeTypeTransformer {
  factory ActivitylogEventTypeTypeTransformer() => _instance ??= const ActivitylogEventTypeTypeTransformer._();

  const ActivitylogEventTypeTypeTransformer._();

  String encode(ActivitylogEventType data) => data.value;

  /// Decodes a [dynamic value][data] to a ActivitylogEventType.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ActivitylogEventType? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'created': return ActivitylogEventType.EventTypeCreated;
        case r'deleted': return ActivitylogEventType.EventTypeDeleted;
        case r'field_change': return ActivitylogEventType.EventTypeFieldChange;
        case r'move': return ActivitylogEventType.EventTypeMove;
        case r'condition_change': return ActivitylogEventType.EventTypeConditionChange;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ActivitylogEventTypeTypeTransformer] instance.
  static ActivitylogEventTypeTypeTransformer? _instance;
}

