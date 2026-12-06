// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shell_layout.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomeBlock {

 String get id; HomeBlockKind get kind;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) HomeBlockSize? get size;/// Widget span the user dragged it to, in grid cells; null = [size]'s
/// default (4 or 8 columns, the widget's own rows).
 int? get cols; int? get rows;/// Cell resolution [cols] / [rows] were saved at. null = the original
/// coarse grid (half as many cells); 2 = the current fine grid. Lets old
/// layouts keep their look without rewriting them.
 int? get grid;
/// Create a copy of HomeBlock
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeBlockCopyWith<HomeBlock> get copyWith => _$HomeBlockCopyWithImpl<HomeBlock>(this as HomeBlock, _$identity);

  /// Serializes this HomeBlock to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeBlock;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeBlock&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.cols, _this.cols) || other.cols == _this.cols)&&(identical(other.rows, _this.rows) || other.rows == _this.rows)&&(identical(other.grid, _this.grid) || other.grid == _this.grid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeBlock;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.size,_this.cols,_this.rows,_this.grid);
}

@override
String toString() {
  final _this = this as HomeBlock;
  return 'HomeBlock(id: ${_this.id}, kind: ${_this.kind}, size: ${_this.size}, cols: ${_this.cols}, rows: ${_this.rows}, grid: ${_this.grid})';
}


}

