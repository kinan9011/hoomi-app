// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TagStat {

 String get id; String get name; double get total;
/// Create a copy of TagStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TagStatCopyWith<TagStat> get copyWith => _$TagStatCopyWithImpl<TagStat>(this as TagStat, _$identity);

  /// Serializes this TagStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TagStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TagStat&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TagStat;
  return Object.hash(runtimeType,_this.id,_this.name,_this.total);
}

@override
String toString() {
  final _this = this as TagStat;
  return 'TagStat(id: ${_this.id}, name: ${_this.name}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $TagStatCopyWith<$Res>  {
  factory $TagStatCopyWith(TagStat value, $Res Function(TagStat) _then) = _$TagStatCopyWithImpl;
@useResult
$Res call({
 String id, String name, double total
});




}
/// @nodoc
class _$TagStatCopyWithImpl<$Res>
    implements $TagStatCopyWith<$Res> {
  _$TagStatCopyWithImpl(this._self, this._then);

  final TagStat _self;
  final $Res Function(TagStat) _then;

/// Create a copy of TagStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? total = null,}) {
  return _then(TagStat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TagStat].
extension TagStatPatterns on TagStat {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TagStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TagStat() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TagStat value)  $default,){
final _that = this;
switch (_that) {
case _TagStat():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TagStat value)?  $default,){
final _that = this;
switch (_that) {
case _TagStat() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TagStat() when $default != null:
return $default(_that.id,_that.name,_that.total);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double total)  $default,) {final _that = this;
switch (_that) {
case _TagStat():
return $default(_that.id,_that.name,_that.total);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double total)?  $default,) {final _that = this;
switch (_that) {
case _TagStat() when $default != null:
return $default(_that.id,_that.name,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TagStat implements TagStat {
  const _TagStat({required this.id, required this.name, required this.total});
  factory _TagStat.fromJson(Map<String, dynamic> json) => _$TagStatFromJson(json);

@override final  String id;
@override final  String name;
@override final  double total;

/// Create a copy of TagStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TagStatCopyWith<_TagStat> get copyWith => __$TagStatCopyWithImpl<_TagStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TagStatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TagStat&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,total);
}

@override
String toString() {
    return 'TagStat(id: $id, name: $name, total: $total)';
}


}

/// @nodoc
abstract mixin class _$TagStatCopyWith<$Res> implements $TagStatCopyWith<$Res> {
  factory _$TagStatCopyWith(_TagStat value, $Res Function(_TagStat) _then) = __$TagStatCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double total
});




}
/// @nodoc
class __$TagStatCopyWithImpl<$Res>
    implements _$TagStatCopyWith<$Res> {
  __$TagStatCopyWithImpl(this._self, this._then);

  final _TagStat _self;
  final $Res Function(_TagStat) _then;

/// Create a copy of TagStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? total = null,}) {
  return _then(_TagStat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$LocationStat {

 String get id; String get name; double get total;
/// Create a copy of LocationStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationStatCopyWith<LocationStat> get copyWith => _$LocationStatCopyWithImpl<LocationStat>(this as LocationStat, _$identity);

  /// Serializes this LocationStat to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocationStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationStat&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocationStat;
  return Object.hash(runtimeType,_this.id,_this.name,_this.total);
}

@override
String toString() {
  final _this = this as LocationStat;
  return 'LocationStat(id: ${_this.id}, name: ${_this.name}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $LocationStatCopyWith<$Res>  {
  factory $LocationStatCopyWith(LocationStat value, $Res Function(LocationStat) _then) = _$LocationStatCopyWithImpl;
@useResult
$Res call({
 String id, String name, double total
});




}
/// @nodoc
class _$LocationStatCopyWithImpl<$Res>
    implements $LocationStatCopyWith<$Res> {
  _$LocationStatCopyWithImpl(this._self, this._then);

  final LocationStat _self;
  final $Res Function(LocationStat) _then;

/// Create a copy of LocationStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? total = null,}) {
  return _then(LocationStat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationStat].
extension LocationStatPatterns on LocationStat {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationStat() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationStat value)  $default,){
final _that = this;
switch (_that) {
case _LocationStat():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationStat value)?  $default,){
final _that = this;
switch (_that) {
case _LocationStat() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationStat() when $default != null:
return $default(_that.id,_that.name,_that.total);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double total)  $default,) {final _that = this;
switch (_that) {
case _LocationStat():
return $default(_that.id,_that.name,_that.total);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double total)?  $default,) {final _that = this;
switch (_that) {
case _LocationStat() when $default != null:
return $default(_that.id,_that.name,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocationStat implements LocationStat {
  const _LocationStat({required this.id, required this.name, required this.total});
  factory _LocationStat.fromJson(Map<String, dynamic> json) => _$LocationStatFromJson(json);

@override final  String id;
@override final  String name;
@override final  double total;

/// Create a copy of LocationStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationStatCopyWith<_LocationStat> get copyWith => __$LocationStatCopyWithImpl<_LocationStat>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocationStatToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationStat&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,total);
}

@override
String toString() {
    return 'LocationStat(id: $id, name: $name, total: $total)';
}


}

/// @nodoc
abstract mixin class _$LocationStatCopyWith<$Res> implements $LocationStatCopyWith<$Res> {
  factory _$LocationStatCopyWith(_LocationStat value, $Res Function(_LocationStat) _then) = __$LocationStatCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double total
});




}
/// @nodoc
class __$LocationStatCopyWithImpl<$Res>
    implements _$LocationStatCopyWith<$Res> {
  __$LocationStatCopyWithImpl(this._self, this._then);

  final _LocationStat _self;
  final $Res Function(_LocationStat) _then;

/// Create a copy of LocationStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? total = null,}) {
  return _then(_LocationStat(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ValueOverTimeEntry {

@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get date; double get value; String get name;
/// Create a copy of ValueOverTimeEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValueOverTimeEntryCopyWith<ValueOverTimeEntry> get copyWith => _$ValueOverTimeEntryCopyWithImpl<ValueOverTimeEntry>(this as ValueOverTimeEntry, _$identity);

  /// Serializes this ValueOverTimeEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ValueOverTimeEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValueOverTimeEntry&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ValueOverTimeEntry;
  return Object.hash(runtimeType,_this.date,_this.value,_this.name);
}

@override
String toString() {
  final _this = this as ValueOverTimeEntry;
  return 'ValueOverTimeEntry(date: ${_this.date}, value: ${_this.value}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $ValueOverTimeEntryCopyWith<$Res>  {
  factory $ValueOverTimeEntryCopyWith(ValueOverTimeEntry value, $Res Function(ValueOverTimeEntry) _then) = _$ValueOverTimeEntryCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? date, double value, String name
});




}
/// @nodoc
class _$ValueOverTimeEntryCopyWithImpl<$Res>
    implements $ValueOverTimeEntryCopyWith<$Res> {
  _$ValueOverTimeEntryCopyWithImpl(this._self, this._then);

  final ValueOverTimeEntry _self;
  final $Res Function(ValueOverTimeEntry) _then;

/// Create a copy of ValueOverTimeEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = freezed,Object? value = null,Object? name = null,}) {
  return _then(ValueOverTimeEntry(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ValueOverTimeEntry].
extension ValueOverTimeEntryPatterns on ValueOverTimeEntry {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ValueOverTimeEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ValueOverTimeEntry() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ValueOverTimeEntry value)  $default,){
final _that = this;
switch (_that) {
case _ValueOverTimeEntry():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ValueOverTimeEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ValueOverTimeEntry() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? date,  double value,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ValueOverTimeEntry() when $default != null:
return $default(_that.date,_that.value,_that.name);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? date,  double value,  String name)  $default,) {final _that = this;
switch (_that) {
case _ValueOverTimeEntry():
return $default(_that.date,_that.value,_that.name);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? date,  double value,  String name)?  $default,) {final _that = this;
switch (_that) {
case _ValueOverTimeEntry() when $default != null:
return $default(_that.date,_that.value,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ValueOverTimeEntry implements ValueOverTimeEntry {
  const _ValueOverTimeEntry({@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) required this.date, required this.value, required this.name});
  factory _ValueOverTimeEntry.fromJson(Map<String, dynamic> json) => _$ValueOverTimeEntryFromJson(json);

@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? date;
@override final  double value;
@override final  String name;

/// Create a copy of ValueOverTimeEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ValueOverTimeEntryCopyWith<_ValueOverTimeEntry> get copyWith => __$ValueOverTimeEntryCopyWithImpl<_ValueOverTimeEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ValueOverTimeEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ValueOverTimeEntry&&(identical(other.date, date) || other.date == date)&&(identical(other.value, value) || other.value == value)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,value,name);
}

@override
String toString() {
    return 'ValueOverTimeEntry(date: $date, value: $value, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ValueOverTimeEntryCopyWith<$Res> implements $ValueOverTimeEntryCopyWith<$Res> {
  factory _$ValueOverTimeEntryCopyWith(_ValueOverTimeEntry value, $Res Function(_ValueOverTimeEntry) _then) = __$ValueOverTimeEntryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? date, double value, String name
});




}
/// @nodoc
class __$ValueOverTimeEntryCopyWithImpl<$Res>
    implements _$ValueOverTimeEntryCopyWith<$Res> {
  __$ValueOverTimeEntryCopyWithImpl(this._self, this._then);

  final _ValueOverTimeEntry _self;
  final $Res Function(_ValueOverTimeEntry) _then;

/// Create a copy of ValueOverTimeEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = freezed,Object? value = null,Object? name = null,}) {
  return _then(_ValueOverTimeEntry(
date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ValueOverTime {

@JsonKey(name: 'valueAtStart') double get priceAtStart;@JsonKey(name: 'valueAtEnd') double get priceAtEnd;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get start;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get end; List<ValueOverTimeEntry> get entries;
/// Create a copy of ValueOverTime
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValueOverTimeCopyWith<ValueOverTime> get copyWith => _$ValueOverTimeCopyWithImpl<ValueOverTime>(this as ValueOverTime, _$identity);

  /// Serializes this ValueOverTime to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ValueOverTime;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValueOverTime&&(identical(other.priceAtStart, _this.priceAtStart) || other.priceAtStart == _this.priceAtStart)&&(identical(other.priceAtEnd, _this.priceAtEnd) || other.priceAtEnd == _this.priceAtEnd)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&const DeepCollectionEquality().equals(other.entries, _this.entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ValueOverTime;
  return Object.hash(runtimeType,_this.priceAtStart,_this.priceAtEnd,_this.start,_this.end,const DeepCollectionEquality().hash(_this.entries));
}

@override
String toString() {
  final _this = this as ValueOverTime;
  return 'ValueOverTime(priceAtStart: ${_this.priceAtStart}, priceAtEnd: ${_this.priceAtEnd}, start: ${_this.start}, end: ${_this.end}, entries: ${_this.entries})';
}


}

/// @nodoc
abstract mixin class $ValueOverTimeCopyWith<$Res>  {
  factory $ValueOverTimeCopyWith(ValueOverTime value, $Res Function(ValueOverTime) _then) = _$ValueOverTimeCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'valueAtStart') double priceAtStart,@JsonKey(name: 'valueAtEnd') double priceAtEnd,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? start,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? end, List<ValueOverTimeEntry> entries
});




}
/// @nodoc
class _$ValueOverTimeCopyWithImpl<$Res>
    implements $ValueOverTimeCopyWith<$Res> {
  _$ValueOverTimeCopyWithImpl(this._self, this._then);

  final ValueOverTime _self;
  final $Res Function(ValueOverTime) _then;

/// Create a copy of ValueOverTime
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? priceAtStart = null,Object? priceAtEnd = null,Object? start = freezed,Object? end = freezed,Object? entries = null,}) {
  return _then(ValueOverTime(
priceAtStart: null == priceAtStart ? _self.priceAtStart : priceAtStart // ignore: cast_nullable_to_non_nullable
as double,priceAtEnd: null == priceAtEnd ? _self.priceAtEnd : priceAtEnd // ignore: cast_nullable_to_non_nullable
as double,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<ValueOverTimeEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [ValueOverTime].
extension ValueOverTimePatterns on ValueOverTime {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ValueOverTime value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ValueOverTime() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ValueOverTime value)  $default,){
final _that = this;
switch (_that) {
case _ValueOverTime():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ValueOverTime value)?  $default,){
final _that = this;
switch (_that) {
case _ValueOverTime() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'valueAtStart')  double priceAtStart, @JsonKey(name: 'valueAtEnd')  double priceAtEnd, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? start, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? end,  List<ValueOverTimeEntry> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ValueOverTime() when $default != null:
return $default(_that.priceAtStart,_that.priceAtEnd,_that.start,_that.end,_that.entries);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'valueAtStart')  double priceAtStart, @JsonKey(name: 'valueAtEnd')  double priceAtEnd, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? start, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? end,  List<ValueOverTimeEntry> entries)  $default,) {final _that = this;
switch (_that) {
case _ValueOverTime():
return $default(_that.priceAtStart,_that.priceAtEnd,_that.start,_that.end,_that.entries);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'valueAtStart')  double priceAtStart, @JsonKey(name: 'valueAtEnd')  double priceAtEnd, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? start, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? end,  List<ValueOverTimeEntry> entries)?  $default,) {final _that = this;
switch (_that) {
case _ValueOverTime() when $default != null:
return $default(_that.priceAtStart,_that.priceAtEnd,_that.start,_that.end,_that.entries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ValueOverTime implements ValueOverTime {
  const _ValueOverTime({@JsonKey(name: 'valueAtStart') required this.priceAtStart, @JsonKey(name: 'valueAtEnd') required this.priceAtEnd, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) required this.start, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) required this.end,  List<ValueOverTimeEntry> entries = const []}): _entries = entries;
  factory _ValueOverTime.fromJson(Map<String, dynamic> json) => _$ValueOverTimeFromJson(json);

@override@JsonKey(name: 'valueAtStart') final  double priceAtStart;
@override@JsonKey(name: 'valueAtEnd') final  double priceAtEnd;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? start;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? end;
 final  List<ValueOverTimeEntry> _entries;
@override@JsonKey() List<ValueOverTimeEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


/// Create a copy of ValueOverTime
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ValueOverTimeCopyWith<_ValueOverTime> get copyWith => __$ValueOverTimeCopyWithImpl<_ValueOverTime>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ValueOverTimeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ValueOverTime&&(identical(other.priceAtStart, priceAtStart) || other.priceAtStart == priceAtStart)&&(identical(other.priceAtEnd, priceAtEnd) || other.priceAtEnd == priceAtEnd)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&const DeepCollectionEquality().equals(other.entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,priceAtStart,priceAtEnd,start,end,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'ValueOverTime(priceAtStart: $priceAtStart, priceAtEnd: $priceAtEnd, start: $start, end: $end, entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$ValueOverTimeCopyWith<$Res> implements $ValueOverTimeCopyWith<$Res> {
  factory _$ValueOverTimeCopyWith(_ValueOverTime value, $Res Function(_ValueOverTime) _then) = __$ValueOverTimeCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'valueAtStart') double priceAtStart,@JsonKey(name: 'valueAtEnd') double priceAtEnd,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? start,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? end, List<ValueOverTimeEntry> entries
});




}
/// @nodoc
class __$ValueOverTimeCopyWithImpl<$Res>
    implements _$ValueOverTimeCopyWith<$Res> {
  __$ValueOverTimeCopyWithImpl(this._self, this._then);

  final _ValueOverTime _self;
  final $Res Function(_ValueOverTime) _then;

/// Create a copy of ValueOverTime
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? priceAtStart = null,Object? priceAtEnd = null,Object? start = freezed,Object? end = freezed,Object? entries = null,}) {
  return _then(_ValueOverTime(
priceAtStart: null == priceAtStart ? _self.priceAtStart : priceAtStart // ignore: cast_nullable_to_non_nullable
as double,priceAtEnd: null == priceAtEnd ? _self.priceAtEnd : priceAtEnd // ignore: cast_nullable_to_non_nullable
as double,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<ValueOverTimeEntry>,
  ));
}


}


