// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shell_layout.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

HomeBlock _$HomeBlockFromJson(Map<String, dynamic> json) {
  return _HomeBlock.fromJson(json);
}

/// @nodoc
mixin _$HomeBlock {
  String get id => throw _privateConstructorUsedError;
  HomeBlockKind get kind => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  HomeBlockSize? get size => throw _privateConstructorUsedError;

  /// Widget span the user dragged it to, in grid cells; null = [size]'s
  /// default (4 or 8 columns, the widget's own rows).
  int? get cols => throw _privateConstructorUsedError;
  int? get rows => throw _privateConstructorUsedError;

  /// Cell resolution [cols] / [rows] were saved at. null = the original
  /// coarse grid (half as many cells); 2 = the current fine grid. Lets old
  /// layouts keep their look without rewriting them.
  int? get grid => throw _privateConstructorUsedError;

  /// Serializes this HomeBlock to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HomeBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeBlockCopyWith<HomeBlock> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeBlockCopyWith<$Res> {
  factory $HomeBlockCopyWith(HomeBlock value, $Res Function(HomeBlock) then) =
      _$HomeBlockCopyWithImpl<$Res, HomeBlock>;
  @useResult
  $Res call({
    String id,
    HomeBlockKind kind,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    HomeBlockSize? size,
    int? cols,
    int? rows,
    int? grid,
  });
}

/// @nodoc
class _$HomeBlockCopyWithImpl<$Res, $Val extends HomeBlock>
    implements $HomeBlockCopyWith<$Res> {
  _$HomeBlockCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeBlock
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? kind = null,
    Object? size = freezed,
    Object? cols = freezed,
    Object? rows = freezed,
    Object? grid = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as HomeBlockKind,
            size: freezed == size
                ? _value.size
                : size // ignore: cast_nullable_to_non_nullable
                      as HomeBlockSize?,
            cols: freezed == cols
                ? _value.cols
                : cols // ignore: cast_nullable_to_non_nullable
                      as int?,
            rows: freezed == rows
                ? _value.rows
                : rows // ignore: cast_nullable_to_non_nullable
                      as int?,
            grid: freezed == grid
                ? _value.grid
                : grid // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HomeBlockImplCopyWith<$Res>
    implements $HomeBlockCopyWith<$Res> {
  factory _$$HomeBlockImplCopyWith(
    _$HomeBlockImpl value,
    $Res Function(_$HomeBlockImpl) then,
  ) = __$$HomeBlockImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    HomeBlockKind kind,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    HomeBlockSize? size,
    int? cols,
    int? rows,
    int? grid,
  });
}

/// @nodoc
class __$$HomeBlockImplCopyWithImpl<$Res>
    extends _$HomeBlockCopyWithImpl<$Res, _$HomeBlockImpl>
    implements _$$HomeBlockImplCopyWith<$Res> {
  __$$HomeBlockImplCopyWithImpl(
    _$HomeBlockImpl _value,
    $Res Function(_$HomeBlockImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HomeBlock
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? kind = null,
    Object? size = freezed,
    Object? cols = freezed,
    Object? rows = freezed,
    Object? grid = freezed,
  }) {
    return _then(
      _$HomeBlockImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as HomeBlockKind,
        size: freezed == size
            ? _value.size
            : size // ignore: cast_nullable_to_non_nullable
                  as HomeBlockSize?,
        cols: freezed == cols
            ? _value.cols
            : cols // ignore: cast_nullable_to_non_nullable
                  as int?,
        rows: freezed == rows
            ? _value.rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as int?,
        grid: freezed == grid
            ? _value.grid
            : grid // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HomeBlockImpl extends _HomeBlock {
  const _$HomeBlockImpl({
    required this.id,
    required this.kind,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.size,
    this.cols,
    this.rows,
    this.grid,
  }) : super._();

  factory _$HomeBlockImpl.fromJson(Map<String, dynamic> json) =>
      _$$HomeBlockImplFromJson(json);

  @override
  final String id;
  @override
  final HomeBlockKind kind;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final HomeBlockSize? size;

  /// Widget span the user dragged it to, in grid cells; null = [size]'s
  /// default (4 or 8 columns, the widget's own rows).
  @override
  final int? cols;
  @override
  final int? rows;

  /// Cell resolution [cols] / [rows] were saved at. null = the original
  /// coarse grid (half as many cells); 2 = the current fine grid. Lets old
  /// layouts keep their look without rewriting them.
  @override
  final int? grid;

  @override
  String toString() {
    return 'HomeBlock(id: $id, kind: $kind, size: $size, cols: $cols, rows: $rows, grid: $grid)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeBlockImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.cols, cols) || other.cols == cols) &&
            (identical(other.rows, rows) || other.rows == rows) &&
            (identical(other.grid, grid) || other.grid == grid));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, kind, size, cols, rows, grid);

  /// Create a copy of HomeBlock
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeBlockImplCopyWith<_$HomeBlockImpl> get copyWith =>
      __$$HomeBlockImplCopyWithImpl<_$HomeBlockImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HomeBlockImplToJson(this);
  }
}