/// @nodoc
abstract mixin class $HomeBlockCopyWith<$Res>  {
  factory $HomeBlockCopyWith(HomeBlock value, $Res Function(HomeBlock) _then) = _$HomeBlockCopyWithImpl;
@useResult
$Res call({
 String id, HomeBlockKind kind,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) HomeBlockSize? size, int? cols, int? rows, int? grid
});




}
/// @nodoc
class _$HomeBlockCopyWithImpl<$Res>
    implements $HomeBlockCopyWith<$Res> {
  _$HomeBlockCopyWithImpl(this._self, this._then);

  final HomeBlock _self;
  final $Res Function(HomeBlock) _then;

/// Create a copy of HomeBlock
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? size = freezed,Object? cols = freezed,Object? rows = freezed,Object? grid = freezed,}) {
  return _then(HomeBlock(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as HomeBlockKind,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as HomeBlockSize?,cols: freezed == cols ? _self.cols : cols // ignore: cast_nullable_to_non_nullable
as int?,rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int?,grid: freezed == grid ? _self.grid : grid // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeBlock].
extension HomeBlockPatterns on HomeBlock {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeBlock value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeBlock() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeBlock value)  $default,){
final _that = this;
switch (_that) {
case _HomeBlock():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeBlock value)?  $default,){
final _that = this;
switch (_that) {
case _HomeBlock() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  HomeBlockKind kind, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  HomeBlockSize? size,  int? cols,  int? rows,  int? grid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeBlock() when $default != null:
return $default(_that.id,_that.kind,_that.size,_that.cols,_that.rows,_that.grid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  HomeBlockKind kind, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  HomeBlockSize? size,  int? cols,  int? rows,  int? grid)  $default,) {final _that = this;
switch (_that) {
case _HomeBlock():
return $default(_that.id,_that.kind,_that.size,_that.cols,_that.rows,_that.grid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  HomeBlockKind kind, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  HomeBlockSize? size,  int? cols,  int? rows,  int? grid)?  $default,) {final _that = this;
switch (_that) {
case _HomeBlock() when $default != null:
return $default(_that.id,_that.kind,_that.size,_that.cols,_that.rows,_that.grid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeBlock extends HomeBlock {
  const _HomeBlock({required this.id, required this.kind, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.size, this.cols, this.rows, this.grid}): super._();
  factory _HomeBlock.fromJson(Map<String, dynamic> json) => _$HomeBlockFromJson(json);

@override final  String id;
@override final  HomeBlockKind kind;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  HomeBlockSize? size;
/// Widget span the user dragged it to, in grid cells; null = [size]'s
/// default (4 or 8 columns, the widget's own rows).
@override final  int? cols;
@override final  int? rows;
/// Cell resolution [cols] / [rows] were saved at. null = the original
/// coarse grid (half as many cells); 2 = the current fine grid. Lets old
/// layouts keep their look without rewriting them.
@override final  int? grid;

/// Create a copy of HomeBlock
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeBlockCopyWith<_HomeBlock> get copyWith => __$HomeBlockCopyWithImpl<_HomeBlock>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeBlockToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeBlock&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.size, size) || other.size == size)&&(identical(other.cols, cols) || other.cols == cols)&&(identical(other.rows, rows) || other.rows == rows)&&(identical(other.grid, grid) || other.grid == grid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,size,cols,rows,grid);
}

@override
String toString() {
    return 'HomeBlock(id: $id, kind: $kind, size: $size, cols: $cols, rows: $rows, grid: $grid)';
}


}

/// @nodoc
abstract mixin class _$HomeBlockCopyWith<$Res> implements $HomeBlockCopyWith<$Res> {
  factory _$HomeBlockCopyWith(_HomeBlock value, $Res Function(_HomeBlock) _then) = __$HomeBlockCopyWithImpl;
@override @useResult
$Res call({
 String id, HomeBlockKind kind,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) HomeBlockSize? size, int? cols, int? rows, int? grid
});




}
/// @nodoc
class __$HomeBlockCopyWithImpl<$Res>
    implements _$HomeBlockCopyWith<$Res> {
  __$HomeBlockCopyWithImpl(this._self, this._then);

  final _HomeBlock _self;
  final $Res Function(_HomeBlock) _then;

/// Create a copy of HomeBlock
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? size = freezed,Object? cols = freezed,Object? rows = freezed,Object? grid = freezed,}) {
  return _then(_HomeBlock(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as HomeBlockKind,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as HomeBlockSize?,cols: freezed == cols ? _self.cols : cols // ignore: cast_nullable_to_non_nullable
as int?,rows: freezed == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int?,grid: freezed == grid ? _self.grid : grid // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ShellLayout {

/// Bottom-bar shortcuts, at most [kMaxBarSlots] module ids.
 List<String> get barSlots;@JsonKey(fromJson: _homeFromJson) List<HomeBlock> get home; List<String> get sidebarPins;/// Full "all apps" order; ids missing here follow in [HoomiModule] order.
 List<String> get sidebarOrder; List<String> get sidebarHidden;/// Module sub-page routes hidden from under their parent row.
 List<String> get sidebarChildHidden;/// Module sub-page routes shown as their own top-level row. Their paths
/// (always `/…`, so never a module id) also appear in [sidebarOrder],
/// [sidebarPins] and [sidebarHidden].
 List<String> get sidebarPromoted;/// The "Coming from another app?" import prompt was answered (either
/// way) or the import hub opened. Per user and synced with the layout, so
/// it shows once across devices.
 bool get importPromptSeen;/// Last edit, ms since epoch. 0 = never edited (defaults); the newer of
/// the local and server copies wins.
 int get updatedAt;
/// Create a copy of ShellLayout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShellLayoutCopyWith<ShellLayout> get copyWith => _$ShellLayoutCopyWithImpl<ShellLayout>(this as ShellLayout, _$identity);

  /// Serializes this ShellLayout to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShellLayout;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShellLayout&&const DeepCollectionEquality().equals(other.barSlots, _this.barSlots)&&const DeepCollectionEquality().equals(other.home, _this.home)&&const DeepCollectionEquality().equals(other.sidebarPins, _this.sidebarPins)&&const DeepCollectionEquality().equals(other.sidebarOrder, _this.sidebarOrder)&&const DeepCollectionEquality().equals(other.sidebarHidden, _this.sidebarHidden)&&const DeepCollectionEquality().equals(other.sidebarChildHidden, _this.sidebarChildHidden)&&const DeepCollectionEquality().equals(other.sidebarPromoted, _this.sidebarPromoted)&&(identical(other.importPromptSeen, _this.importPromptSeen) || other.importPromptSeen == _this.importPromptSeen)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShellLayout;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.barSlots),const DeepCollectionEquality().hash(_this.home),const DeepCollectionEquality().hash(_this.sidebarPins),const DeepCollectionEquality().hash(_this.sidebarOrder),const DeepCollectionEquality().hash(_this.sidebarHidden),const DeepCollectionEquality().hash(_this.sidebarChildHidden),const DeepCollectionEquality().hash(_this.sidebarPromoted),_this.importPromptSeen,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ShellLayout;
  return 'ShellLayout(barSlots: ${_this.barSlots}, home: ${_this.home}, sidebarPins: ${_this.sidebarPins}, sidebarOrder: ${_this.sidebarOrder}, sidebarHidden: ${_this.sidebarHidden}, sidebarChildHidden: ${_this.sidebarChildHidden}, sidebarPromoted: ${_this.sidebarPromoted}, importPromptSeen: ${_this.importPromptSeen}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ShellLayoutCopyWith<$Res>  {
  factory $ShellLayoutCopyWith(ShellLayout value, $Res Function(ShellLayout) _then) = _$ShellLayoutCopyWithImpl;
@useResult
$Res call({
 List<String> barSlots,@JsonKey(fromJson: _homeFromJson) List<HomeBlock> home, List<String> sidebarPins, List<String> sidebarOrder, List<String> sidebarHidden, List<String> sidebarChildHidden, List<String> sidebarPromoted, bool importPromptSeen, int updatedAt
});




}
/// @nodoc
class _$ShellLayoutCopyWithImpl<$Res>
    implements $ShellLayoutCopyWith<$Res> {
  _$ShellLayoutCopyWithImpl(this._self, this._then);

  final ShellLayout _self;
  final $Res Function(ShellLayout) _then;

/// Create a copy of ShellLayout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? barSlots = null,Object? home = null,Object? sidebarPins = null,Object? sidebarOrder = null,Object? sidebarHidden = null,Object? sidebarChildHidden = null,Object? sidebarPromoted = null,Object? importPromptSeen = null,Object? updatedAt = null,}) {
  return _then(ShellLayout(
barSlots: null == barSlots ? _self.barSlots : barSlots // ignore: cast_nullable_to_non_nullable
as List<String>,home: null == home ? _self.home : home // ignore: cast_nullable_to_non_nullable
as List<HomeBlock>,sidebarPins: null == sidebarPins ? _self.sidebarPins : sidebarPins // ignore: cast_nullable_to_non_nullable
as List<String>,sidebarOrder: null == sidebarOrder ? _self.sidebarOrder : sidebarOrder // ignore: cast_nullable_to_non_nullable
as List<String>,sidebarHidden: null == sidebarHidden ? _self.sidebarHidden : sidebarHidden // ignore: cast_nullable_to_non_nullable
as List<String>,sidebarChildHidden: null == sidebarChildHidden ? _self.sidebarChildHidden : sidebarChildHidden // ignore: cast_nullable_to_non_nullable
as List<String>,sidebarPromoted: null == sidebarPromoted ? _self.sidebarPromoted : sidebarPromoted // ignore: cast_nullable_to_non_nullable
as List<String>,importPromptSeen: null == importPromptSeen ? _self.importPromptSeen : importPromptSeen // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ShellLayout].
extension ShellLayoutPatterns on ShellLayout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShellLayout value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShellLayout() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShellLayout value)  $default,){
final _that = this;
switch (_that) {
case _ShellLayout():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShellLayout value)?  $default,){
final _that = this;
switch (_that) {
case _ShellLayout() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> barSlots, @JsonKey(fromJson: _homeFromJson)  List<HomeBlock> home,  List<String> sidebarPins,  List<String> sidebarOrder,  List<String> sidebarHidden,  List<String> sidebarChildHidden,  List<String> sidebarPromoted,  bool importPromptSeen,  int updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShellLayout() when $default != null:
return $default(_that.barSlots,_that.home,_that.sidebarPins,_that.sidebarOrder,_that.sidebarHidden,_that.sidebarChildHidden,_that.sidebarPromoted,_that.importPromptSeen,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> barSlots, @JsonKey(fromJson: _homeFromJson)  List<HomeBlock> home,  List<String> sidebarPins,  List<String> sidebarOrder,  List<String> sidebarHidden,  List<String> sidebarChildHidden,  List<String> sidebarPromoted,  bool importPromptSeen,  int updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ShellLayout():
return $default(_that.barSlots,_that.home,_that.sidebarPins,_that.sidebarOrder,_that.sidebarHidden,_that.sidebarChildHidden,_that.sidebarPromoted,_that.importPromptSeen,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> barSlots, @JsonKey(fromJson: _homeFromJson)  List<HomeBlock> home,  List<String> sidebarPins,  List<String> sidebarOrder,  List<String> sidebarHidden,  List<String> sidebarChildHidden,  List<String> sidebarPromoted,  bool importPromptSeen,  int updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ShellLayout() when $default != null:
return $default(_that.barSlots,_that.home,_that.sidebarPins,_that.sidebarOrder,_that.sidebarHidden,_that.sidebarChildHidden,_that.sidebarPromoted,_that.importPromptSeen,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ShellLayout implements ShellLayout {
  const _ShellLayout({ List<String> barSlots = const <String>[], @JsonKey(fromJson: _homeFromJson)  List<HomeBlock> home = const <HomeBlock>[],  List<String> sidebarPins = const <String>[],  List<String> sidebarOrder = const <String>[],  List<String> sidebarHidden = const <String>[],  List<String> sidebarChildHidden = const <String>[],  List<String> sidebarPromoted = const <String>[], this.importPromptSeen = false, this.updatedAt = 0}): _barSlots = barSlots,_home = home,_sidebarPins = sidebarPins,_sidebarOrder = sidebarOrder,_sidebarHidden = sidebarHidden,_sidebarChildHidden = sidebarChildHidden,_sidebarPromoted = sidebarPromoted;
  factory _ShellLayout.fromJson(Map<String, dynamic> json) => _$ShellLayoutFromJson(json);

/// Bottom-bar shortcuts, at most [kMaxBarSlots] module ids.
 final  List<String> _barSlots;
/// Bottom-bar shortcuts, at most [kMaxBarSlots] module ids.
@override@JsonKey() List<String> get barSlots {
  if (_barSlots is EqualUnmodifiableListView) return _barSlots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_barSlots);
}

 final  List<HomeBlock> _home;
@override@JsonKey(fromJson: _homeFromJson) List<HomeBlock> get home {
  if (_home is EqualUnmodifiableListView) return _home;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_home);
}

 final  List<String> _sidebarPins;
@override@JsonKey() List<String> get sidebarPins {
  if (_sidebarPins is EqualUnmodifiableListView) return _sidebarPins;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sidebarPins);
}

/// Full "all apps" order; ids missing here follow in [HoomiModule] order.
 final  List<String> _sidebarOrder;
/// Full "all apps" order; ids missing here follow in [HoomiModule] order.
@override@JsonKey() List<String> get sidebarOrder {
  if (_sidebarOrder is EqualUnmodifiableListView) return _sidebarOrder;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sidebarOrder);
}

 final  List<String> _sidebarHidden;
@override@JsonKey() List<String> get sidebarHidden {
  if (_sidebarHidden is EqualUnmodifiableListView) return _sidebarHidden;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sidebarHidden);
}

/// Module sub-page routes hidden from under their parent row.
 final  List<String> _sidebarChildHidden;
/// Module sub-page routes hidden from under their parent row.
@override@JsonKey() List<String> get sidebarChildHidden {
  if (_sidebarChildHidden is EqualUnmodifiableListView) return _sidebarChildHidden;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sidebarChildHidden);
}

/// Module sub-page routes shown as their own top-level row. Their paths
/// (always `/…`, so never a module id) also appear in [sidebarOrder],
/// [sidebarPins] and [sidebarHidden].
 final  List<String> _sidebarPromoted;
/// Module sub-page routes shown as their own top-level row. Their paths
/// (always `/…`, so never a module id) also appear in [sidebarOrder],
/// [sidebarPins] and [sidebarHidden].
@override@JsonKey() List<String> get sidebarPromoted {
  if (_sidebarPromoted is EqualUnmodifiableListView) return _sidebarPromoted;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sidebarPromoted);
}

/// The "Coming from another app?" import prompt was answered (either
/// way) or the import hub opened. Per user and synced with the layout, so
/// it shows once across devices.
@override@JsonKey() final  bool importPromptSeen;
/// Last edit, ms since epoch. 0 = never edited (defaults); the newer of
/// the local and server copies wins.
@override@JsonKey() final  int updatedAt;

/// Create a copy of ShellLayout
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShellLayoutCopyWith<_ShellLayout> get copyWith => __$ShellLayoutCopyWithImpl<_ShellLayout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShellLayoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShellLayout&&const DeepCollectionEquality().equals(other.barSlots, _barSlots)&&const DeepCollectionEquality().equals(other.home, _home)&&const DeepCollectionEquality().equals(other.sidebarPins, _sidebarPins)&&const DeepCollectionEquality().equals(other.sidebarOrder, _sidebarOrder)&&const DeepCollectionEquality().equals(other.sidebarHidden, _sidebarHidden)&&const DeepCollectionEquality().equals(other.sidebarChildHidden, _sidebarChildHidden)&&const DeepCollectionEquality().equals(other.sidebarPromoted, _sidebarPromoted)&&(identical(other.importPromptSeen, importPromptSeen) || other.importPromptSeen == importPromptSeen)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_barSlots),const DeepCollectionEquality().hash(_home),const DeepCollectionEquality().hash(_sidebarPins),const DeepCollectionEquality().hash(_sidebarOrder),const DeepCollectionEquality().hash(_sidebarHidden),const DeepCollectionEquality().hash(_sidebarChildHidden),const DeepCollectionEquality().hash(_sidebarPromoted),importPromptSeen,updatedAt);
}

@override
String toString() {
    return 'ShellLayout(barSlots: $barSlots, home: $home, sidebarPins: $sidebarPins, sidebarOrder: $sidebarOrder, sidebarHidden: $sidebarHidden, sidebarChildHidden: $sidebarChildHidden, sidebarPromoted: $sidebarPromoted, importPromptSeen: $importPromptSeen, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ShellLayoutCopyWith<$Res> implements $ShellLayoutCopyWith<$Res> {
  factory _$ShellLayoutCopyWith(_ShellLayout value, $Res Function(_ShellLayout) _then) = __$ShellLayoutCopyWithImpl;
@override @useResult
$Res call({
 List<String> barSlots,@JsonKey(fromJson: _homeFromJson) List<HomeBlock> home, List<String> sidebarPins, List<String> sidebarOrder, List<String> sidebarHidden, List<String> sidebarChildHidden, List<String> sidebarPromoted, bool importPromptSeen, int updatedAt
});




}
/// @nodoc
class __$ShellLayoutCopyWithImpl<$Res>
    implements _$ShellLayoutCopyWith<$Res> {
  __$ShellLayoutCopyWithImpl(this._self, this._then);

  final _ShellLayout _self;
  final $Res Function(_ShellLayout) _then;

/// Create a copy of ShellLayout
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? barSlots = null,Object? home = null,Object? sidebarPins = null,Object? sidebarOrder = null,Object? sidebarHidden = null,Object? sidebarChildHidden = null,Object? sidebarPromoted = null,Object? importPromptSeen = null,Object? updatedAt = null,}) {
  return _then(_ShellLayout(
barSlots: null == barSlots ? _self._barSlots : barSlots // ignore: cast_nullable_to_non_nullable
as List<String>,home: null == home ? _self._home : home // ignore: cast_nullable_to_non_nullable
as List<HomeBlock>,sidebarPins: null == sidebarPins ? _self._sidebarPins : sidebarPins // ignore: cast_nullable_to_non_nullable
as List<String>,sidebarOrder: null == sidebarOrder ? _self._sidebarOrder : sidebarOrder // ignore: cast_nullable_to_non_nullable
as List<String>,sidebarHidden: null == sidebarHidden ? _self._sidebarHidden : sidebarHidden // ignore: cast_nullable_to_non_nullable
as List<String>,sidebarChildHidden: null == sidebarChildHidden ? _self._sidebarChildHidden : sidebarChildHidden // ignore: cast_nullable_to_non_nullable
as List<String>,sidebarPromoted: null == sidebarPromoted ? _self._sidebarPromoted : sidebarPromoted // ignore: cast_nullable_to_non_nullable
as List<String>,importPromptSeen: null == importPromptSeen ? _self.importPromptSeen : importPromptSeen // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
