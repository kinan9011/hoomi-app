// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hoomi_offline_database.dart';

// ignore_for_file: type=lint
class $CachedEntitiesTable extends CachedEntities
    with TableInfo<$CachedEntitiesTable, CachedEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedEntitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<int> deleted = GeneratedColumn<int>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    entityType,
    entityId,
    payloadJson,
    updatedAt,
    deleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_entities';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted'],
      )!,
    );
  }

  @override
  $CachedEntitiesTable createAlias(String alias) {
    return $CachedEntitiesTable(attachedDatabase, alias);
  }
}

class CachedEntity extends DataClass implements Insertable<CachedEntity> {
  final String id;
  final int groupId;
  final String entityType;
  final String entityId;
  final String payloadJson;
  final int updatedAt;
  final int deleted;
  const CachedEntity({
    required this.id,
    required this.groupId,
    required this.entityType,
    required this.entityId,
    required this.payloadJson,
    required this.updatedAt,
    required this.deleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<int>(groupId);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['payload_json'] = Variable<String>(payloadJson);
    map['updated_at'] = Variable<int>(updatedAt);
    map['deleted'] = Variable<int>(deleted);
    return map;
  }

  CachedEntitiesCompanion toCompanion(bool nullToAbsent) {
    return CachedEntitiesCompanion(
      id: Value(id),
      groupId: Value(groupId),
      entityType: Value(entityType),
      entityId: Value(entityId),
      payloadJson: Value(payloadJson),
      updatedAt: Value(updatedAt),
      deleted: Value(deleted),
    );
  }

  factory CachedEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedEntity(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<int>(json['groupId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      deleted: serializer.fromJson<int>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<int>(groupId),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'deleted': serializer.toJson<int>(deleted),
    };
  }

  CachedEntity copyWith({
    String? id,
    int? groupId,
    String? entityType,
    String? entityId,
    String? payloadJson,
    int? updatedAt,
    int? deleted,
  }) => CachedEntity(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    payloadJson: payloadJson ?? this.payloadJson,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
  );
  CachedEntity copyWithCompanion(CachedEntitiesCompanion data) {
    return CachedEntity(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedEntity(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groupId,
    entityType,
    entityId,
    payloadJson,
    updatedAt,
    deleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedEntity &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.payloadJson == this.payloadJson &&
          other.updatedAt == this.updatedAt &&
          other.deleted == this.deleted);
}

class CachedEntitiesCompanion extends UpdateCompanion<CachedEntity> {
  final Value<String> id;
  final Value<int> groupId;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> payloadJson;
  final Value<int> updatedAt;
  final Value<int> deleted;
  final Value<int> rowid;
  const CachedEntitiesCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CachedEntitiesCompanion.insert({
    required String id,
    required int groupId,
    required String entityType,
    required String entityId,
    required String payloadJson,
    required int updatedAt,
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       groupId = Value(groupId),
       entityType = Value(entityType),
       entityId = Value(entityId),
       payloadJson = Value(payloadJson),
       updatedAt = Value(updatedAt);
  static Insertable<CachedEntity> custom({
    Expression<String>? id,
    Expression<int>? groupId,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? payloadJson,
    Expression<int>? updatedAt,
    Expression<int>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CachedEntitiesCompanion copyWith({
    Value<String>? id,
    Value<int>? groupId,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? payloadJson,
    Value<int>? updatedAt,
    Value<int>? deleted,
    Value<int>? rowid,
  }) {
    return CachedEntitiesCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      payloadJson: payloadJson ?? this.payloadJson,
      updatedAt: updatedAt ?? this.updatedAt,
      deleted: deleted ?? this.deleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<int>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedEntitiesCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncCursorsTable extends SyncCursors
    with TableInfo<$SyncCursorsTable, SyncCursor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncCursorsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, groupId, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_cursors';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncCursor> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key, groupId};
  @override
  SyncCursor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncCursor(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SyncCursorsTable createAlias(String alias) {
    return $SyncCursorsTable(attachedDatabase, alias);
  }
}

class SyncCursor extends DataClass implements Insertable<SyncCursor> {
  final String key;
  final int groupId;
  final String value;
  final int updatedAt;
  const SyncCursor({
    required this.key,
    required this.groupId,
    required this.value,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['group_id'] = Variable<int>(groupId);
    map['value'] = Variable<String>(value);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  SyncCursorsCompanion toCompanion(bool nullToAbsent) {
    return SyncCursorsCompanion(
      key: Value(key),
      groupId: Value(groupId),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory SyncCursor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncCursor(
      key: serializer.fromJson<String>(json['key']),
      groupId: serializer.fromJson<int>(json['groupId']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'groupId': serializer.toJson<int>(groupId),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  SyncCursor copyWith({
    String? key,
    int? groupId,
    String? value,
    int? updatedAt,
  }) => SyncCursor(
    key: key ?? this.key,
    groupId: groupId ?? this.groupId,
    value: value ?? this.value,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SyncCursor copyWithCompanion(SyncCursorsCompanion data) {
    return SyncCursor(
      key: data.key.present ? data.key.value : this.key,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursor(')
          ..write('key: $key, ')
          ..write('groupId: $groupId, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, groupId, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncCursor &&
          other.key == this.key &&
          other.groupId == this.groupId &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class SyncCursorsCompanion extends UpdateCompanion<SyncCursor> {
  final Value<String> key;
  final Value<int> groupId;
  final Value<String> value;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const SyncCursorsCompanion({
    this.key = const Value.absent(),
    this.groupId = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncCursorsCompanion.insert({
    required String key,
    required int groupId,
    required String value,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       groupId = Value(groupId),
       value = Value(value),
       updatedAt = Value(updatedAt);
  static Insertable<SyncCursor> custom({
    Expression<String>? key,
    Expression<int>? groupId,
    Expression<String>? value,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (groupId != null) 'group_id': groupId,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncCursorsCompanion copyWith({
    Value<String>? key,
    Value<int>? groupId,
    Value<String>? value,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return SyncCursorsCompanion(
      key: key ?? this.key,
      groupId: groupId ?? this.groupId,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorsCompanion(')
          ..write('key: $key, ')
          ..write('groupId: $groupId, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutboxEntriesTable extends OutboxEntries
    with TableInfo<$OutboxEntriesTable, OutboxEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idempotencyKeyMeta = const VerificationMeta(
    'idempotencyKey',
  );
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
    'idempotency_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _baselineUpdatedAtMeta = const VerificationMeta(
    'baselineUpdatedAt',
  );
  @override
  late final GeneratedColumn<int> baselineUpdatedAt = GeneratedColumn<int>(
    'baseline_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _baselineDeletedMeta = const VerificationMeta(
    'baselineDeleted',
  );
  @override
  late final GeneratedColumn<int> baselineDeleted = GeneratedColumn<int>(
    'baseline_deleted',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _baselineVersionMeta = const VerificationMeta(
    'baselineVersion',
  );
  @override
  late final GeneratedColumn<int> baselineVersion = GeneratedColumn<int>(
    'baseline_version',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    entityType,
    operation,
    payloadJson,
    attempts,
    createdAt,
    idempotencyKey,
    sessionId,
    status,
    baselineUpdatedAt,
    baselineDeleted,
    baselineVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
        _idempotencyKeyMeta,
        idempotencyKey.isAcceptableOrUnknown(
          data['idempotency_key']!,
          _idempotencyKeyMeta,
        ),
      );
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('baseline_updated_at')) {
      context.handle(
        _baselineUpdatedAtMeta,
        baselineUpdatedAt.isAcceptableOrUnknown(
          data['baseline_updated_at']!,
          _baselineUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('baseline_deleted')) {
      context.handle(
        _baselineDeletedMeta,
        baselineDeleted.isAcceptableOrUnknown(
          data['baseline_deleted']!,
          _baselineDeletedMeta,
        ),
      );
    }
    if (data.containsKey('baseline_version')) {
      context.handle(
        _baselineVersionMeta,
        baselineVersion.isAcceptableOrUnknown(
          data['baseline_version']!,
          _baselineVersionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OutboxEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      idempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idempotency_key'],
      ),
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      baselineUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}baseline_updated_at'],
      ),
      baselineDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}baseline_deleted'],
      )!,
      baselineVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}baseline_version'],
      ),
    );
  }

  @override
  $OutboxEntriesTable createAlias(String alias) {
    return $OutboxEntriesTable(attachedDatabase, alias);
  }
}

class OutboxEntry extends DataClass implements Insertable<OutboxEntry> {
  final String id;
  final int groupId;
  final String entityType;
  final String operation;
  final String payloadJson;
  final int attempts;
  final int createdAt;
  final String? idempotencyKey;
  final String? sessionId;
  final String status;
  final int? baselineUpdatedAt;
  final int baselineDeleted;

  /// Server `version` of the entity when the write was queued; null for
  /// creates and for entities without a version.
  final int? baselineVersion;
  const OutboxEntry({
    required this.id,
    required this.groupId,
    required this.entityType,
    required this.operation,
    required this.payloadJson,
    required this.attempts,
    required this.createdAt,
    this.idempotencyKey,
    this.sessionId,
    required this.status,
    this.baselineUpdatedAt,
    required this.baselineDeleted,
    this.baselineVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<int>(groupId);
    map['entity_type'] = Variable<String>(entityType);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['attempts'] = Variable<int>(attempts);
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || idempotencyKey != null) {
      map['idempotency_key'] = Variable<String>(idempotencyKey);
    }
    if (!nullToAbsent || sessionId != null) {
      map['session_id'] = Variable<String>(sessionId);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || baselineUpdatedAt != null) {
      map['baseline_updated_at'] = Variable<int>(baselineUpdatedAt);
    }
    map['baseline_deleted'] = Variable<int>(baselineDeleted);
    if (!nullToAbsent || baselineVersion != null) {
      map['baseline_version'] = Variable<int>(baselineVersion);
    }
    return map;
  }

  OutboxEntriesCompanion toCompanion(bool nullToAbsent) {
    return OutboxEntriesCompanion(
      id: Value(id),
      groupId: Value(groupId),
      entityType: Value(entityType),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      attempts: Value(attempts),
      createdAt: Value(createdAt),
      idempotencyKey: idempotencyKey == null && nullToAbsent
          ? const Value.absent()
          : Value(idempotencyKey),
      sessionId: sessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionId),
      status: Value(status),
      baselineUpdatedAt: baselineUpdatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(baselineUpdatedAt),
      baselineDeleted: Value(baselineDeleted),
      baselineVersion: baselineVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(baselineVersion),
    );
  }

  factory OutboxEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxEntry(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<int>(json['groupId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      attempts: serializer.fromJson<int>(json['attempts']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      idempotencyKey: serializer.fromJson<String?>(json['idempotencyKey']),
      sessionId: serializer.fromJson<String?>(json['sessionId']),
      status: serializer.fromJson<String>(json['status']),
      baselineUpdatedAt: serializer.fromJson<int?>(json['baselineUpdatedAt']),
      baselineDeleted: serializer.fromJson<int>(json['baselineDeleted']),
      baselineVersion: serializer.fromJson<int?>(json['baselineVersion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<int>(groupId),
      'entityType': serializer.toJson<String>(entityType),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'attempts': serializer.toJson<int>(attempts),
      'createdAt': serializer.toJson<int>(createdAt),
      'idempotencyKey': serializer.toJson<String?>(idempotencyKey),
      'sessionId': serializer.toJson<String?>(sessionId),
      'status': serializer.toJson<String>(status),
      'baselineUpdatedAt': serializer.toJson<int?>(baselineUpdatedAt),
      'baselineDeleted': serializer.toJson<int>(baselineDeleted),
      'baselineVersion': serializer.toJson<int?>(baselineVersion),
    };
  }

  OutboxEntry copyWith({
    String? id,
    int? groupId,
    String? entityType,
    String? operation,
    String? payloadJson,
    int? attempts,
    int? createdAt,
    Value<String?> idempotencyKey = const Value.absent(),
    Value<String?> sessionId = const Value.absent(),
    String? status,
    Value<int?> baselineUpdatedAt = const Value.absent(),
    int? baselineDeleted,
    Value<int?> baselineVersion = const Value.absent(),
  }) => OutboxEntry(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    entityType: entityType ?? this.entityType,
    operation: operation ?? this.operation,
    payloadJson: payloadJson ?? this.payloadJson,
    attempts: attempts ?? this.attempts,
    createdAt: createdAt ?? this.createdAt,
    idempotencyKey: idempotencyKey.present
        ? idempotencyKey.value
        : this.idempotencyKey,
    sessionId: sessionId.present ? sessionId.value : this.sessionId,
    status: status ?? this.status,
    baselineUpdatedAt: baselineUpdatedAt.present
        ? baselineUpdatedAt.value
        : this.baselineUpdatedAt,
    baselineDeleted: baselineDeleted ?? this.baselineDeleted,
    baselineVersion: baselineVersion.present
        ? baselineVersion.value
        : this.baselineVersion,
  );
  OutboxEntry copyWithCompanion(OutboxEntriesCompanion data) {
    return OutboxEntry(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      status: data.status.present ? data.status.value : this.status,
      baselineUpdatedAt: data.baselineUpdatedAt.present
          ? data.baselineUpdatedAt.value
          : this.baselineUpdatedAt,
      baselineDeleted: data.baselineDeleted.present
          ? data.baselineDeleted.value
          : this.baselineDeleted,
      baselineVersion: data.baselineVersion.present
          ? data.baselineVersion.value
          : this.baselineVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxEntry(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('entityType: $entityType, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('attempts: $attempts, ')
          ..write('createdAt: $createdAt, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('sessionId: $sessionId, ')
          ..write('status: $status, ')
          ..write('baselineUpdatedAt: $baselineUpdatedAt, ')
          ..write('baselineDeleted: $baselineDeleted, ')
          ..write('baselineVersion: $baselineVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groupId,
    entityType,
    operation,
    payloadJson,
    attempts,
    createdAt,
    idempotencyKey,
    sessionId,
    status,
    baselineUpdatedAt,
    baselineDeleted,
    baselineVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxEntry &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.entityType == this.entityType &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.attempts == this.attempts &&
          other.createdAt == this.createdAt &&
          other.idempotencyKey == this.idempotencyKey &&
          other.sessionId == this.sessionId &&
          other.status == this.status &&
          other.baselineUpdatedAt == this.baselineUpdatedAt &&
          other.baselineDeleted == this.baselineDeleted &&
          other.baselineVersion == this.baselineVersion);
}

class OutboxEntriesCompanion extends UpdateCompanion<OutboxEntry> {
  final Value<String> id;
  final Value<int> groupId;
  final Value<String> entityType;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<int> attempts;
  final Value<int> createdAt;
  final Value<String?> idempotencyKey;
  final Value<String?> sessionId;
  final Value<String> status;
  final Value<int?> baselineUpdatedAt;
  final Value<int> baselineDeleted;
  final Value<int?> baselineVersion;
  final Value<int> rowid;
  const OutboxEntriesCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.attempts = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.status = const Value.absent(),
    this.baselineUpdatedAt = const Value.absent(),
    this.baselineDeleted = const Value.absent(),
    this.baselineVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutboxEntriesCompanion.insert({
    required String id,
    required int groupId,
    required String entityType,
    required String operation,
    required String payloadJson,
    this.attempts = const Value.absent(),
    required int createdAt,
    this.idempotencyKey = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.status = const Value.absent(),
    this.baselineUpdatedAt = const Value.absent(),
    this.baselineDeleted = const Value.absent(),
    this.baselineVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       groupId = Value(groupId),
       entityType = Value(entityType),
       operation = Value(operation),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt);
  static Insertable<OutboxEntry> custom({
    Expression<String>? id,
    Expression<int>? groupId,
    Expression<String>? entityType,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<int>? attempts,
    Expression<int>? createdAt,
    Expression<String>? idempotencyKey,
    Expression<String>? sessionId,
    Expression<String>? status,
    Expression<int>? baselineUpdatedAt,
    Expression<int>? baselineDeleted,
    Expression<int>? baselineVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (entityType != null) 'entity_type': entityType,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (attempts != null) 'attempts': attempts,
      if (createdAt != null) 'created_at': createdAt,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (sessionId != null) 'session_id': sessionId,
      if (status != null) 'status': status,
      if (baselineUpdatedAt != null) 'baseline_updated_at': baselineUpdatedAt,
      if (baselineDeleted != null) 'baseline_deleted': baselineDeleted,
      if (baselineVersion != null) 'baseline_version': baselineVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutboxEntriesCompanion copyWith({
    Value<String>? id,
    Value<int>? groupId,
    Value<String>? entityType,
    Value<String>? operation,
    Value<String>? payloadJson,
    Value<int>? attempts,
    Value<int>? createdAt,
    Value<String?>? idempotencyKey,
    Value<String?>? sessionId,
    Value<String>? status,
    Value<int?>? baselineUpdatedAt,
    Value<int>? baselineDeleted,
    Value<int?>? baselineVersion,
    Value<int>? rowid,
  }) {
    return OutboxEntriesCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      entityType: entityType ?? this.entityType,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      attempts: attempts ?? this.attempts,
      createdAt: createdAt ?? this.createdAt,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      sessionId: sessionId ?? this.sessionId,
      status: status ?? this.status,
      baselineUpdatedAt: baselineUpdatedAt ?? this.baselineUpdatedAt,
      baselineDeleted: baselineDeleted ?? this.baselineDeleted,
      baselineVersion: baselineVersion ?? this.baselineVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (baselineUpdatedAt.present) {
      map['baseline_updated_at'] = Variable<int>(baselineUpdatedAt.value);
    }
    if (baselineDeleted.present) {
      map['baseline_deleted'] = Variable<int>(baselineDeleted.value);
    }
    if (baselineVersion.present) {
      map['baseline_version'] = Variable<int>(baselineVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxEntriesCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('entityType: $entityType, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('attempts: $attempts, ')
          ..write('createdAt: $createdAt, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('sessionId: $sessionId, ')
          ..write('status: $status, ')
          ..write('baselineUpdatedAt: $baselineUpdatedAt, ')
          ..write('baselineDeleted: $baselineDeleted, ')
          ..write('baselineVersion: $baselineVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConflictRecordsTable extends ConflictRecords
    with TableInfo<$ConflictRecordsTable, ConflictRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConflictRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _winnerMeta = const VerificationMeta('winner');
  @override
  late final GeneratedColumn<String> winner = GeneratedColumn<String>(
    'winner',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localSnapshotJsonMeta = const VerificationMeta(
    'localSnapshotJson',
  );
  @override
  late final GeneratedColumn<String> localSnapshotJson =
      GeneratedColumn<String>(
        'local_snapshot_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _serverSnapshotJsonMeta =
      const VerificationMeta('serverSnapshotJson');
  @override
  late final GeneratedColumn<String> serverSnapshotJson =
      GeneratedColumn<String>(
        'server_snapshot_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _resolvedSnapshotJsonMeta =
      const VerificationMeta('resolvedSnapshotJson');
  @override
  late final GeneratedColumn<String> resolvedSnapshotJson =
      GeneratedColumn<String>(
        'resolved_snapshot_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _resolvedAtMeta = const VerificationMeta(
    'resolvedAt',
  );
  @override
  late final GeneratedColumn<int> resolvedAt = GeneratedColumn<int>(
    'resolved_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outboxOpIdMeta = const VerificationMeta(
    'outboxOpId',
  );
  @override
  late final GeneratedColumn<String> outboxOpId = GeneratedColumn<String>(
    'outbox_op_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _outboxIdempotencyKeyMeta =
      const VerificationMeta('outboxIdempotencyKey');
  @override
  late final GeneratedColumn<String> outboxIdempotencyKey =
      GeneratedColumn<String>(
        'outbox_idempotency_key',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _reviewedAtMeta = const VerificationMeta(
    'reviewedAt',
  );
  @override
  late final GeneratedColumn<int> reviewedAt = GeneratedColumn<int>(
    'reviewed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    groupId,
    entityType,
    entityId,
    kind,
    winner,
    localSnapshotJson,
    serverSnapshotJson,
    resolvedSnapshotJson,
    resolvedAt,
    outboxOpId,
    outboxIdempotencyKey,
    reviewedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'conflict_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConflictRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('winner')) {
      context.handle(
        _winnerMeta,
        winner.isAcceptableOrUnknown(data['winner']!, _winnerMeta),
      );
    } else if (isInserting) {
      context.missing(_winnerMeta);
    }
    if (data.containsKey('local_snapshot_json')) {
      context.handle(
        _localSnapshotJsonMeta,
        localSnapshotJson.isAcceptableOrUnknown(
          data['local_snapshot_json']!,
          _localSnapshotJsonMeta,
        ),
      );
    }
    if (data.containsKey('server_snapshot_json')) {
      context.handle(
        _serverSnapshotJsonMeta,
        serverSnapshotJson.isAcceptableOrUnknown(
          data['server_snapshot_json']!,
          _serverSnapshotJsonMeta,
        ),
      );
    }
    if (data.containsKey('resolved_snapshot_json')) {
      context.handle(
        _resolvedSnapshotJsonMeta,
        resolvedSnapshotJson.isAcceptableOrUnknown(
          data['resolved_snapshot_json']!,
          _resolvedSnapshotJsonMeta,
        ),
      );
    }
    if (data.containsKey('resolved_at')) {
      context.handle(
        _resolvedAtMeta,
        resolvedAt.isAcceptableOrUnknown(data['resolved_at']!, _resolvedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_resolvedAtMeta);
    }
    if (data.containsKey('outbox_op_id')) {
      context.handle(
        _outboxOpIdMeta,
        outboxOpId.isAcceptableOrUnknown(
          data['outbox_op_id']!,
          _outboxOpIdMeta,
        ),
      );
    }
    if (data.containsKey('outbox_idempotency_key')) {
      context.handle(
        _outboxIdempotencyKeyMeta,
        outboxIdempotencyKey.isAcceptableOrUnknown(
          data['outbox_idempotency_key']!,
          _outboxIdempotencyKeyMeta,
        ),
      );
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
        _reviewedAtMeta,
        reviewedAt.isAcceptableOrUnknown(data['reviewed_at']!, _reviewedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConflictRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConflictRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      winner: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}winner'],
      )!,
      localSnapshotJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_snapshot_json'],
      ),
      serverSnapshotJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_snapshot_json'],
      ),
      resolvedSnapshotJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resolved_snapshot_json'],
      ),
      resolvedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}resolved_at'],
      )!,
      outboxOpId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outbox_op_id'],
      ),
      outboxIdempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outbox_idempotency_key'],
      ),
      reviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reviewed_at'],
      ),
    );
  }

  @override
  $ConflictRecordsTable createAlias(String alias) {
    return $ConflictRecordsTable(attachedDatabase, alias);
  }
}

class ConflictRecord extends DataClass implements Insertable<ConflictRecord> {
  final String id;
  final int groupId;
  final String entityType;
  final String entityId;
  final String kind;
  final String winner;
  final String? localSnapshotJson;
  final String? serverSnapshotJson;
  final String? resolvedSnapshotJson;
  final int resolvedAt;
  final String? outboxOpId;
  final String? outboxIdempotencyKey;
  final int? reviewedAt;
  const ConflictRecord({
    required this.id,
    required this.groupId,
    required this.entityType,
    required this.entityId,
    required this.kind,
    required this.winner,
    this.localSnapshotJson,
    this.serverSnapshotJson,
    this.resolvedSnapshotJson,
    required this.resolvedAt,
    this.outboxOpId,
    this.outboxIdempotencyKey,
    this.reviewedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['group_id'] = Variable<int>(groupId);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['kind'] = Variable<String>(kind);
    map['winner'] = Variable<String>(winner);
    if (!nullToAbsent || localSnapshotJson != null) {
      map['local_snapshot_json'] = Variable<String>(localSnapshotJson);
    }
    if (!nullToAbsent || serverSnapshotJson != null) {
      map['server_snapshot_json'] = Variable<String>(serverSnapshotJson);
    }
    if (!nullToAbsent || resolvedSnapshotJson != null) {
      map['resolved_snapshot_json'] = Variable<String>(resolvedSnapshotJson);
    }
    map['resolved_at'] = Variable<int>(resolvedAt);
    if (!nullToAbsent || outboxOpId != null) {
      map['outbox_op_id'] = Variable<String>(outboxOpId);
    }
    if (!nullToAbsent || outboxIdempotencyKey != null) {
      map['outbox_idempotency_key'] = Variable<String>(outboxIdempotencyKey);
    }
    if (!nullToAbsent || reviewedAt != null) {
      map['reviewed_at'] = Variable<int>(reviewedAt);
    }
    return map;
  }

  ConflictRecordsCompanion toCompanion(bool nullToAbsent) {
    return ConflictRecordsCompanion(
      id: Value(id),
      groupId: Value(groupId),
      entityType: Value(entityType),
      entityId: Value(entityId),
      kind: Value(kind),
      winner: Value(winner),
      localSnapshotJson: localSnapshotJson == null && nullToAbsent
          ? const Value.absent()
          : Value(localSnapshotJson),
      serverSnapshotJson: serverSnapshotJson == null && nullToAbsent
          ? const Value.absent()
          : Value(serverSnapshotJson),
      resolvedSnapshotJson: resolvedSnapshotJson == null && nullToAbsent
          ? const Value.absent()
          : Value(resolvedSnapshotJson),
      resolvedAt: Value(resolvedAt),
      outboxOpId: outboxOpId == null && nullToAbsent
          ? const Value.absent()
          : Value(outboxOpId),
      outboxIdempotencyKey: outboxIdempotencyKey == null && nullToAbsent
          ? const Value.absent()
          : Value(outboxIdempotencyKey),
      reviewedAt: reviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewedAt),
    );
  }

  factory ConflictRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConflictRecord(
      id: serializer.fromJson<String>(json['id']),
      groupId: serializer.fromJson<int>(json['groupId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      kind: serializer.fromJson<String>(json['kind']),
      winner: serializer.fromJson<String>(json['winner']),
      localSnapshotJson: serializer.fromJson<String?>(
        json['localSnapshotJson'],
      ),
      serverSnapshotJson: serializer.fromJson<String?>(
        json['serverSnapshotJson'],
      ),
      resolvedSnapshotJson: serializer.fromJson<String?>(
        json['resolvedSnapshotJson'],
      ),
      resolvedAt: serializer.fromJson<int>(json['resolvedAt']),
      outboxOpId: serializer.fromJson<String?>(json['outboxOpId']),
      outboxIdempotencyKey: serializer.fromJson<String?>(
        json['outboxIdempotencyKey'],
      ),
      reviewedAt: serializer.fromJson<int?>(json['reviewedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'groupId': serializer.toJson<int>(groupId),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'kind': serializer.toJson<String>(kind),
      'winner': serializer.toJson<String>(winner),
      'localSnapshotJson': serializer.toJson<String?>(localSnapshotJson),
      'serverSnapshotJson': serializer.toJson<String?>(serverSnapshotJson),
      'resolvedSnapshotJson': serializer.toJson<String?>(resolvedSnapshotJson),
      'resolvedAt': serializer.toJson<int>(resolvedAt),
      'outboxOpId': serializer.toJson<String?>(outboxOpId),
      'outboxIdempotencyKey': serializer.toJson<String?>(outboxIdempotencyKey),
      'reviewedAt': serializer.toJson<int?>(reviewedAt),
    };
  }

  ConflictRecord copyWith({
    String? id,
    int? groupId,
    String? entityType,
    String? entityId,
    String? kind,
    String? winner,
    Value<String?> localSnapshotJson = const Value.absent(),
    Value<String?> serverSnapshotJson = const Value.absent(),
    Value<String?> resolvedSnapshotJson = const Value.absent(),
    int? resolvedAt,
    Value<String?> outboxOpId = const Value.absent(),
    Value<String?> outboxIdempotencyKey = const Value.absent(),
    Value<int?> reviewedAt = const Value.absent(),
  }) => ConflictRecord(
    id: id ?? this.id,
    groupId: groupId ?? this.groupId,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    kind: kind ?? this.kind,
    winner: winner ?? this.winner,
    localSnapshotJson: localSnapshotJson.present
        ? localSnapshotJson.value
        : this.localSnapshotJson,
    serverSnapshotJson: serverSnapshotJson.present
        ? serverSnapshotJson.value
        : this.serverSnapshotJson,
    resolvedSnapshotJson: resolvedSnapshotJson.present
        ? resolvedSnapshotJson.value
        : this.resolvedSnapshotJson,
    resolvedAt: resolvedAt ?? this.resolvedAt,
    outboxOpId: outboxOpId.present ? outboxOpId.value : this.outboxOpId,
    outboxIdempotencyKey: outboxIdempotencyKey.present
        ? outboxIdempotencyKey.value
        : this.outboxIdempotencyKey,
    reviewedAt: reviewedAt.present ? reviewedAt.value : this.reviewedAt,
  );
  ConflictRecord copyWithCompanion(ConflictRecordsCompanion data) {
    return ConflictRecord(
      id: data.id.present ? data.id.value : this.id,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      kind: data.kind.present ? data.kind.value : this.kind,
      winner: data.winner.present ? data.winner.value : this.winner,
      localSnapshotJson: data.localSnapshotJson.present
          ? data.localSnapshotJson.value
          : this.localSnapshotJson,
      serverSnapshotJson: data.serverSnapshotJson.present
          ? data.serverSnapshotJson.value
          : this.serverSnapshotJson,
      resolvedSnapshotJson: data.resolvedSnapshotJson.present
          ? data.resolvedSnapshotJson.value
          : this.resolvedSnapshotJson,
      resolvedAt: data.resolvedAt.present
          ? data.resolvedAt.value
          : this.resolvedAt,
      outboxOpId: data.outboxOpId.present
          ? data.outboxOpId.value
          : this.outboxOpId,
      outboxIdempotencyKey: data.outboxIdempotencyKey.present
          ? data.outboxIdempotencyKey.value
          : this.outboxIdempotencyKey,
      reviewedAt: data.reviewedAt.present
          ? data.reviewedAt.value
          : this.reviewedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConflictRecord(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('kind: $kind, ')
          ..write('winner: $winner, ')
          ..write('localSnapshotJson: $localSnapshotJson, ')
          ..write('serverSnapshotJson: $serverSnapshotJson, ')
          ..write('resolvedSnapshotJson: $resolvedSnapshotJson, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('outboxOpId: $outboxOpId, ')
          ..write('outboxIdempotencyKey: $outboxIdempotencyKey, ')
          ..write('reviewedAt: $reviewedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    groupId,
    entityType,
    entityId,
    kind,
    winner,
    localSnapshotJson,
    serverSnapshotJson,
    resolvedSnapshotJson,
    resolvedAt,
    outboxOpId,
    outboxIdempotencyKey,
    reviewedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConflictRecord &&
          other.id == this.id &&
          other.groupId == this.groupId &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.kind == this.kind &&
          other.winner == this.winner &&
          other.localSnapshotJson == this.localSnapshotJson &&
          other.serverSnapshotJson == this.serverSnapshotJson &&
          other.resolvedSnapshotJson == this.resolvedSnapshotJson &&
          other.resolvedAt == this.resolvedAt &&
          other.outboxOpId == this.outboxOpId &&
          other.outboxIdempotencyKey == this.outboxIdempotencyKey &&
          other.reviewedAt == this.reviewedAt);
}

class ConflictRecordsCompanion extends UpdateCompanion<ConflictRecord> {
  final Value<String> id;
  final Value<int> groupId;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> kind;
  final Value<String> winner;
  final Value<String?> localSnapshotJson;
  final Value<String?> serverSnapshotJson;
  final Value<String?> resolvedSnapshotJson;
  final Value<int> resolvedAt;
  final Value<String?> outboxOpId;
  final Value<String?> outboxIdempotencyKey;
  final Value<int?> reviewedAt;
  final Value<int> rowid;
  const ConflictRecordsCompanion({
    this.id = const Value.absent(),
    this.groupId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.kind = const Value.absent(),
    this.winner = const Value.absent(),
    this.localSnapshotJson = const Value.absent(),
    this.serverSnapshotJson = const Value.absent(),
    this.resolvedSnapshotJson = const Value.absent(),
    this.resolvedAt = const Value.absent(),
    this.outboxOpId = const Value.absent(),
    this.outboxIdempotencyKey = const Value.absent(),
    this.reviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConflictRecordsCompanion.insert({
    required String id,
    required int groupId,
    required String entityType,
    required String entityId,
    required String kind,
    required String winner,
    this.localSnapshotJson = const Value.absent(),
    this.serverSnapshotJson = const Value.absent(),
    this.resolvedSnapshotJson = const Value.absent(),
    required int resolvedAt,
    this.outboxOpId = const Value.absent(),
    this.outboxIdempotencyKey = const Value.absent(),
    this.reviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       groupId = Value(groupId),
       entityType = Value(entityType),
       entityId = Value(entityId),
       kind = Value(kind),
       winner = Value(winner),
       resolvedAt = Value(resolvedAt);
  static Insertable<ConflictRecord> custom({
    Expression<String>? id,
    Expression<int>? groupId,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? kind,
    Expression<String>? winner,
    Expression<String>? localSnapshotJson,
    Expression<String>? serverSnapshotJson,
    Expression<String>? resolvedSnapshotJson,
    Expression<int>? resolvedAt,
    Expression<String>? outboxOpId,
    Expression<String>? outboxIdempotencyKey,
    Expression<int>? reviewedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (groupId != null) 'group_id': groupId,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (kind != null) 'kind': kind,
      if (winner != null) 'winner': winner,
      if (localSnapshotJson != null) 'local_snapshot_json': localSnapshotJson,
      if (serverSnapshotJson != null)
        'server_snapshot_json': serverSnapshotJson,
      if (resolvedSnapshotJson != null)
        'resolved_snapshot_json': resolvedSnapshotJson,
      if (resolvedAt != null) 'resolved_at': resolvedAt,
      if (outboxOpId != null) 'outbox_op_id': outboxOpId,
      if (outboxIdempotencyKey != null)
        'outbox_idempotency_key': outboxIdempotencyKey,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConflictRecordsCompanion copyWith({
    Value<String>? id,
    Value<int>? groupId,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? kind,
    Value<String>? winner,
    Value<String?>? localSnapshotJson,
    Value<String?>? serverSnapshotJson,
    Value<String?>? resolvedSnapshotJson,
    Value<int>? resolvedAt,
    Value<String?>? outboxOpId,
    Value<String?>? outboxIdempotencyKey,
    Value<int?>? reviewedAt,
    Value<int>? rowid,
  }) {
    return ConflictRecordsCompanion(
      id: id ?? this.id,
      groupId: groupId ?? this.groupId,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      kind: kind ?? this.kind,
      winner: winner ?? this.winner,
      localSnapshotJson: localSnapshotJson ?? this.localSnapshotJson,
      serverSnapshotJson: serverSnapshotJson ?? this.serverSnapshotJson,
      resolvedSnapshotJson: resolvedSnapshotJson ?? this.resolvedSnapshotJson,
      resolvedAt: resolvedAt ?? this.resolvedAt,
      outboxOpId: outboxOpId ?? this.outboxOpId,
      outboxIdempotencyKey: outboxIdempotencyKey ?? this.outboxIdempotencyKey,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (winner.present) {
      map['winner'] = Variable<String>(winner.value);
    }
    if (localSnapshotJson.present) {
      map['local_snapshot_json'] = Variable<String>(localSnapshotJson.value);
    }
    if (serverSnapshotJson.present) {
      map['server_snapshot_json'] = Variable<String>(serverSnapshotJson.value);
    }
    if (resolvedSnapshotJson.present) {
      map['resolved_snapshot_json'] = Variable<String>(
        resolvedSnapshotJson.value,
      );
    }
    if (resolvedAt.present) {
      map['resolved_at'] = Variable<int>(resolvedAt.value);
    }
    if (outboxOpId.present) {
      map['outbox_op_id'] = Variable<String>(outboxOpId.value);
    }
    if (outboxIdempotencyKey.present) {
      map['outbox_idempotency_key'] = Variable<String>(
        outboxIdempotencyKey.value,
      );
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<int>(reviewedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConflictRecordsCompanion(')
          ..write('id: $id, ')
          ..write('groupId: $groupId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('kind: $kind, ')
          ..write('winner: $winner, ')
          ..write('localSnapshotJson: $localSnapshotJson, ')
          ..write('serverSnapshotJson: $serverSnapshotJson, ')
          ..write('resolvedSnapshotJson: $resolvedSnapshotJson, ')
          ..write('resolvedAt: $resolvedAt, ')
          ..write('outboxOpId: $outboxOpId, ')
          ..write('outboxIdempotencyKey: $outboxIdempotencyKey, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttachmentUploadEntriesTable extends AttachmentUploadEntries
    with TableInfo<$AttachmentUploadEntriesTable, AttachmentUploadEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttachmentUploadEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uploadIdMeta = const VerificationMeta(
    'uploadId',
  );
  @override
  late final GeneratedColumn<String> uploadId = GeneratedColumn<String>(
    'upload_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _groupIdMeta = const VerificationMeta(
    'groupId',
  );
  @override
  late final GeneratedColumn<int> groupId = GeneratedColumn<int>(
    'group_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localFilePathMeta = const VerificationMeta(
    'localFilePath',
  );
  @override
  late final GeneratedColumn<String> localFilePath = GeneratedColumn<String>(
    'local_file_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetEntityTypeMeta = const VerificationMeta(
    'targetEntityType',
  );
  @override
  late final GeneratedColumn<String> targetEntityType = GeneratedColumn<String>(
    'target_entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetEntityIdMeta = const VerificationMeta(
    'targetEntityId',
  );
  @override
  late final GeneratedColumn<String> targetEntityId = GeneratedColumn<String>(
    'target_entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _byteSizeMeta = const VerificationMeta(
    'byteSize',
  );
  @override
  late final GeneratedColumn<int> byteSize = GeneratedColumn<int>(
    'byte_size',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uploadedOffsetMeta = const VerificationMeta(
    'uploadedOffset',
  );
  @override
  late final GeneratedColumn<int> uploadedOffset = GeneratedColumn<int>(
    'uploaded_offset',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _completedChunksJsonMeta =
      const VerificationMeta('completedChunksJson');
  @override
  late final GeneratedColumn<String> completedChunksJson =
      GeneratedColumn<String>(
        'completed_chunks_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _nextAttemptAtMeta = const VerificationMeta(
    'nextAttemptAt',
  );
  @override
  late final GeneratedColumn<int> nextAttemptAt = GeneratedColumn<int>(
    'next_attempt_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uploadId,
    groupId,
    sessionId,
    localFilePath,
    targetEntityType,
    targetEntityId,
    byteSize,
    uploadedOffset,
    completedChunksJson,
    retryCount,
    status,
    nextAttemptAt,
    lastError,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attachment_upload_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttachmentUploadEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('upload_id')) {
      context.handle(
        _uploadIdMeta,
        uploadId.isAcceptableOrUnknown(data['upload_id']!, _uploadIdMeta),
      );
    } else if (isInserting) {
      context.missing(_uploadIdMeta);
    }
    if (data.containsKey('group_id')) {
      context.handle(
        _groupIdMeta,
        groupId.isAcceptableOrUnknown(data['group_id']!, _groupIdMeta),
      );
    } else if (isInserting) {
      context.missing(_groupIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    }
    if (data.containsKey('local_file_path')) {
      context.handle(
        _localFilePathMeta,
        localFilePath.isAcceptableOrUnknown(
          data['local_file_path']!,
          _localFilePathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localFilePathMeta);
    }
    if (data.containsKey('target_entity_type')) {
      context.handle(
        _targetEntityTypeMeta,
        targetEntityType.isAcceptableOrUnknown(
          data['target_entity_type']!,
          _targetEntityTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetEntityTypeMeta);
    }
    if (data.containsKey('target_entity_id')) {
      context.handle(
        _targetEntityIdMeta,
        targetEntityId.isAcceptableOrUnknown(
          data['target_entity_id']!,
          _targetEntityIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetEntityIdMeta);
    }
    if (data.containsKey('byte_size')) {
      context.handle(
        _byteSizeMeta,
        byteSize.isAcceptableOrUnknown(data['byte_size']!, _byteSizeMeta),
      );
    } else if (isInserting) {
      context.missing(_byteSizeMeta);
    }
    if (data.containsKey('uploaded_offset')) {
      context.handle(
        _uploadedOffsetMeta,
        uploadedOffset.isAcceptableOrUnknown(
          data['uploaded_offset']!,
          _uploadedOffsetMeta,
        ),
      );
    }
    if (data.containsKey('completed_chunks_json')) {
      context.handle(
        _completedChunksJsonMeta,
        completedChunksJson.isAcceptableOrUnknown(
          data['completed_chunks_json']!,
          _completedChunksJsonMeta,
        ),
      );
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
        _nextAttemptAtMeta,
        nextAttemptAt.isAcceptableOrUnknown(
          data['next_attempt_at']!,
          _nextAttemptAtMeta,
        ),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uploadId};
  @override
  AttachmentUploadEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttachmentUploadEntry(
      uploadId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}upload_id'],
      )!,
      groupId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}group_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      ),
      localFilePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_file_path'],
      )!,
      targetEntityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_entity_type'],
      )!,
      targetEntityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_entity_id'],
      )!,
      byteSize: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}byte_size'],
      )!,
      uploadedOffset: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}uploaded_offset'],
      )!,
      completedChunksJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}completed_chunks_json'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      nextAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_attempt_at'],
      ),
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AttachmentUploadEntriesTable createAlias(String alias) {
    return $AttachmentUploadEntriesTable(attachedDatabase, alias);
  }
}

class AttachmentUploadEntry extends DataClass
    implements Insertable<AttachmentUploadEntry> {
  final String uploadId;
  final int groupId;
  final String? sessionId;
  final String localFilePath;
  final String targetEntityType;
  final String targetEntityId;
  final int byteSize;
  final int uploadedOffset;
  final String completedChunksJson;
  final int retryCount;
  final String status;
  final int? nextAttemptAt;
  final String? lastError;
  final int createdAt;
  final int updatedAt;
  const AttachmentUploadEntry({
    required this.uploadId,
    required this.groupId,
    this.sessionId,
    required this.localFilePath,
    required this.targetEntityType,
    required this.targetEntityId,
    required this.byteSize,
    required this.uploadedOffset,
    required this.completedChunksJson,
    required this.retryCount,
    required this.status,
    this.nextAttemptAt,
    this.lastError,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['upload_id'] = Variable<String>(uploadId);
    map['group_id'] = Variable<int>(groupId);
    if (!nullToAbsent || sessionId != null) {
      map['session_id'] = Variable<String>(sessionId);
    }
    map['local_file_path'] = Variable<String>(localFilePath);
    map['target_entity_type'] = Variable<String>(targetEntityType);
    map['target_entity_id'] = Variable<String>(targetEntityId);
    map['byte_size'] = Variable<int>(byteSize);
    map['uploaded_offset'] = Variable<int>(uploadedOffset);
    map['completed_chunks_json'] = Variable<String>(completedChunksJson);
    map['retry_count'] = Variable<int>(retryCount);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || nextAttemptAt != null) {
      map['next_attempt_at'] = Variable<int>(nextAttemptAt);
    }
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  AttachmentUploadEntriesCompanion toCompanion(bool nullToAbsent) {
    return AttachmentUploadEntriesCompanion(
      uploadId: Value(uploadId),
      groupId: Value(groupId),
      sessionId: sessionId == null && nullToAbsent
          ? const Value.absent()
          : Value(sessionId),
      localFilePath: Value(localFilePath),
      targetEntityType: Value(targetEntityType),
      targetEntityId: Value(targetEntityId),
      byteSize: Value(byteSize),
      uploadedOffset: Value(uploadedOffset),
      completedChunksJson: Value(completedChunksJson),
      retryCount: Value(retryCount),
      status: Value(status),
      nextAttemptAt: nextAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAt),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AttachmentUploadEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttachmentUploadEntry(
      uploadId: serializer.fromJson<String>(json['uploadId']),
      groupId: serializer.fromJson<int>(json['groupId']),
      sessionId: serializer.fromJson<String?>(json['sessionId']),
      localFilePath: serializer.fromJson<String>(json['localFilePath']),
      targetEntityType: serializer.fromJson<String>(json['targetEntityType']),
      targetEntityId: serializer.fromJson<String>(json['targetEntityId']),
      byteSize: serializer.fromJson<int>(json['byteSize']),
      uploadedOffset: serializer.fromJson<int>(json['uploadedOffset']),
      completedChunksJson: serializer.fromJson<String>(
        json['completedChunksJson'],
      ),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      status: serializer.fromJson<String>(json['status']),
      nextAttemptAt: serializer.fromJson<int?>(json['nextAttemptAt']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uploadId': serializer.toJson<String>(uploadId),
      'groupId': serializer.toJson<int>(groupId),
      'sessionId': serializer.toJson<String?>(sessionId),
      'localFilePath': serializer.toJson<String>(localFilePath),
      'targetEntityType': serializer.toJson<String>(targetEntityType),
      'targetEntityId': serializer.toJson<String>(targetEntityId),
      'byteSize': serializer.toJson<int>(byteSize),
      'uploadedOffset': serializer.toJson<int>(uploadedOffset),
      'completedChunksJson': serializer.toJson<String>(completedChunksJson),
      'retryCount': serializer.toJson<int>(retryCount),
      'status': serializer.toJson<String>(status),
      'nextAttemptAt': serializer.toJson<int?>(nextAttemptAt),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  AttachmentUploadEntry copyWith({
    String? uploadId,
    int? groupId,
    Value<String?> sessionId = const Value.absent(),
    String? localFilePath,
    String? targetEntityType,
    String? targetEntityId,
    int? byteSize,
    int? uploadedOffset,
    String? completedChunksJson,
    int? retryCount,
    String? status,
    Value<int?> nextAttemptAt = const Value.absent(),
    Value<String?> lastError = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => AttachmentUploadEntry(
    uploadId: uploadId ?? this.uploadId,
    groupId: groupId ?? this.groupId,
    sessionId: sessionId.present ? sessionId.value : this.sessionId,
    localFilePath: localFilePath ?? this.localFilePath,
    targetEntityType: targetEntityType ?? this.targetEntityType,
    targetEntityId: targetEntityId ?? this.targetEntityId,
    byteSize: byteSize ?? this.byteSize,
    uploadedOffset: uploadedOffset ?? this.uploadedOffset,
    completedChunksJson: completedChunksJson ?? this.completedChunksJson,
    retryCount: retryCount ?? this.retryCount,
    status: status ?? this.status,
    nextAttemptAt: nextAttemptAt.present
        ? nextAttemptAt.value
        : this.nextAttemptAt,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AttachmentUploadEntry copyWithCompanion(
    AttachmentUploadEntriesCompanion data,
  ) {
    return AttachmentUploadEntry(
      uploadId: data.uploadId.present ? data.uploadId.value : this.uploadId,
      groupId: data.groupId.present ? data.groupId.value : this.groupId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      localFilePath: data.localFilePath.present
          ? data.localFilePath.value
          : this.localFilePath,
      targetEntityType: data.targetEntityType.present
          ? data.targetEntityType.value
          : this.targetEntityType,
      targetEntityId: data.targetEntityId.present
          ? data.targetEntityId.value
          : this.targetEntityId,
      byteSize: data.byteSize.present ? data.byteSize.value : this.byteSize,
      uploadedOffset: data.uploadedOffset.present
          ? data.uploadedOffset.value
          : this.uploadedOffset,
      completedChunksJson: data.completedChunksJson.present
          ? data.completedChunksJson.value
          : this.completedChunksJson,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      status: data.status.present ? data.status.value : this.status,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentUploadEntry(')
          ..write('uploadId: $uploadId, ')
          ..write('groupId: $groupId, ')
          ..write('sessionId: $sessionId, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('targetEntityType: $targetEntityType, ')
          ..write('targetEntityId: $targetEntityId, ')
          ..write('byteSize: $byteSize, ')
          ..write('uploadedOffset: $uploadedOffset, ')
          ..write('completedChunksJson: $completedChunksJson, ')
          ..write('retryCount: $retryCount, ')
          ..write('status: $status, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uploadId,
    groupId,
    sessionId,
    localFilePath,
    targetEntityType,
    targetEntityId,
    byteSize,
    uploadedOffset,
    completedChunksJson,
    retryCount,
    status,
    nextAttemptAt,
    lastError,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttachmentUploadEntry &&
          other.uploadId == this.uploadId &&
          other.groupId == this.groupId &&
          other.sessionId == this.sessionId &&
          other.localFilePath == this.localFilePath &&
          other.targetEntityType == this.targetEntityType &&
          other.targetEntityId == this.targetEntityId &&
          other.byteSize == this.byteSize &&
          other.uploadedOffset == this.uploadedOffset &&
          other.completedChunksJson == this.completedChunksJson &&
          other.retryCount == this.retryCount &&
          other.status == this.status &&
          other.nextAttemptAt == this.nextAttemptAt &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AttachmentUploadEntriesCompanion
    extends UpdateCompanion<AttachmentUploadEntry> {
  final Value<String> uploadId;
  final Value<int> groupId;
  final Value<String?> sessionId;
  final Value<String> localFilePath;
  final Value<String> targetEntityType;
  final Value<String> targetEntityId;
  final Value<int> byteSize;
  final Value<int> uploadedOffset;
  final Value<String> completedChunksJson;
  final Value<int> retryCount;
  final Value<String> status;
  final Value<int?> nextAttemptAt;
  final Value<String?> lastError;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const AttachmentUploadEntriesCompanion({
    this.uploadId = const Value.absent(),
    this.groupId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.localFilePath = const Value.absent(),
    this.targetEntityType = const Value.absent(),
    this.targetEntityId = const Value.absent(),
    this.byteSize = const Value.absent(),
    this.uploadedOffset = const Value.absent(),
    this.completedChunksJson = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.status = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttachmentUploadEntriesCompanion.insert({
    required String uploadId,
    required int groupId,
    this.sessionId = const Value.absent(),
    required String localFilePath,
    required String targetEntityType,
    required String targetEntityId,
    required int byteSize,
    this.uploadedOffset = const Value.absent(),
    this.completedChunksJson = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.status = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.lastError = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : uploadId = Value(uploadId),
       groupId = Value(groupId),
       localFilePath = Value(localFilePath),
       targetEntityType = Value(targetEntityType),
       targetEntityId = Value(targetEntityId),
       byteSize = Value(byteSize),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<AttachmentUploadEntry> custom({
    Expression<String>? uploadId,
    Expression<int>? groupId,
    Expression<String>? sessionId,
    Expression<String>? localFilePath,
    Expression<String>? targetEntityType,
    Expression<String>? targetEntityId,
    Expression<int>? byteSize,
    Expression<int>? uploadedOffset,
    Expression<String>? completedChunksJson,
    Expression<int>? retryCount,
    Expression<String>? status,
    Expression<int>? nextAttemptAt,
    Expression<String>? lastError,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uploadId != null) 'upload_id': uploadId,
      if (groupId != null) 'group_id': groupId,
      if (sessionId != null) 'session_id': sessionId,
      if (localFilePath != null) 'local_file_path': localFilePath,
      if (targetEntityType != null) 'target_entity_type': targetEntityType,
      if (targetEntityId != null) 'target_entity_id': targetEntityId,
      if (byteSize != null) 'byte_size': byteSize,
      if (uploadedOffset != null) 'uploaded_offset': uploadedOffset,
      if (completedChunksJson != null)
        'completed_chunks_json': completedChunksJson,
      if (retryCount != null) 'retry_count': retryCount,
      if (status != null) 'status': status,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttachmentUploadEntriesCompanion copyWith({
    Value<String>? uploadId,
    Value<int>? groupId,
    Value<String?>? sessionId,
    Value<String>? localFilePath,
    Value<String>? targetEntityType,
    Value<String>? targetEntityId,
    Value<int>? byteSize,
    Value<int>? uploadedOffset,
    Value<String>? completedChunksJson,
    Value<int>? retryCount,
    Value<String>? status,
    Value<int?>? nextAttemptAt,
    Value<String?>? lastError,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return AttachmentUploadEntriesCompanion(
      uploadId: uploadId ?? this.uploadId,
      groupId: groupId ?? this.groupId,
      sessionId: sessionId ?? this.sessionId,
      localFilePath: localFilePath ?? this.localFilePath,
      targetEntityType: targetEntityType ?? this.targetEntityType,
      targetEntityId: targetEntityId ?? this.targetEntityId,
      byteSize: byteSize ?? this.byteSize,
      uploadedOffset: uploadedOffset ?? this.uploadedOffset,
      completedChunksJson: completedChunksJson ?? this.completedChunksJson,
      retryCount: retryCount ?? this.retryCount,
      status: status ?? this.status,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uploadId.present) {
      map['upload_id'] = Variable<String>(uploadId.value);
    }
    if (groupId.present) {
      map['group_id'] = Variable<int>(groupId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (localFilePath.present) {
      map['local_file_path'] = Variable<String>(localFilePath.value);
    }
    if (targetEntityType.present) {
      map['target_entity_type'] = Variable<String>(targetEntityType.value);
    }
    if (targetEntityId.present) {
      map['target_entity_id'] = Variable<String>(targetEntityId.value);
    }
    if (byteSize.present) {
      map['byte_size'] = Variable<int>(byteSize.value);
    }
    if (uploadedOffset.present) {
      map['uploaded_offset'] = Variable<int>(uploadedOffset.value);
    }
    if (completedChunksJson.present) {
      map['completed_chunks_json'] = Variable<String>(
        completedChunksJson.value,
      );
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<int>(nextAttemptAt.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentUploadEntriesCompanion(')
          ..write('uploadId: $uploadId, ')
          ..write('groupId: $groupId, ')
          ..write('sessionId: $sessionId, ')
          ..write('localFilePath: $localFilePath, ')
          ..write('targetEntityType: $targetEntityType, ')
          ..write('targetEntityId: $targetEntityId, ')
          ..write('byteSize: $byteSize, ')
          ..write('uploadedOffset: $uploadedOffset, ')
          ..write('completedChunksJson: $completedChunksJson, ')
          ..write('retryCount: $retryCount, ')
          ..write('status: $status, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CachedEntitiesTable cachedEntities = $CachedEntitiesTable(this);
  late final $SyncCursorsTable syncCursors = $SyncCursorsTable(this);
  late final $OutboxEntriesTable outboxEntries = $OutboxEntriesTable(this);
  late final $ConflictRecordsTable conflictRecords = $ConflictRecordsTable(
    this,
  );
  late final $AttachmentUploadEntriesTable attachmentUploadEntries =
      $AttachmentUploadEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cachedEntities,
    syncCursors,
    outboxEntries,
    conflictRecords,
    attachmentUploadEntries,
  ];
}

typedef $$CachedEntitiesTableCreateCompanionBuilder =
    CachedEntitiesCompanion Function({
      required String id,
      required int groupId,
      required String entityType,
      required String entityId,
      required String payloadJson,
      required int updatedAt,
      Value<int> deleted,
      Value<int> rowid,
    });
typedef $$CachedEntitiesTableUpdateCompanionBuilder =
    CachedEntitiesCompanion Function({
      Value<String> id,
      Value<int> groupId,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> payloadJson,
      Value<int> updatedAt,
      Value<int> deleted,
      Value<int> rowid,
    });

class $$CachedEntitiesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedEntitiesTable> {
  $$CachedEntitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedEntitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedEntitiesTable> {
  $$CachedEntitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedEntitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedEntitiesTable> {
  $$CachedEntitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$CachedEntitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CachedEntitiesTable,
          CachedEntity,
          $$CachedEntitiesTableFilterComposer,
          $$CachedEntitiesTableOrderingComposer,
          $$CachedEntitiesTableAnnotationComposer,
          $$CachedEntitiesTableCreateCompanionBuilder,
          $$CachedEntitiesTableUpdateCompanionBuilder,
          (
            CachedEntity,
            BaseReferences<_$AppDatabase, $CachedEntitiesTable, CachedEntity>,
          ),
          CachedEntity,
          PrefetchHooks Function()
        > {
  $$CachedEntitiesTableTableManager(
    _$AppDatabase db,
    $CachedEntitiesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedEntitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedEntitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedEntitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> groupId = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedEntitiesCompanion(
                id: id,
                groupId: groupId,
                entityType: entityType,
                entityId: entityId,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int groupId,
                required String entityType,
                required String entityId,
                required String payloadJson,
                required int updatedAt,
                Value<int> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CachedEntitiesCompanion.insert(
                id: id,
                groupId: groupId,
                entityType: entityType,
                entityId: entityId,
                payloadJson: payloadJson,
                updatedAt: updatedAt,
                deleted: deleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CachedEntitiesTable, CachedEntity>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CachedEntitiesTable,
                    CachedEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedEntitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CachedEntitiesTable,
      CachedEntity,
      $$CachedEntitiesTableFilterComposer,
      $$CachedEntitiesTableOrderingComposer,
      $$CachedEntitiesTableAnnotationComposer,
      $$CachedEntitiesTableCreateCompanionBuilder,
      $$CachedEntitiesTableUpdateCompanionBuilder,
      (
        CachedEntity,
        BaseReferences<_$AppDatabase, $CachedEntitiesTable, CachedEntity>,
      ),
      CachedEntity,
      PrefetchHooks Function()
    >;
typedef $$SyncCursorsTableCreateCompanionBuilder =
    SyncCursorsCompanion Function({
      required String key,
      required int groupId,
      required String value,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$SyncCursorsTableUpdateCompanionBuilder =
    SyncCursorsCompanion Function({
      Value<String> key,
      Value<int> groupId,
      Value<String> value,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$SyncCursorsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncCursorsTable> {
  $$SyncCursorsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncCursorsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncCursorsTable> {
  $$SyncCursorsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncCursorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncCursorsTable> {
  $$SyncCursorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<int> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SyncCursorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncCursorsTable,
          SyncCursor,
          $$SyncCursorsTableFilterComposer,
          $$SyncCursorsTableOrderingComposer,
          $$SyncCursorsTableAnnotationComposer,
          $$SyncCursorsTableCreateCompanionBuilder,
          $$SyncCursorsTableUpdateCompanionBuilder,
          (
            SyncCursor,
            BaseReferences<_$AppDatabase, $SyncCursorsTable, SyncCursor>,
          ),
          SyncCursor,
          PrefetchHooks Function()
        > {
  $$SyncCursorsTableTableManager(_$AppDatabase db, $SyncCursorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncCursorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncCursorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncCursorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<int> groupId = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncCursorsCompanion(
                key: key,
                groupId: groupId,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required int groupId,
                required String value,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SyncCursorsCompanion.insert(
                key: key,
                groupId: groupId,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncCursorsTable, SyncCursor>(table),
                  BaseReferences<_$AppDatabase, $SyncCursorsTable, SyncCursor>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncCursorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncCursorsTable,
      SyncCursor,
      $$SyncCursorsTableFilterComposer,
      $$SyncCursorsTableOrderingComposer,
      $$SyncCursorsTableAnnotationComposer,
      $$SyncCursorsTableCreateCompanionBuilder,
      $$SyncCursorsTableUpdateCompanionBuilder,
      (
        SyncCursor,
        BaseReferences<_$AppDatabase, $SyncCursorsTable, SyncCursor>,
      ),
      SyncCursor,
      PrefetchHooks Function()
    >;
typedef $$OutboxEntriesTableCreateCompanionBuilder =
    OutboxEntriesCompanion Function({
      required String id,
      required int groupId,
      required String entityType,
      required String operation,
      required String payloadJson,
      Value<int> attempts,
      required int createdAt,
      Value<String?> idempotencyKey,
      Value<String?> sessionId,
      Value<String> status,
      Value<int?> baselineUpdatedAt,
      Value<int> baselineDeleted,
      Value<int?> baselineVersion,
      Value<int> rowid,
    });
typedef $$OutboxEntriesTableUpdateCompanionBuilder =
    OutboxEntriesCompanion Function({
      Value<String> id,
      Value<int> groupId,
      Value<String> entityType,
      Value<String> operation,
      Value<String> payloadJson,
      Value<int> attempts,
      Value<int> createdAt,
      Value<String?> idempotencyKey,
      Value<String?> sessionId,
      Value<String> status,
      Value<int?> baselineUpdatedAt,
      Value<int> baselineDeleted,
      Value<int?> baselineVersion,
      Value<int> rowid,
    });

class $$OutboxEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $OutboxEntriesTable> {
  $$OutboxEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baselineUpdatedAt => $composableBuilder(
    column: $table.baselineUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baselineDeleted => $composableBuilder(
    column: $table.baselineDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baselineVersion => $composableBuilder(
    column: $table.baselineVersion,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutboxEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $OutboxEntriesTable> {
  $$OutboxEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baselineUpdatedAt => $composableBuilder(
    column: $table.baselineUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baselineDeleted => $composableBuilder(
    column: $table.baselineDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baselineVersion => $composableBuilder(
    column: $table.baselineVersion,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutboxEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutboxEntriesTable> {
  $$OutboxEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get baselineUpdatedAt => $composableBuilder(
    column: $table.baselineUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baselineDeleted => $composableBuilder(
    column: $table.baselineDeleted,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baselineVersion => $composableBuilder(
    column: $table.baselineVersion,
    builder: (column) => column,
  );
}

class $$OutboxEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutboxEntriesTable,
          OutboxEntry,
          $$OutboxEntriesTableFilterComposer,
          $$OutboxEntriesTableOrderingComposer,
          $$OutboxEntriesTableAnnotationComposer,
          $$OutboxEntriesTableCreateCompanionBuilder,
          $$OutboxEntriesTableUpdateCompanionBuilder,
          (
            OutboxEntry,
            BaseReferences<_$AppDatabase, $OutboxEntriesTable, OutboxEntry>,
          ),
          OutboxEntry,
          PrefetchHooks Function()
        > {
  $$OutboxEntriesTableTableManager(_$AppDatabase db, $OutboxEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> groupId = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<String?> idempotencyKey = const Value.absent(),
                Value<String?> sessionId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> baselineUpdatedAt = const Value.absent(),
                Value<int> baselineDeleted = const Value.absent(),
                Value<int?> baselineVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxEntriesCompanion(
                id: id,
                groupId: groupId,
                entityType: entityType,
                operation: operation,
                payloadJson: payloadJson,
                attempts: attempts,
                createdAt: createdAt,
                idempotencyKey: idempotencyKey,
                sessionId: sessionId,
                status: status,
                baselineUpdatedAt: baselineUpdatedAt,
                baselineDeleted: baselineDeleted,
                baselineVersion: baselineVersion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int groupId,
                required String entityType,
                required String operation,
                required String payloadJson,
                Value<int> attempts = const Value.absent(),
                required int createdAt,
                Value<String?> idempotencyKey = const Value.absent(),
                Value<String?> sessionId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> baselineUpdatedAt = const Value.absent(),
                Value<int> baselineDeleted = const Value.absent(),
                Value<int?> baselineVersion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxEntriesCompanion.insert(
                id: id,
                groupId: groupId,
                entityType: entityType,
                operation: operation,
                payloadJson: payloadJson,
                attempts: attempts,
                createdAt: createdAt,
                idempotencyKey: idempotencyKey,
                sessionId: sessionId,
                status: status,
                baselineUpdatedAt: baselineUpdatedAt,
                baselineDeleted: baselineDeleted,
                baselineVersion: baselineVersion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OutboxEntriesTable, OutboxEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $OutboxEntriesTable,
                    OutboxEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutboxEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutboxEntriesTable,
      OutboxEntry,
      $$OutboxEntriesTableFilterComposer,
      $$OutboxEntriesTableOrderingComposer,
      $$OutboxEntriesTableAnnotationComposer,
      $$OutboxEntriesTableCreateCompanionBuilder,
      $$OutboxEntriesTableUpdateCompanionBuilder,
      (
        OutboxEntry,
        BaseReferences<_$AppDatabase, $OutboxEntriesTable, OutboxEntry>,
      ),
      OutboxEntry,
      PrefetchHooks Function()
    >;
typedef $$ConflictRecordsTableCreateCompanionBuilder =
    ConflictRecordsCompanion Function({
      required String id,
      required int groupId,
      required String entityType,
      required String entityId,
      required String kind,
      required String winner,
      Value<String?> localSnapshotJson,
      Value<String?> serverSnapshotJson,
      Value<String?> resolvedSnapshotJson,
      required int resolvedAt,
      Value<String?> outboxOpId,
      Value<String?> outboxIdempotencyKey,
      Value<int?> reviewedAt,
      Value<int> rowid,
    });
typedef $$ConflictRecordsTableUpdateCompanionBuilder =
    ConflictRecordsCompanion Function({
      Value<String> id,
      Value<int> groupId,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> kind,
      Value<String> winner,
      Value<String?> localSnapshotJson,
      Value<String?> serverSnapshotJson,
      Value<String?> resolvedSnapshotJson,
      Value<int> resolvedAt,
      Value<String?> outboxOpId,
      Value<String?> outboxIdempotencyKey,
      Value<int?> reviewedAt,
      Value<int> rowid,
    });

class $$ConflictRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ConflictRecordsTable> {
  $$ConflictRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get winner => $composableBuilder(
    column: $table.winner,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localSnapshotJson => $composableBuilder(
    column: $table.localSnapshotJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serverSnapshotJson => $composableBuilder(
    column: $table.serverSnapshotJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resolvedSnapshotJson => $composableBuilder(
    column: $table.resolvedSnapshotJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outboxOpId => $composableBuilder(
    column: $table.outboxOpId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outboxIdempotencyKey => $composableBuilder(
    column: $table.outboxIdempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConflictRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConflictRecordsTable> {
  $$ConflictRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get winner => $composableBuilder(
    column: $table.winner,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localSnapshotJson => $composableBuilder(
    column: $table.localSnapshotJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serverSnapshotJson => $composableBuilder(
    column: $table.serverSnapshotJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resolvedSnapshotJson => $composableBuilder(
    column: $table.resolvedSnapshotJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outboxOpId => $composableBuilder(
    column: $table.outboxOpId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outboxIdempotencyKey => $composableBuilder(
    column: $table.outboxIdempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConflictRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConflictRecordsTable> {
  $$ConflictRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get winner =>
      $composableBuilder(column: $table.winner, builder: (column) => column);

  GeneratedColumn<String> get localSnapshotJson => $composableBuilder(
    column: $table.localSnapshotJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serverSnapshotJson => $composableBuilder(
    column: $table.serverSnapshotJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resolvedSnapshotJson => $composableBuilder(
    column: $table.resolvedSnapshotJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get resolvedAt => $composableBuilder(
    column: $table.resolvedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get outboxOpId => $composableBuilder(
    column: $table.outboxOpId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get outboxIdempotencyKey => $composableBuilder(
    column: $table.outboxIdempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => column,
  );
}

class $$ConflictRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConflictRecordsTable,
          ConflictRecord,
          $$ConflictRecordsTableFilterComposer,
          $$ConflictRecordsTableOrderingComposer,
          $$ConflictRecordsTableAnnotationComposer,
          $$ConflictRecordsTableCreateCompanionBuilder,
          $$ConflictRecordsTableUpdateCompanionBuilder,
          (
            ConflictRecord,
            BaseReferences<
              _$AppDatabase,
              $ConflictRecordsTable,
              ConflictRecord
            >,
          ),
          ConflictRecord,
          PrefetchHooks Function()
        > {
  $$ConflictRecordsTableTableManager(
    _$AppDatabase db,
    $ConflictRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConflictRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConflictRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConflictRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> groupId = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> winner = const Value.absent(),
                Value<String?> localSnapshotJson = const Value.absent(),
                Value<String?> serverSnapshotJson = const Value.absent(),
                Value<String?> resolvedSnapshotJson = const Value.absent(),
                Value<int> resolvedAt = const Value.absent(),
                Value<String?> outboxOpId = const Value.absent(),
                Value<String?> outboxIdempotencyKey = const Value.absent(),
                Value<int?> reviewedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConflictRecordsCompanion(
                id: id,
                groupId: groupId,
                entityType: entityType,
                entityId: entityId,
                kind: kind,
                winner: winner,
                localSnapshotJson: localSnapshotJson,
                serverSnapshotJson: serverSnapshotJson,
                resolvedSnapshotJson: resolvedSnapshotJson,
                resolvedAt: resolvedAt,
                outboxOpId: outboxOpId,
                outboxIdempotencyKey: outboxIdempotencyKey,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int groupId,
                required String entityType,
                required String entityId,
                required String kind,
                required String winner,
                Value<String?> localSnapshotJson = const Value.absent(),
                Value<String?> serverSnapshotJson = const Value.absent(),
                Value<String?> resolvedSnapshotJson = const Value.absent(),
                required int resolvedAt,
                Value<String?> outboxOpId = const Value.absent(),
                Value<String?> outboxIdempotencyKey = const Value.absent(),
                Value<int?> reviewedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ConflictRecordsCompanion.insert(
                id: id,
                groupId: groupId,
                entityType: entityType,
                entityId: entityId,
                kind: kind,
                winner: winner,
                localSnapshotJson: localSnapshotJson,
                serverSnapshotJson: serverSnapshotJson,
                resolvedSnapshotJson: resolvedSnapshotJson,
                resolvedAt: resolvedAt,
                outboxOpId: outboxOpId,
                outboxIdempotencyKey: outboxIdempotencyKey,
                reviewedAt: reviewedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConflictRecordsTable, ConflictRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ConflictRecordsTable,
                    ConflictRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConflictRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConflictRecordsTable,
      ConflictRecord,
      $$ConflictRecordsTableFilterComposer,
      $$ConflictRecordsTableOrderingComposer,
      $$ConflictRecordsTableAnnotationComposer,
      $$ConflictRecordsTableCreateCompanionBuilder,
      $$ConflictRecordsTableUpdateCompanionBuilder,
      (
        ConflictRecord,
        BaseReferences<_$AppDatabase, $ConflictRecordsTable, ConflictRecord>,
      ),
      ConflictRecord,
      PrefetchHooks Function()
    >;
typedef $$AttachmentUploadEntriesTableCreateCompanionBuilder =
    AttachmentUploadEntriesCompanion Function({
      required String uploadId,
      required int groupId,
      Value<String?> sessionId,
      required String localFilePath,
      required String targetEntityType,
      required String targetEntityId,
      required int byteSize,
      Value<int> uploadedOffset,
      Value<String> completedChunksJson,
      Value<int> retryCount,
      Value<String> status,
      Value<int?> nextAttemptAt,
      Value<String?> lastError,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$AttachmentUploadEntriesTableUpdateCompanionBuilder =
    AttachmentUploadEntriesCompanion Function({
      Value<String> uploadId,
      Value<int> groupId,
      Value<String?> sessionId,
      Value<String> localFilePath,
      Value<String> targetEntityType,
      Value<String> targetEntityId,
      Value<int> byteSize,
      Value<int> uploadedOffset,
      Value<String> completedChunksJson,
      Value<int> retryCount,
      Value<String> status,
      Value<int?> nextAttemptAt,
      Value<String?> lastError,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

class $$AttachmentUploadEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $AttachmentUploadEntriesTable> {
  $$AttachmentUploadEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uploadId => $composableBuilder(
    column: $table.uploadId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetEntityType => $composableBuilder(
    column: $table.targetEntityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetEntityId => $composableBuilder(
    column: $table.targetEntityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get byteSize => $composableBuilder(
    column: $table.byteSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get uploadedOffset => $composableBuilder(
    column: $table.uploadedOffset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get completedChunksJson => $composableBuilder(
    column: $table.completedChunksJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AttachmentUploadEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $AttachmentUploadEntriesTable> {
  $$AttachmentUploadEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uploadId => $composableBuilder(
    column: $table.uploadId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get groupId => $composableBuilder(
    column: $table.groupId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sessionId => $composableBuilder(
    column: $table.sessionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetEntityType => $composableBuilder(
    column: $table.targetEntityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetEntityId => $composableBuilder(
    column: $table.targetEntityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get byteSize => $composableBuilder(
    column: $table.byteSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get uploadedOffset => $composableBuilder(
    column: $table.uploadedOffset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completedChunksJson => $composableBuilder(
    column: $table.completedChunksJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AttachmentUploadEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttachmentUploadEntriesTable> {
  $$AttachmentUploadEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uploadId =>
      $composableBuilder(column: $table.uploadId, builder: (column) => column);

  GeneratedColumn<int> get groupId =>
      $composableBuilder(column: $table.groupId, builder: (column) => column);

  GeneratedColumn<String> get sessionId =>
      $composableBuilder(column: $table.sessionId, builder: (column) => column);

  GeneratedColumn<String> get localFilePath => $composableBuilder(
    column: $table.localFilePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetEntityType => $composableBuilder(
    column: $table.targetEntityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetEntityId => $composableBuilder(
    column: $table.targetEntityId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get byteSize =>
      $composableBuilder(column: $table.byteSize, builder: (column) => column);

  GeneratedColumn<int> get uploadedOffset => $composableBuilder(
    column: $table.uploadedOffset,
    builder: (column) => column,
  );

  GeneratedColumn<String> get completedChunksJson => $composableBuilder(
    column: $table.completedChunksJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AttachmentUploadEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttachmentUploadEntriesTable,
          AttachmentUploadEntry,
          $$AttachmentUploadEntriesTableFilterComposer,
          $$AttachmentUploadEntriesTableOrderingComposer,
          $$AttachmentUploadEntriesTableAnnotationComposer,
          $$AttachmentUploadEntriesTableCreateCompanionBuilder,
          $$AttachmentUploadEntriesTableUpdateCompanionBuilder,
          (
            AttachmentUploadEntry,
            BaseReferences<
              _$AppDatabase,
              $AttachmentUploadEntriesTable,
              AttachmentUploadEntry
            >,
          ),
          AttachmentUploadEntry,
          PrefetchHooks Function()
        > {
  $$AttachmentUploadEntriesTableTableManager(
    _$AppDatabase db,
    $AttachmentUploadEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttachmentUploadEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AttachmentUploadEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AttachmentUploadEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> uploadId = const Value.absent(),
                Value<int> groupId = const Value.absent(),
                Value<String?> sessionId = const Value.absent(),
                Value<String> localFilePath = const Value.absent(),
                Value<String> targetEntityType = const Value.absent(),
                Value<String> targetEntityId = const Value.absent(),
                Value<int> byteSize = const Value.absent(),
                Value<int> uploadedOffset = const Value.absent(),
                Value<String> completedChunksJson = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> nextAttemptAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttachmentUploadEntriesCompanion(
                uploadId: uploadId,
                groupId: groupId,
                sessionId: sessionId,
                localFilePath: localFilePath,
                targetEntityType: targetEntityType,
                targetEntityId: targetEntityId,
                byteSize: byteSize,
                uploadedOffset: uploadedOffset,
                completedChunksJson: completedChunksJson,
                retryCount: retryCount,
                status: status,
                nextAttemptAt: nextAttemptAt,
                lastError: lastError,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uploadId,
                required int groupId,
                Value<String?> sessionId = const Value.absent(),
                required String localFilePath,
                required String targetEntityType,
                required String targetEntityId,
                required int byteSize,
                Value<int> uploadedOffset = const Value.absent(),
                Value<String> completedChunksJson = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> nextAttemptAt = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AttachmentUploadEntriesCompanion.insert(
                uploadId: uploadId,
                groupId: groupId,
                sessionId: sessionId,
                localFilePath: localFilePath,
                targetEntityType: targetEntityType,
                targetEntityId: targetEntityId,
                byteSize: byteSize,
                uploadedOffset: uploadedOffset,
                completedChunksJson: completedChunksJson,
                retryCount: retryCount,
                status: status,
                nextAttemptAt: nextAttemptAt,
                lastError: lastError,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AttachmentUploadEntriesTable,
                    AttachmentUploadEntry
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AttachmentUploadEntriesTable,
                    AttachmentUploadEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AttachmentUploadEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttachmentUploadEntriesTable,
      AttachmentUploadEntry,
      $$AttachmentUploadEntriesTableFilterComposer,
      $$AttachmentUploadEntriesTableOrderingComposer,
      $$AttachmentUploadEntriesTableAnnotationComposer,
      $$AttachmentUploadEntriesTableCreateCompanionBuilder,
      $$AttachmentUploadEntriesTableUpdateCompanionBuilder,
      (
        AttachmentUploadEntry,
        BaseReferences<
          _$AppDatabase,
          $AttachmentUploadEntriesTable,
          AttachmentUploadEntry
        >,
      ),
      AttachmentUploadEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CachedEntitiesTableTableManager get cachedEntities =>
      $$CachedEntitiesTableTableManager(_db, _db.cachedEntities);
  $$SyncCursorsTableTableManager get syncCursors =>
      $$SyncCursorsTableTableManager(_db, _db.syncCursors);
  $$OutboxEntriesTableTableManager get outboxEntries =>
      $$OutboxEntriesTableTableManager(_db, _db.outboxEntries);
  $$ConflictRecordsTableTableManager get conflictRecords =>
      $$ConflictRecordsTableTableManager(_db, _db.conflictRecords);
  $$AttachmentUploadEntriesTableTableManager get attachmentUploadEntries =>
      $$AttachmentUploadEntriesTableTableManager(
        _db,
        _db.attachmentUploadEntries,
      );
}