abstract class _HomeBlock extends HomeBlock {
  const factory _HomeBlock({
    required final String id,
    required final HomeBlockKind kind,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final HomeBlockSize? size,
    final int? cols,
    final int? rows,
    final int? grid,
  }) = _$HomeBlockImpl;
  const _HomeBlock._() : super._();

  factory _HomeBlock.fromJson(Map<String, dynamic> json) =
      _$HomeBlockImpl.fromJson;

  @override
  String get id;
  @override
  HomeBlockKind get kind;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  HomeBlockSize? get size;

  /// Widget span the user dragged it to, in grid cells; null = [size]'s
  /// default (4 or 8 columns, the widget's own rows).
  @override
  int? get cols;
  @override
  int? get rows;

  /// Cell resolution [cols] / [rows] were saved at. null = the original
  /// coarse grid (half as many cells); 2 = the current fine grid. Lets old
  /// layouts keep their look without rewriting them.
  @override
  int? get grid;

  /// Create a copy of HomeBlock
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeBlockImplCopyWith<_$HomeBlockImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ShellLayout _$ShellLayoutFromJson(Map<String, dynamic> json) {
  return _ShellLayout.fromJson(json);
}

/// @nodoc
mixin _$ShellLayout {
  /// Bottom-bar shortcuts, at most [kMaxBarSlots] module ids.
  List<String> get barSlots => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _homeFromJson)
  List<HomeBlock> get home => throw _privateConstructorUsedError;
  List<String> get sidebarPins => throw _privateConstructorUsedError;

  /// Full "all apps" order; ids missing here follow in [HoomiModule] order.
  List<String> get sidebarOrder => throw _privateConstructorUsedError;
  List<String> get sidebarHidden => throw _privateConstructorUsedError;

  /// Module sub-page routes hidden from under their parent row.
  List<String> get sidebarChildHidden => throw _privateConstructorUsedError;

  /// Module sub-page routes shown as their own top-level row. Their paths
  /// (always `/…`, so never a module id) also appear in [sidebarOrder],
  /// [sidebarPins] and [sidebarHidden].
  List<String> get sidebarPromoted => throw _privateConstructorUsedError;

  /// The "Coming from another app?" import prompt was answered (either
  /// way) or the import hub opened. Per user and synced with the layout, so
  /// it shows once across devices.
  bool get importPromptSeen => throw _privateConstructorUsedError;