/// @nodoc
mixin _$MaintenanceCostByPeriod {

 String get period; double get total;
/// Create a copy of MaintenanceCostByPeriod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceCostByPeriodCopyWith<MaintenanceCostByPeriod> get copyWith => _$MaintenanceCostByPeriodCopyWithImpl<MaintenanceCostByPeriod>(this as MaintenanceCostByPeriod, _$identity);

  /// Serializes this MaintenanceCostByPeriod to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MaintenanceCostByPeriod;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceCostByPeriod&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MaintenanceCostByPeriod;
  return Object.hash(runtimeType,_this.period,_this.total);
}

@override
String toString() {
  final _this = this as MaintenanceCostByPeriod;
  return 'MaintenanceCostByPeriod(period: ${_this.period}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $MaintenanceCostByPeriodCopyWith<$Res>  {
  factory $MaintenanceCostByPeriodCopyWith(MaintenanceCostByPeriod value, $Res Function(MaintenanceCostByPeriod) _then) = _$MaintenanceCostByPeriodCopyWithImpl;
@useResult
$Res call({
 String period, double total
});




}
/// @nodoc
class _$MaintenanceCostByPeriodCopyWithImpl<$Res>
    implements $MaintenanceCostByPeriodCopyWith<$Res> {
  _$MaintenanceCostByPeriodCopyWithImpl(this._self, this._then);

  final MaintenanceCostByPeriod _self;
  final $Res Function(MaintenanceCostByPeriod) _then;

/// Create a copy of MaintenanceCostByPeriod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? period = null,Object? total = null,}) {
  return _then(MaintenanceCostByPeriod(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceCostByPeriod].
extension MaintenanceCostByPeriodPatterns on MaintenanceCostByPeriod {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceCostByPeriod value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceCostByPeriod() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceCostByPeriod value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceCostByPeriod():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceCostByPeriod value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceCostByPeriod() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String period,  double total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceCostByPeriod() when $default != null:
return $default(_that.period,_that.total);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String period,  double total)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceCostByPeriod():
return $default(_that.period,_that.total);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String period,  double total)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceCostByPeriod() when $default != null:
return $default(_that.period,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceCostByPeriod implements MaintenanceCostByPeriod {
  const _MaintenanceCostByPeriod({required this.period, required this.total});
  factory _MaintenanceCostByPeriod.fromJson(Map<String, dynamic> json) => _$MaintenanceCostByPeriodFromJson(json);

@override final  String period;
@override final  double total;

/// Create a copy of MaintenanceCostByPeriod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceCostByPeriodCopyWith<_MaintenanceCostByPeriod> get copyWith => __$MaintenanceCostByPeriodCopyWithImpl<_MaintenanceCostByPeriod>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceCostByPeriodToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceCostByPeriod&&(identical(other.period, period) || other.period == period)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,period,total);
}

@override
String toString() {
    return 'MaintenanceCostByPeriod(period: $period, total: $total)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceCostByPeriodCopyWith<$Res> implements $MaintenanceCostByPeriodCopyWith<$Res> {
  factory _$MaintenanceCostByPeriodCopyWith(_MaintenanceCostByPeriod value, $Res Function(_MaintenanceCostByPeriod) _then) = __$MaintenanceCostByPeriodCopyWithImpl;
@override @useResult
$Res call({
 String period, double total
});




}
/// @nodoc
class __$MaintenanceCostByPeriodCopyWithImpl<$Res>
    implements _$MaintenanceCostByPeriodCopyWith<$Res> {
  __$MaintenanceCostByPeriodCopyWithImpl(this._self, this._then);

  final _MaintenanceCostByPeriod _self;
  final $Res Function(_MaintenanceCostByPeriod) _then;

/// Create a copy of MaintenanceCostByPeriod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? total = null,}) {
  return _then(_MaintenanceCostByPeriod(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as String,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$LendingSummary {

 String get id; String get itemId; String get borrowerName;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get lentDate;@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? get expectedReturnDate; String? get notes;
/// Create a copy of LendingSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LendingSummaryCopyWith<LendingSummary> get copyWith => _$LendingSummaryCopyWithImpl<LendingSummary>(this as LendingSummary, _$identity);

  /// Serializes this LendingSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LendingSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LendingSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.itemId, _this.itemId) || other.itemId == _this.itemId)&&(identical(other.borrowerName, _this.borrowerName) || other.borrowerName == _this.borrowerName)&&(identical(other.lentDate, _this.lentDate) || other.lentDate == _this.lentDate)&&(identical(other.expectedReturnDate, _this.expectedReturnDate) || other.expectedReturnDate == _this.expectedReturnDate)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LendingSummary;
  return Object.hash(runtimeType,_this.id,_this.itemId,_this.borrowerName,_this.lentDate,_this.expectedReturnDate,_this.notes);
}

@override
String toString() {
  final _this = this as LendingSummary;
  return 'LendingSummary(id: ${_this.id}, itemId: ${_this.itemId}, borrowerName: ${_this.borrowerName}, lentDate: ${_this.lentDate}, expectedReturnDate: ${_this.expectedReturnDate}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $LendingSummaryCopyWith<$Res>  {
  factory $LendingSummaryCopyWith(LendingSummary value, $Res Function(LendingSummary) _then) = _$LendingSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String itemId, String borrowerName,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? lentDate,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? expectedReturnDate, String? notes
});




}
/// @nodoc
class _$LendingSummaryCopyWithImpl<$Res>
    implements $LendingSummaryCopyWith<$Res> {
  _$LendingSummaryCopyWithImpl(this._self, this._then);

  final LendingSummary _self;
  final $Res Function(LendingSummary) _then;

/// Create a copy of LendingSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? itemId = null,Object? borrowerName = null,Object? lentDate = freezed,Object? expectedReturnDate = freezed,Object? notes = freezed,}) {
  return _then(LendingSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,borrowerName: null == borrowerName ? _self.borrowerName : borrowerName // ignore: cast_nullable_to_non_nullable
as String,lentDate: freezed == lentDate ? _self.lentDate : lentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,expectedReturnDate: freezed == expectedReturnDate ? _self.expectedReturnDate : expectedReturnDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LendingSummary].
extension LendingSummaryPatterns on LendingSummary {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LendingSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LendingSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LendingSummary value)  $default,){
final _that = this;
switch (_that) {
case _LendingSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LendingSummary value)?  $default,){
final _that = this;
switch (_that) {
case _LendingSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String itemId,  String borrowerName, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? lentDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expectedReturnDate,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LendingSummary() when $default != null:
return $default(_that.id,_that.itemId,_that.borrowerName,_that.lentDate,_that.expectedReturnDate,_that.notes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String itemId,  String borrowerName, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? lentDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expectedReturnDate,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _LendingSummary():
return $default(_that.id,_that.itemId,_that.borrowerName,_that.lentDate,_that.expectedReturnDate,_that.notes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String itemId,  String borrowerName, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? lentDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)  DateTime? expectedReturnDate,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _LendingSummary() when $default != null:
return $default(_that.id,_that.itemId,_that.borrowerName,_that.lentDate,_that.expectedReturnDate,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LendingSummary implements LendingSummary {
  const _LendingSummary({required this.id, required this.itemId, required this.borrowerName, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) required this.lentDate, @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) this.expectedReturnDate, this.notes});
  factory _LendingSummary.fromJson(Map<String, dynamic> json) => _$LendingSummaryFromJson(json);

@override final  String id;
@override final  String itemId;
@override final  String borrowerName;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? lentDate;
@override@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) final  DateTime? expectedReturnDate;
@override final  String? notes;

/// Create a copy of LendingSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LendingSummaryCopyWith<_LendingSummary> get copyWith => __$LendingSummaryCopyWithImpl<_LendingSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LendingSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LendingSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.itemId, itemId) || other.itemId == itemId)&&(identical(other.borrowerName, borrowerName) || other.borrowerName == borrowerName)&&(identical(other.lentDate, lentDate) || other.lentDate == lentDate)&&(identical(other.expectedReturnDate, expectedReturnDate) || other.expectedReturnDate == expectedReturnDate)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,itemId,borrowerName,lentDate,expectedReturnDate,notes);
}

@override
String toString() {
    return 'LendingSummary(id: $id, itemId: $itemId, borrowerName: $borrowerName, lentDate: $lentDate, expectedReturnDate: $expectedReturnDate, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$LendingSummaryCopyWith<$Res> implements $LendingSummaryCopyWith<$Res> {
  factory _$LendingSummaryCopyWith(_LendingSummary value, $Res Function(_LendingSummary) _then) = __$LendingSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String itemId, String borrowerName,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? lentDate,@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull) DateTime? expectedReturnDate, String? notes
});




}
/// @nodoc
class __$LendingSummaryCopyWithImpl<$Res>
    implements _$LendingSummaryCopyWith<$Res> {
  __$LendingSummaryCopyWithImpl(this._self, this._then);

  final _LendingSummary _self;
  final $Res Function(_LendingSummary) _then;

/// Create a copy of LendingSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? itemId = null,Object? borrowerName = null,Object? lentDate = freezed,Object? expectedReturnDate = freezed,Object? notes = freezed,}) {
  return _then(_LendingSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,itemId: null == itemId ? _self.itemId : itemId // ignore: cast_nullable_to_non_nullable
as String,borrowerName: null == borrowerName ? _self.borrowerName : borrowerName // ignore: cast_nullable_to_non_nullable
as String,lentDate: freezed == lentDate ? _self.lentDate : lentDate // ignore: cast_nullable_to_non_nullable
as DateTime?,expectedReturnDate: freezed == expectedReturnDate ? _self.expectedReturnDate : expectedReturnDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ActiveLendingResponse {

 int get count; List<LendingSummary> get items;
/// Create a copy of ActiveLendingResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveLendingResponseCopyWith<ActiveLendingResponse> get copyWith => _$ActiveLendingResponseCopyWithImpl<ActiveLendingResponse>(this as ActiveLendingResponse, _$identity);

  /// Serializes this ActiveLendingResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActiveLendingResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveLendingResponse&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActiveLendingResponse;
  return Object.hash(runtimeType,_this.count,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as ActiveLendingResponse;
  return 'ActiveLendingResponse(count: ${_this.count}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $ActiveLendingResponseCopyWith<$Res>  {
  factory $ActiveLendingResponseCopyWith(ActiveLendingResponse value, $Res Function(ActiveLendingResponse) _then) = _$ActiveLendingResponseCopyWithImpl;
@useResult
$Res call({
 int count, List<LendingSummary> items
});




}
/// @nodoc
class _$ActiveLendingResponseCopyWithImpl<$Res>
    implements $ActiveLendingResponseCopyWith<$Res> {
  _$ActiveLendingResponseCopyWithImpl(this._self, this._then);

  final ActiveLendingResponse _self;
  final $Res Function(ActiveLendingResponse) _then;

/// Create a copy of ActiveLendingResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? items = null,}) {
  return _then(ActiveLendingResponse(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<LendingSummary>,
  ));
}

}


/// Adds pattern-matching-related methods to [ActiveLendingResponse].
extension ActiveLendingResponsePatterns on ActiveLendingResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveLendingResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveLendingResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveLendingResponse value)  $default,){
final _that = this;
switch (_that) {
case _ActiveLendingResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveLendingResponse value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveLendingResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<LendingSummary> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveLendingResponse() when $default != null:
return $default(_that.count,_that.items);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<LendingSummary> items)  $default,) {final _that = this;
switch (_that) {
case _ActiveLendingResponse():
return $default(_that.count,_that.items);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<LendingSummary> items)?  $default,) {final _that = this;
switch (_that) {
case _ActiveLendingResponse() when $default != null:
return $default(_that.count,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActiveLendingResponse implements ActiveLendingResponse {
  const _ActiveLendingResponse({required this.count,  List<LendingSummary> items = const []}): _items = items;
  factory _ActiveLendingResponse.fromJson(Map<String, dynamic> json) => _$ActiveLendingResponseFromJson(json);

@override final  int count;
 final  List<LendingSummary> _items;
@override@JsonKey() List<LendingSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ActiveLendingResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveLendingResponseCopyWith<_ActiveLendingResponse> get copyWith => __$ActiveLendingResponseCopyWithImpl<_ActiveLendingResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActiveLendingResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveLendingResponse&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'ActiveLendingResponse(count: $count, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ActiveLendingResponseCopyWith<$Res> implements $ActiveLendingResponseCopyWith<$Res> {
  factory _$ActiveLendingResponseCopyWith(_ActiveLendingResponse value, $Res Function(_ActiveLendingResponse) _then) = __$ActiveLendingResponseCopyWithImpl;
@override @useResult
$Res call({
 int count, List<LendingSummary> items
});




}
/// @nodoc
class __$ActiveLendingResponseCopyWithImpl<$Res>
    implements _$ActiveLendingResponseCopyWith<$Res> {
  __$ActiveLendingResponseCopyWithImpl(this._self, this._then);

  final _ActiveLendingResponse _self;
  final $Res Function(_ActiveLendingResponse) _then;

/// Create a copy of ActiveLendingResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? items = null,}) {
  return _then(_ActiveLendingResponse(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<LendingSummary>,
  ));
}


}

// dart format on
