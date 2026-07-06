// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TagStat _$TagStatFromJson(Map<String, dynamic> json) {
  return _TagStat.fromJson(json);
}

/// @nodoc
mixin _$TagStat {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get total => throw _privateConstructorUsedError;

  /// Serializes this TagStat to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TagStat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TagStatCopyWith<TagStat> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagStatCopyWith<$Res> {
  factory $TagStatCopyWith(TagStat value, $Res Function(TagStat) then) =
      _$TagStatCopyWithImpl<$Res, TagStat>;
  @useResult
  $Res call({String id, String name, double total});
}

/// @nodoc
class _$TagStatCopyWithImpl<$Res, $Val extends TagStat>
    implements $TagStatCopyWith<$Res> {
  _$TagStatCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TagStat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? total = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TagStatImplCopyWith<$Res> implements $TagStatCopyWith<$Res> {
  factory _$$TagStatImplCopyWith(
    _$TagStatImpl value,
    $Res Function(_$TagStatImpl) then,
  ) = __$$TagStatImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, double total});
}

/// @nodoc
class __$$TagStatImplCopyWithImpl<$Res>
    extends _$TagStatCopyWithImpl<$Res, _$TagStatImpl>
    implements _$$TagStatImplCopyWith<$Res> {
  __$$TagStatImplCopyWithImpl(
    _$TagStatImpl _value,
    $Res Function(_$TagStatImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TagStat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? total = null}) {
    return _then(
      _$TagStatImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TagStatImpl implements _TagStat {
  const _$TagStatImpl({
    required this.id,
    required this.name,
    required this.total,
  });

  factory _$TagStatImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagStatImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final double total;

  @override
  String toString() {
    return 'TagStat(id: $id, name: $name, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagStatImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, total);

  /// Create a copy of TagStat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TagStatImplCopyWith<_$TagStatImpl> get copyWith =>
      __$$TagStatImplCopyWithImpl<_$TagStatImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TagStatImplToJson(this);
  }
}

abstract class _TagStat implements TagStat {
  const factory _TagStat({
    required final String id,
    required final String name,
    required final double total,
  }) = _$TagStatImpl;

  factory _TagStat.fromJson(Map<String, dynamic> json) = _$TagStatImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  double get total;

  /// Create a copy of TagStat
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TagStatImplCopyWith<_$TagStatImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocationStat _$LocationStatFromJson(Map<String, dynamic> json) {
  return _LocationStat.fromJson(json);
}

/// @nodoc
mixin _$LocationStat {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get total => throw _privateConstructorUsedError;

  /// Serializes this LocationStat to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationStat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationStatCopyWith<LocationStat> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationStatCopyWith<$Res> {
  factory $LocationStatCopyWith(
    LocationStat value,
    $Res Function(LocationStat) then,
  ) = _$LocationStatCopyWithImpl<$Res, LocationStat>;
  @useResult
  $Res call({String id, String name, double total});
}

/// @nodoc
class _$LocationStatCopyWithImpl<$Res, $Val extends LocationStat>
    implements $LocationStatCopyWith<$Res> {
  _$LocationStatCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationStat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? total = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocationStatImplCopyWith<$Res>
    implements $LocationStatCopyWith<$Res> {
  factory _$$LocationStatImplCopyWith(
    _$LocationStatImpl value,
    $Res Function(_$LocationStatImpl) then,
  ) = __$$LocationStatImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name, double total});
}

/// @nodoc
class __$$LocationStatImplCopyWithImpl<$Res>
    extends _$LocationStatCopyWithImpl<$Res, _$LocationStatImpl>
    implements _$$LocationStatImplCopyWith<$Res> {
  __$$LocationStatImplCopyWithImpl(
    _$LocationStatImpl _value,
    $Res Function(_$LocationStatImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocationStat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? total = null}) {
    return _then(
      _$LocationStatImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationStatImpl implements _LocationStat {
  const _$LocationStatImpl({
    required this.id,
    required this.name,
    required this.total,
  });

  factory _$LocationStatImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationStatImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final double total;

  @override
  String toString() {
    return 'LocationStat(id: $id, name: $name, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationStatImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, total);

  /// Create a copy of LocationStat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationStatImplCopyWith<_$LocationStatImpl> get copyWith =>
      __$$LocationStatImplCopyWithImpl<_$LocationStatImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationStatImplToJson(this);
  }
}

abstract class _LocationStat implements LocationStat {
  const factory _LocationStat({
    required final String id,
    required final String name,
    required final double total,
  }) = _$LocationStatImpl;

  factory _LocationStat.fromJson(Map<String, dynamic> json) =
      _$LocationStatImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  double get total;

  /// Create a copy of LocationStat
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationStatImplCopyWith<_$LocationStatImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ValueOverTimeEntry _$ValueOverTimeEntryFromJson(Map<String, dynamic> json) {
  return _ValueOverTimeEntry.fromJson(json);
}

/// @nodoc
mixin _$ValueOverTimeEntry {
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get date => throw _privateConstructorUsedError;
  double get value => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this ValueOverTimeEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ValueOverTimeEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ValueOverTimeEntryCopyWith<ValueOverTimeEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ValueOverTimeEntryCopyWith<$Res> {
  factory $ValueOverTimeEntryCopyWith(
    ValueOverTimeEntry value,
    $Res Function(ValueOverTimeEntry) then,
  ) = _$ValueOverTimeEntryCopyWithImpl<$Res, ValueOverTimeEntry>;
  @useResult
  $Res call({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? date,
    double value,
    String name,
  });
}

/// @nodoc
class _$ValueOverTimeEntryCopyWithImpl<$Res, $Val extends ValueOverTimeEntry>
    implements $ValueOverTimeEntryCopyWith<$Res> {
  _$ValueOverTimeEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ValueOverTimeEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? value = null,
    Object? name = null,
  }) {
    return _then(
      _value.copyWith(
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            value: null == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                      as double,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ValueOverTimeEntryImplCopyWith<$Res>
    implements $ValueOverTimeEntryCopyWith<$Res> {
  factory _$$ValueOverTimeEntryImplCopyWith(
    _$ValueOverTimeEntryImpl value,
    $Res Function(_$ValueOverTimeEntryImpl) then,
  ) = __$$ValueOverTimeEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? date,
    double value,
    String name,
  });
}

/// @nodoc
class __$$ValueOverTimeEntryImplCopyWithImpl<$Res>
    extends _$ValueOverTimeEntryCopyWithImpl<$Res, _$ValueOverTimeEntryImpl>
    implements _$$ValueOverTimeEntryImplCopyWith<$Res> {
  __$$ValueOverTimeEntryImplCopyWithImpl(
    _$ValueOverTimeEntryImpl _value,
    $Res Function(_$ValueOverTimeEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ValueOverTimeEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? value = null,
    Object? name = null,
  }) {
    return _then(
      _$ValueOverTimeEntryImpl(
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        value: null == value
            ? _value.value
            : value // ignore: cast_nullable_to_non_nullable
                  as double,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ValueOverTimeEntryImpl implements _ValueOverTimeEntry {
  const _$ValueOverTimeEntryImpl({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required this.date,
    required this.value,
    required this.name,
  });

  factory _$ValueOverTimeEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ValueOverTimeEntryImplFromJson(json);

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? date;
  @override
  final double value;
  @override
  final String name;

  @override
  String toString() {
    return 'ValueOverTimeEntry(date: $date, value: $value, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValueOverTimeEntryImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, value, name);

  /// Create a copy of ValueOverTimeEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ValueOverTimeEntryImplCopyWith<_$ValueOverTimeEntryImpl> get copyWith =>
      __$$ValueOverTimeEntryImplCopyWithImpl<_$ValueOverTimeEntryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ValueOverTimeEntryImplToJson(this);
  }
}

abstract class _ValueOverTimeEntry implements ValueOverTimeEntry {
  const factory _ValueOverTimeEntry({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required final DateTime? date,
    required final double value,
    required final String name,
  }) = _$ValueOverTimeEntryImpl;

  factory _ValueOverTimeEntry.fromJson(Map<String, dynamic> json) =
      _$ValueOverTimeEntryImpl.fromJson;

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get date;
  @override
  double get value;
  @override
  String get name;

  /// Create a copy of ValueOverTimeEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ValueOverTimeEntryImplCopyWith<_$ValueOverTimeEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ValueOverTime _$ValueOverTimeFromJson(Map<String, dynamic> json) {
  return _ValueOverTime.fromJson(json);
}

/// @nodoc
mixin _$ValueOverTime {
  @JsonKey(name: 'valueAtStart')
  double get priceAtStart => throw _privateConstructorUsedError;
  @JsonKey(name: 'valueAtEnd')
  double get priceAtEnd => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get start => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get end => throw _privateConstructorUsedError;
  List<ValueOverTimeEntry> get entries => throw _privateConstructorUsedError;

  /// Serializes this ValueOverTime to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ValueOverTime
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ValueOverTimeCopyWith<ValueOverTime> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ValueOverTimeCopyWith<$Res> {
  factory $ValueOverTimeCopyWith(
    ValueOverTime value,
    $Res Function(ValueOverTime) then,
  ) = _$ValueOverTimeCopyWithImpl<$Res, ValueOverTime>;
  @useResult
  $Res call({
    @JsonKey(name: 'valueAtStart') double priceAtStart,
    @JsonKey(name: 'valueAtEnd') double priceAtEnd,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? start,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? end,
    List<ValueOverTimeEntry> entries,
  });
}

/// @nodoc
class _$ValueOverTimeCopyWithImpl<$Res, $Val extends ValueOverTime>
    implements $ValueOverTimeCopyWith<$Res> {
  _$ValueOverTimeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ValueOverTime
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? priceAtStart = null,
    Object? priceAtEnd = null,
    Object? start = freezed,
    Object? end = freezed,
    Object? entries = null,
  }) {
    return _then(
      _value.copyWith(
            priceAtStart: null == priceAtStart
                ? _value.priceAtStart
                : priceAtStart // ignore: cast_nullable_to_non_nullable
                      as double,
            priceAtEnd: null == priceAtEnd
                ? _value.priceAtEnd
                : priceAtEnd // ignore: cast_nullable_to_non_nullable
                      as double,
            start: freezed == start
                ? _value.start
                : start // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            end: freezed == end
                ? _value.end
                : end // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            entries: null == entries
                ? _value.entries
                : entries // ignore: cast_nullable_to_non_nullable
                      as List<ValueOverTimeEntry>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ValueOverTimeImplCopyWith<$Res>
    implements $ValueOverTimeCopyWith<$Res> {
  factory _$$ValueOverTimeImplCopyWith(
    _$ValueOverTimeImpl value,
    $Res Function(_$ValueOverTimeImpl) then,
  ) = __$$ValueOverTimeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'valueAtStart') double priceAtStart,
    @JsonKey(name: 'valueAtEnd') double priceAtEnd,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? start,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? end,
    List<ValueOverTimeEntry> entries,
  });
}

/// @nodoc
class __$$ValueOverTimeImplCopyWithImpl<$Res>
    extends _$ValueOverTimeCopyWithImpl<$Res, _$ValueOverTimeImpl>
    implements _$$ValueOverTimeImplCopyWith<$Res> {
  __$$ValueOverTimeImplCopyWithImpl(
    _$ValueOverTimeImpl _value,
    $Res Function(_$ValueOverTimeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ValueOverTime
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? priceAtStart = null,
    Object? priceAtEnd = null,
    Object? start = freezed,
    Object? end = freezed,
    Object? entries = null,
  }) {
    return _then(
      _$ValueOverTimeImpl(
        priceAtStart: null == priceAtStart
            ? _value.priceAtStart
            : priceAtStart // ignore: cast_nullable_to_non_nullable
                  as double,
        priceAtEnd: null == priceAtEnd
            ? _value.priceAtEnd
            : priceAtEnd // ignore: cast_nullable_to_non_nullable
                  as double,
        start: freezed == start
            ? _value.start
            : start // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        end: freezed == end
            ? _value.end
            : end // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        entries: null == entries
            ? _value._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<ValueOverTimeEntry>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ValueOverTimeImpl implements _ValueOverTime {
  const _$ValueOverTimeImpl({
    @JsonKey(name: 'valueAtStart') required this.priceAtStart,
    @JsonKey(name: 'valueAtEnd') required this.priceAtEnd,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required this.start,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required this.end,
    final List<ValueOverTimeEntry> entries = const [],
  }) : _entries = entries;

  factory _$ValueOverTimeImpl.fromJson(Map<String, dynamic> json) =>
      _$$ValueOverTimeImplFromJson(json);

  @override
  @JsonKey(name: 'valueAtStart')
  final double priceAtStart;
  @override
  @JsonKey(name: 'valueAtEnd')
  final double priceAtEnd;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? start;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? end;
  final List<ValueOverTimeEntry> _entries;
  @override
  @JsonKey()
  List<ValueOverTimeEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  String toString() {
    return 'ValueOverTime(priceAtStart: $priceAtStart, priceAtEnd: $priceAtEnd, start: $start, end: $end, entries: $entries)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValueOverTimeImpl &&
            (identical(other.priceAtStart, priceAtStart) ||
                other.priceAtStart == priceAtStart) &&
            (identical(other.priceAtEnd, priceAtEnd) ||
                other.priceAtEnd == priceAtEnd) &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.end, end) || other.end == end) &&
            const DeepCollectionEquality().equals(other._entries, _entries));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    priceAtStart,
    priceAtEnd,
    start,
    end,
    const DeepCollectionEquality().hash(_entries),
  );

  /// Create a copy of ValueOverTime
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ValueOverTimeImplCopyWith<_$ValueOverTimeImpl> get copyWith =>
      __$$ValueOverTimeImplCopyWithImpl<_$ValueOverTimeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ValueOverTimeImplToJson(this);
  }
}

abstract class _ValueOverTime implements ValueOverTime {
  const factory _ValueOverTime({
    @JsonKey(name: 'valueAtStart') required final double priceAtStart,
    @JsonKey(name: 'valueAtEnd') required final double priceAtEnd,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required final DateTime? start,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required final DateTime? end,
    final List<ValueOverTimeEntry> entries,
  }) = _$ValueOverTimeImpl;

  factory _ValueOverTime.fromJson(Map<String, dynamic> json) =
      _$ValueOverTimeImpl.fromJson;

  @override
  @JsonKey(name: 'valueAtStart')
  double get priceAtStart;
  @override
  @JsonKey(name: 'valueAtEnd')
  double get priceAtEnd;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get start;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get end;
  @override
  List<ValueOverTimeEntry> get entries;

  /// Create a copy of ValueOverTime
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ValueOverTimeImplCopyWith<_$ValueOverTimeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MaintenanceCostByPeriod _$MaintenanceCostByPeriodFromJson(
  Map<String, dynamic> json,
) {
  return _MaintenanceCostByPeriod.fromJson(json);
}

/// @nodoc
mixin _$MaintenanceCostByPeriod {
  String get period => throw _privateConstructorUsedError;
  double get total => throw _privateConstructorUsedError;

  /// Serializes this MaintenanceCostByPeriod to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MaintenanceCostByPeriod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenanceCostByPeriodCopyWith<MaintenanceCostByPeriod> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenanceCostByPeriodCopyWith<$Res> {
  factory $MaintenanceCostByPeriodCopyWith(
    MaintenanceCostByPeriod value,
    $Res Function(MaintenanceCostByPeriod) then,
  ) = _$MaintenanceCostByPeriodCopyWithImpl<$Res, MaintenanceCostByPeriod>;
  @useResult
  $Res call({String period, double total});
}

/// @nodoc
class _$MaintenanceCostByPeriodCopyWithImpl<
  $Res,
  $Val extends MaintenanceCostByPeriod
>
    implements $MaintenanceCostByPeriodCopyWith<$Res> {
  _$MaintenanceCostByPeriodCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaintenanceCostByPeriod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? period = null, Object? total = null}) {
    return _then(
      _value.copyWith(
            period: null == period
                ? _value.period
                : period // ignore: cast_nullable_to_non_nullable
                      as String,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MaintenanceCostByPeriodImplCopyWith<$Res>
    implements $MaintenanceCostByPeriodCopyWith<$Res> {
  factory _$$MaintenanceCostByPeriodImplCopyWith(
    _$MaintenanceCostByPeriodImpl value,
    $Res Function(_$MaintenanceCostByPeriodImpl) then,
  ) = __$$MaintenanceCostByPeriodImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String period, double total});
}

/// @nodoc
class __$$MaintenanceCostByPeriodImplCopyWithImpl<$Res>
    extends
        _$MaintenanceCostByPeriodCopyWithImpl<
          $Res,
          _$MaintenanceCostByPeriodImpl
        >
    implements _$$MaintenanceCostByPeriodImplCopyWith<$Res> {
  __$$MaintenanceCostByPeriodImplCopyWithImpl(
    _$MaintenanceCostByPeriodImpl _value,
    $Res Function(_$MaintenanceCostByPeriodImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MaintenanceCostByPeriod
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? period = null, Object? total = null}) {
    return _then(
      _$MaintenanceCostByPeriodImpl(
        period: null == period
            ? _value.period
            : period // ignore: cast_nullable_to_non_nullable
                  as String,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MaintenanceCostByPeriodImpl implements _MaintenanceCostByPeriod {
  const _$MaintenanceCostByPeriodImpl({
    required this.period,
    required this.total,
  });

  factory _$MaintenanceCostByPeriodImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaintenanceCostByPeriodImplFromJson(json);

  @override
  final String period;
  @override
  final double total;

  @override
  String toString() {
    return 'MaintenanceCostByPeriod(period: $period, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenanceCostByPeriodImpl &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, period, total);

  /// Create a copy of MaintenanceCostByPeriod
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenanceCostByPeriodImplCopyWith<_$MaintenanceCostByPeriodImpl>
  get copyWith =>
      __$$MaintenanceCostByPeriodImplCopyWithImpl<
        _$MaintenanceCostByPeriodImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MaintenanceCostByPeriodImplToJson(this);
  }
}

abstract class _MaintenanceCostByPeriod implements MaintenanceCostByPeriod {
  const factory _MaintenanceCostByPeriod({
    required final String period,
    required final double total,
  }) = _$MaintenanceCostByPeriodImpl;

  factory _MaintenanceCostByPeriod.fromJson(Map<String, dynamic> json) =
      _$MaintenanceCostByPeriodImpl.fromJson;

  @override
  String get period;
  @override
  double get total;

  /// Create a copy of MaintenanceCostByPeriod
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenanceCostByPeriodImplCopyWith<_$MaintenanceCostByPeriodImpl>
  get copyWith => throw _privateConstructorUsedError;
}

LendingSummary _$LendingSummaryFromJson(Map<String, dynamic> json) {
  return _LendingSummary.fromJson(json);
}

/// @nodoc
mixin _$LendingSummary {
  String get id => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get borrowerName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lentDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get expectedReturnDate => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this LendingSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LendingSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LendingSummaryCopyWith<LendingSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LendingSummaryCopyWith<$Res> {
  factory $LendingSummaryCopyWith(
    LendingSummary value,
    $Res Function(LendingSummary) then,
  ) = _$LendingSummaryCopyWithImpl<$Res, LendingSummary>;
  @useResult
  $Res call({
    String id,
    String itemId,
    String borrowerName,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lentDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? expectedReturnDate,
    String? notes,
  });
}

/// @nodoc
class _$LendingSummaryCopyWithImpl<$Res, $Val extends LendingSummary>
    implements $LendingSummaryCopyWith<$Res> {
  _$LendingSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LendingSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? borrowerName = null,
    Object? lentDate = freezed,
    Object? expectedReturnDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            borrowerName: null == borrowerName
                ? _value.borrowerName
                : borrowerName // ignore: cast_nullable_to_non_nullable
                      as String,
            lentDate: freezed == lentDate
                ? _value.lentDate
                : lentDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            expectedReturnDate: freezed == expectedReturnDate
                ? _value.expectedReturnDate
                : expectedReturnDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LendingSummaryImplCopyWith<$Res>
    implements $LendingSummaryCopyWith<$Res> {
  factory _$$LendingSummaryImplCopyWith(
    _$LendingSummaryImpl value,
    $Res Function(_$LendingSummaryImpl) then,
  ) = __$$LendingSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String itemId,
    String borrowerName,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lentDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? expectedReturnDate,
    String? notes,
  });
}

/// @nodoc
class __$$LendingSummaryImplCopyWithImpl<$Res>
    extends _$LendingSummaryCopyWithImpl<$Res, _$LendingSummaryImpl>
    implements _$$LendingSummaryImplCopyWith<$Res> {
  __$$LendingSummaryImplCopyWithImpl(
    _$LendingSummaryImpl _value,
    $Res Function(_$LendingSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LendingSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? borrowerName = null,
    Object? lentDate = freezed,
    Object? expectedReturnDate = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$LendingSummaryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        borrowerName: null == borrowerName
            ? _value.borrowerName
            : borrowerName // ignore: cast_nullable_to_non_nullable
                  as String,
        lentDate: freezed == lentDate
            ? _value.lentDate
            : lentDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        expectedReturnDate: freezed == expectedReturnDate
            ? _value.expectedReturnDate
            : expectedReturnDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LendingSummaryImpl implements _LendingSummary {
  const _$LendingSummaryImpl({
    required this.id,
    required this.itemId,
    required this.borrowerName,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required this.lentDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.expectedReturnDate,
    this.notes,
  });

  factory _$LendingSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$LendingSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String itemId;
  @override
  final String borrowerName;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? lentDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? expectedReturnDate;
  @override
  final String? notes;

  @override
  String toString() {
    return 'LendingSummary(id: $id, itemId: $itemId, borrowerName: $borrowerName, lentDate: $lentDate, expectedReturnDate: $expectedReturnDate, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LendingSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.borrowerName, borrowerName) ||
                other.borrowerName == borrowerName) &&
            (identical(other.lentDate, lentDate) ||
                other.lentDate == lentDate) &&
            (identical(other.expectedReturnDate, expectedReturnDate) ||
                other.expectedReturnDate == expectedReturnDate) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemId,
    borrowerName,
    lentDate,
    expectedReturnDate,
    notes,
  );

  /// Create a copy of LendingSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LendingSummaryImplCopyWith<_$LendingSummaryImpl> get copyWith =>
      __$$LendingSummaryImplCopyWithImpl<_$LendingSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LendingSummaryImplToJson(this);
  }
}

abstract class _LendingSummary implements LendingSummary {
  const factory _LendingSummary({
    required final String id,
    required final String itemId,
    required final String borrowerName,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required final DateTime? lentDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? expectedReturnDate,
    final String? notes,
  }) = _$LendingSummaryImpl;

  factory _LendingSummary.fromJson(Map<String, dynamic> json) =
      _$LendingSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get itemId;
  @override
  String get borrowerName;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lentDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get expectedReturnDate;
  @override
  String? get notes;

  /// Create a copy of LendingSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LendingSummaryImplCopyWith<_$LendingSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ActiveLendingResponse _$ActiveLendingResponseFromJson(
  Map<String, dynamic> json,
) {
  return _ActiveLendingResponse.fromJson(json);
}

/// @nodoc
mixin _$ActiveLendingResponse {
  int get count => throw _privateConstructorUsedError;
  List<LendingSummary> get items => throw _privateConstructorUsedError;

  /// Serializes this ActiveLendingResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActiveLendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActiveLendingResponseCopyWith<ActiveLendingResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActiveLendingResponseCopyWith<$Res> {
  factory $ActiveLendingResponseCopyWith(
    ActiveLendingResponse value,
    $Res Function(ActiveLendingResponse) then,
  ) = _$ActiveLendingResponseCopyWithImpl<$Res, ActiveLendingResponse>;
  @useResult
  $Res call({int count, List<LendingSummary> items});
}

/// @nodoc
class _$ActiveLendingResponseCopyWithImpl<
  $Res,
  $Val extends ActiveLendingResponse
>
    implements $ActiveLendingResponseCopyWith<$Res> {
  _$ActiveLendingResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActiveLendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null, Object? items = null}) {
    return _then(
      _value.copyWith(
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<LendingSummary>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ActiveLendingResponseImplCopyWith<$Res>
    implements $ActiveLendingResponseCopyWith<$Res> {
  factory _$$ActiveLendingResponseImplCopyWith(
    _$ActiveLendingResponseImpl value,
    $Res Function(_$ActiveLendingResponseImpl) then,
  ) = __$$ActiveLendingResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int count, List<LendingSummary> items});
}

/// @nodoc
class __$$ActiveLendingResponseImplCopyWithImpl<$Res>
    extends
        _$ActiveLendingResponseCopyWithImpl<$Res, _$ActiveLendingResponseImpl>
    implements _$$ActiveLendingResponseImplCopyWith<$Res> {
  __$$ActiveLendingResponseImplCopyWithImpl(
    _$ActiveLendingResponseImpl _value,
    $Res Function(_$ActiveLendingResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActiveLendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null, Object? items = null}) {
    return _then(
      _$ActiveLendingResponseImpl(
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<LendingSummary>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ActiveLendingResponseImpl implements _ActiveLendingResponse {
  const _$ActiveLendingResponseImpl({
    required this.count,
    final List<LendingSummary> items = const [],
  }) : _items = items;

  factory _$ActiveLendingResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActiveLendingResponseImplFromJson(json);

  @override
  final int count;
  final List<LendingSummary> _items;
  @override
  @JsonKey()
  List<LendingSummary> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'ActiveLendingResponse(count: $count, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActiveLendingResponseImpl &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    count,
    const DeepCollectionEquality().hash(_items),
  );

  /// Create a copy of ActiveLendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActiveLendingResponseImplCopyWith<_$ActiveLendingResponseImpl>
  get copyWith =>
      __$$ActiveLendingResponseImplCopyWithImpl<_$ActiveLendingResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ActiveLendingResponseImplToJson(this);
  }
}

abstract class _ActiveLendingResponse implements ActiveLendingResponse {
  const factory _ActiveLendingResponse({
    required final int count,
    final List<LendingSummary> items,
  }) = _$ActiveLendingResponseImpl;

  factory _ActiveLendingResponse.fromJson(Map<String, dynamic> json) =
      _$ActiveLendingResponseImpl.fromJson;

  @override
  int get count;
  @override
  List<LendingSummary> get items;

  /// Create a copy of ActiveLendingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActiveLendingResponseImplCopyWith<_$ActiveLendingResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