  /// Last edit, ms since epoch. 0 = never edited (defaults); the newer of
  /// the local and server copies wins.
  int get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ShellLayout to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ShellLayout
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShellLayoutCopyWith<ShellLayout> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShellLayoutCopyWith<$Res> {
  factory $ShellLayoutCopyWith(
    ShellLayout value,
    $Res Function(ShellLayout) then,
  ) = _$ShellLayoutCopyWithImpl<$Res, ShellLayout>;
  @useResult
  $Res call({
    List<String> barSlots,
    @JsonKey(fromJson: _homeFromJson) List<HomeBlock> home,
    List<String> sidebarPins,
    List<String> sidebarOrder,
    List<String> sidebarHidden,
    List<String> sidebarChildHidden,
    List<String> sidebarPromoted,
    bool importPromptSeen,
    int updatedAt,
  });
}

/// @nodoc
class _$ShellLayoutCopyWithImpl<$Res, $Val extends ShellLayout>
    implements $ShellLayoutCopyWith<$Res> {
  _$ShellLayoutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShellLayout
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? barSlots = null,
    Object? home = null,
    Object? sidebarPins = null,
    Object? sidebarOrder = null,
    Object? sidebarHidden = null,
    Object? sidebarChildHidden = null,
    Object? sidebarPromoted = null,
    Object? importPromptSeen = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            barSlots: null == barSlots
                ? _value.barSlots
                : barSlots // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            home: null == home
                ? _value.home
                : home // ignore: cast_nullable_to_non_nullable
                      as List<HomeBlock>,
            sidebarPins: null == sidebarPins
                ? _value.sidebarPins
                : sidebarPins // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            sidebarOrder: null == sidebarOrder
                ? _value.sidebarOrder
                : sidebarOrder // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            sidebarHidden: null == sidebarHidden
                ? _value.sidebarHidden
                : sidebarHidden // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            sidebarChildHidden: null == sidebarChildHidden
                ? _value.sidebarChildHidden
                : sidebarChildHidden // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            sidebarPromoted: null == sidebarPromoted
                ? _value.sidebarPromoted
                : sidebarPromoted // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            importPromptSeen: null == importPromptSeen
                ? _value.importPromptSeen
                : importPromptSeen // ignore: cast_nullable_to_non_nullable
                      as bool,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShellLayoutImplCopyWith<$Res>
    implements $ShellLayoutCopyWith<$Res> {
  factory _$$ShellLayoutImplCopyWith(
    _$ShellLayoutImpl value,
    $Res Function(_$ShellLayoutImpl) then,
  ) = __$$ShellLayoutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<String> barSlots,
    @JsonKey(fromJson: _homeFromJson) List<HomeBlock> home,
    List<String> sidebarPins,
    List<String> sidebarOrder,
    List<String> sidebarHidden,
    List<String> sidebarChildHidden,
    List<String> sidebarPromoted,
    bool importPromptSeen,
    int updatedAt,
  });
}

/// @nodoc
class __$$ShellLayoutImplCopyWithImpl<$Res>
    extends _$ShellLayoutCopyWithImpl<$Res, _$ShellLayoutImpl>
    implements _$$ShellLayoutImplCopyWith<$Res> {
  __$$ShellLayoutImplCopyWithImpl(
    _$ShellLayoutImpl _value,
    $Res Function(_$ShellLayoutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShellLayout
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? barSlots = null,
    Object? home = null,
    Object? sidebarPins = null,
    Object? sidebarOrder = null,
    Object? sidebarHidden = null,
    Object? sidebarChildHidden = null,
    Object? sidebarPromoted = null,
    Object? importPromptSeen = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$ShellLayoutImpl(
        barSlots: null == barSlots
            ? _value._barSlots
            : barSlots // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        home: null == home
            ? _value._home
            : home // ignore: cast_nullable_to_non_nullable
                  as List<HomeBlock>,
        sidebarPins: null == sidebarPins
            ? _value._sidebarPins
            : sidebarPins // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        sidebarOrder: null == sidebarOrder
            ? _value._sidebarOrder
            : sidebarOrder // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        sidebarHidden: null == sidebarHidden
            ? _value._sidebarHidden
            : sidebarHidden // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        sidebarChildHidden: null == sidebarChildHidden
            ? _value._sidebarChildHidden
            : sidebarChildHidden // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        sidebarPromoted: null == sidebarPromoted
            ? _value._sidebarPromoted
            : sidebarPromoted // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        importPromptSeen: null == importPromptSeen
            ? _value.importPromptSeen
            : importPromptSeen // ignore: cast_nullable_to_non_nullable
                  as bool,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ShellLayoutImpl implements _ShellLayout {
  const _$ShellLayoutImpl({
    final List<String> barSlots = const <String>[],
    @JsonKey(fromJson: _homeFromJson)
    final List<HomeBlock> home = const <HomeBlock>[],
    final List<String> sidebarPins = const <String>[],
    final List<String> sidebarOrder = const <String>[],
    final List<String> sidebarHidden = const <String>[],
    final List<String> sidebarChildHidden = const <String>[],
    final List<String> sidebarPromoted = const <String>[],
    this.importPromptSeen = false,
    this.updatedAt = 0,
  }) : _barSlots = barSlots,
       _home = home,
       _sidebarPins = sidebarPins,
       _sidebarOrder = sidebarOrder,
       _sidebarHidden = sidebarHidden,
       _sidebarChildHidden = sidebarChildHidden,
       _sidebarPromoted = sidebarPromoted;

  factory _$ShellLayoutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShellLayoutImplFromJson(json);

  /// Bottom-bar shortcuts, at most [kMaxBarSlots] module ids.
  final List<String> _barSlots;

  /// Bottom-bar shortcuts, at most [kMaxBarSlots] module ids.
  @override
  @JsonKey()
  List<String> get barSlots {
    if (_barSlots is EqualUnmodifiableListView) return _barSlots;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_barSlots);
  }

  final List<HomeBlock> _home;
  @override
  @JsonKey(fromJson: _homeFromJson)
  List<HomeBlock> get home {
    if (_home is EqualUnmodifiableListView) return _home;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_home);
  }

  final List<String> _sidebarPins;
  @override
  @JsonKey()
  List<String> get sidebarPins {
    if (_sidebarPins is EqualUnmodifiableListView) return _sidebarPins;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sidebarPins);
  }

  /// Full "all apps" order; ids missing here follow in [HoomiModule] order.
  final List<String> _sidebarOrder;

  /// Full "all apps" order; ids missing here follow in [HoomiModule] order.
  @override
  @JsonKey()
  List<String> get sidebarOrder {
    if (_sidebarOrder is EqualUnmodifiableListView) return _sidebarOrder;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sidebarOrder);
  }

  final List<String> _sidebarHidden;
  @override
  @JsonKey()
  List<String> get sidebarHidden {
    if (_sidebarHidden is EqualUnmodifiableListView) return _sidebarHidden;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sidebarHidden);
  }

  /// Module sub-page routes hidden from under their parent row.
  final List<String> _sidebarChildHidden;

  /// Module sub-page routes hidden from under their parent row.
  @override
  @JsonKey()
  List<String> get sidebarChildHidden {
    if (_sidebarChildHidden is EqualUnmodifiableListView)
      return _sidebarChildHidden;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sidebarChildHidden);
  }

  /// Module sub-page routes shown as their own top-level row. Their paths
  /// (always `/…`, so never a module id) also appear in [sidebarOrder],
  /// [sidebarPins] and [sidebarHidden].
  final List<String> _sidebarPromoted;

  /// Module sub-page routes shown as their own top-level row. Their paths
  /// (always `/…`, so never a module id) also appear in [sidebarOrder],
  /// [sidebarPins] and [sidebarHidden].
  @override
  @JsonKey()
  List<String> get sidebarPromoted {
    if (_sidebarPromoted is EqualUnmodifiableListView) return _sidebarPromoted;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sidebarPromoted);
  }

  /// The "Coming from another app?" import prompt was answered (either
  /// way) or the import hub opened. Per user and synced with the layout, so
  /// it shows once across devices.
  @override
  @JsonKey()
  final bool importPromptSeen;

  /// Last edit, ms since epoch. 0 = never edited (defaults); the newer of
  /// the local and server copies wins.
  @override
  @JsonKey()
  final int updatedAt;

  @override
  String toString() {
    return 'ShellLayout(barSlots: $barSlots, home: $home, sidebarPins: $sidebarPins, sidebarOrder: $sidebarOrder, sidebarHidden: $sidebarHidden, sidebarChildHidden: $sidebarChildHidden, sidebarPromoted: $sidebarPromoted, importPromptSeen: $importPromptSeen, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShellLayoutImpl &&
            const DeepCollectionEquality().equals(other._barSlots, _barSlots) &&
            const DeepCollectionEquality().equals(other._home, _home) &&
            const DeepCollectionEquality().equals(
              other._sidebarPins,
              _sidebarPins,
            ) &&
            const DeepCollectionEquality().equals(
              other._sidebarOrder,
              _sidebarOrder,
            ) &&
            const DeepCollectionEquality().equals(
              other._sidebarHidden,
              _sidebarHidden,
            ) &&
            const DeepCollectionEquality().equals(
              other._sidebarChildHidden,
              _sidebarChildHidden,
            ) &&
            const DeepCollectionEquality().equals(
              other._sidebarPromoted,
              _sidebarPromoted,
            ) &&
            (identical(other.importPromptSeen, importPromptSeen) ||
                other.importPromptSeen == importPromptSeen) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_barSlots),
    const DeepCollectionEquality().hash(_home),
    const DeepCollectionEquality().hash(_sidebarPins),
    const DeepCollectionEquality().hash(_sidebarOrder),
    const DeepCollectionEquality().hash(_sidebarHidden),
    const DeepCollectionEquality().hash(_sidebarChildHidden),
    const DeepCollectionEquality().hash(_sidebarPromoted),
    importPromptSeen,
    updatedAt,
  );

  /// Create a copy of ShellLayout
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShellLayoutImplCopyWith<_$ShellLayoutImpl> get copyWith =>
      __$$ShellLayoutImplCopyWithImpl<_$ShellLayoutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShellLayoutImplToJson(this);
  }
}

abstract class _ShellLayout implements ShellLayout {
  const factory _ShellLayout({
    final List<String> barSlots,
    @JsonKey(fromJson: _homeFromJson) final List<HomeBlock> home,
    final List<String> sidebarPins,
    final List<String> sidebarOrder,
    final List<String> sidebarHidden,
    final List<String> sidebarChildHidden,
    final List<String> sidebarPromoted,
    final bool importPromptSeen,
    final int updatedAt,
  }) = _$ShellLayoutImpl;

  factory _ShellLayout.fromJson(Map<String, dynamic> json) =
      _$ShellLayoutImpl.fromJson;

  /// Bottom-bar shortcuts, at most [kMaxBarSlots] module ids.
  @override
  List<String> get barSlots;
  @override
  @JsonKey(fromJson: _homeFromJson)
  List<HomeBlock> get home;
  @override
  List<String> get sidebarPins;

  /// Full "all apps" order; ids missing here follow in [HoomiModule] order.
  @override
  List<String> get sidebarOrder;
  @override
  List<String> get sidebarHidden;

  /// Module sub-page routes hidden from under their parent row.
  @override
  List<String> get sidebarChildHidden;

  /// Module sub-page routes shown as their own top-level row. Their paths
  /// (always `/…`, so never a module id) also appear in [sidebarOrder],
  /// [sidebarPins] and [sidebarHidden].
  @override
  List<String> get sidebarPromoted;

  /// The "Coming from another app?" import prompt was answered (either
  /// way) or the import hub opened. Per user and synced with the layout, so
  /// it shows once across devices.
  @override
  bool get importPromptSeen;

  /// Last edit, ms since epoch. 0 = never edited (defaults); the newer of
  /// the local and server copies wins.
  @override
  int get updatedAt;

  /// Create a copy of ShellLayout
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShellLayoutImplCopyWith<_$ShellLayoutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
