// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'awaken_database.dart';

// ignore_for_file: type=lint
class $LocalSettingsTable extends LocalSettings
    with TableInfo<$LocalSettingsTable, LocalSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalSetting> instance, {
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
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  LocalSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $LocalSettingsTable createAlias(String alias) {
    return $LocalSettingsTable(attachedDatabase, alias);
  }
}

class LocalSetting extends DataClass implements Insertable<LocalSetting> {
  final String key;
  final String value;
  const LocalSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  LocalSettingsCompanion toCompanion(bool nullToAbsent) {
    return LocalSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory LocalSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  LocalSetting copyWith({String? key, String? value}) =>
      LocalSetting(key: key ?? this.key, value: value ?? this.value);
  LocalSetting copyWithCompanion(LocalSettingsCompanion data) {
    return LocalSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class LocalSettingsCompanion extends UpdateCompanion<LocalSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const LocalSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<LocalSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return LocalSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChangeEntriesTable extends ChangeEntries
    with TableInfo<$ChangeEntriesTable, ChangeEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChangeEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _sequenceMeta = const VerificationMeta(
    'sequence',
  );
  @override
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
    'sequence',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _moduleIdMeta = const VerificationMeta(
    'moduleId',
  );
  @override
  late final GeneratedColumn<String> moduleId = GeneratedColumn<String>(
    'module_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<String> recordId = GeneratedColumn<String>(
    'record_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentsJsonMeta = const VerificationMeta(
    'parentsJson',
  );
  @override
  late final GeneratedColumn<String> parentsJson = GeneratedColumn<String>(
    'parents_json',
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
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _payloadVersionMeta = const VerificationMeta(
    'payloadVersion',
  );
  @override
  late final GeneratedColumn<int> payloadVersion = GeneratedColumn<int>(
    'payload_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    sequence,
    eventId,
    deviceId,
    moduleId,
    entityType,
    recordId,
    parentsJson,
    payloadJson,
    deleted,
    payloadVersion,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'change_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChangeEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sequence')) {
      context.handle(
        _sequenceMeta,
        sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta),
      );
    }
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('module_id')) {
      context.handle(
        _moduleIdMeta,
        moduleId.isAcceptableOrUnknown(data['module_id']!, _moduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('parents_json')) {
      context.handle(
        _parentsJsonMeta,
        parentsJson.isAcceptableOrUnknown(
          data['parents_json']!,
          _parentsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_parentsJsonMeta);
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
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('payload_version')) {
      context.handle(
        _payloadVersionMeta,
        payloadVersion.isAcceptableOrUnknown(
          data['payload_version']!,
          _payloadVersionMeta,
        ),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {sequence};
  @override
  ChangeEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChangeEntry(
      sequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence'],
      )!,
      eventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      moduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_id'],
      )!,
      parentsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parents_json'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      payloadVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payload_version'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $ChangeEntriesTable createAlias(String alias) {
    return $ChangeEntriesTable(attachedDatabase, alias);
  }
}

class ChangeEntry extends DataClass implements Insertable<ChangeEntry> {
  final int sequence;
  final String eventId;
  final String deviceId;
  final String moduleId;
  final String entityType;
  final String recordId;
  final String parentsJson;
  final String payloadJson;
  final bool deleted;
  final int payloadVersion;
  final int createdAtUtc;
  const ChangeEntry({
    required this.sequence,
    required this.eventId,
    required this.deviceId,
    required this.moduleId,
    required this.entityType,
    required this.recordId,
    required this.parentsJson,
    required this.payloadJson,
    required this.deleted,
    required this.payloadVersion,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sequence'] = Variable<int>(sequence);
    map['event_id'] = Variable<String>(eventId);
    map['device_id'] = Variable<String>(deviceId);
    map['module_id'] = Variable<String>(moduleId);
    map['entity_type'] = Variable<String>(entityType);
    map['record_id'] = Variable<String>(recordId);
    map['parents_json'] = Variable<String>(parentsJson);
    map['payload_json'] = Variable<String>(payloadJson);
    map['deleted'] = Variable<bool>(deleted);
    map['payload_version'] = Variable<int>(payloadVersion);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    return map;
  }

  ChangeEntriesCompanion toCompanion(bool nullToAbsent) {
    return ChangeEntriesCompanion(
      sequence: Value(sequence),
      eventId: Value(eventId),
      deviceId: Value(deviceId),
      moduleId: Value(moduleId),
      entityType: Value(entityType),
      recordId: Value(recordId),
      parentsJson: Value(parentsJson),
      payloadJson: Value(payloadJson),
      deleted: Value(deleted),
      payloadVersion: Value(payloadVersion),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory ChangeEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChangeEntry(
      sequence: serializer.fromJson<int>(json['sequence']),
      eventId: serializer.fromJson<String>(json['eventId']),
      deviceId: serializer.fromJson<String>(json['deviceId']),
      moduleId: serializer.fromJson<String>(json['moduleId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      recordId: serializer.fromJson<String>(json['recordId']),
      parentsJson: serializer.fromJson<String>(json['parentsJson']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      payloadVersion: serializer.fromJson<int>(json['payloadVersion']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'sequence': serializer.toJson<int>(sequence),
      'eventId': serializer.toJson<String>(eventId),
      'deviceId': serializer.toJson<String>(deviceId),
      'moduleId': serializer.toJson<String>(moduleId),
      'entityType': serializer.toJson<String>(entityType),
      'recordId': serializer.toJson<String>(recordId),
      'parentsJson': serializer.toJson<String>(parentsJson),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'deleted': serializer.toJson<bool>(deleted),
      'payloadVersion': serializer.toJson<int>(payloadVersion),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
    };
  }

  ChangeEntry copyWith({
    int? sequence,
    String? eventId,
    String? deviceId,
    String? moduleId,
    String? entityType,
    String? recordId,
    String? parentsJson,
    String? payloadJson,
    bool? deleted,
    int? payloadVersion,
    int? createdAtUtc,
  }) => ChangeEntry(
    sequence: sequence ?? this.sequence,
    eventId: eventId ?? this.eventId,
    deviceId: deviceId ?? this.deviceId,
    moduleId: moduleId ?? this.moduleId,
    entityType: entityType ?? this.entityType,
    recordId: recordId ?? this.recordId,
    parentsJson: parentsJson ?? this.parentsJson,
    payloadJson: payloadJson ?? this.payloadJson,
    deleted: deleted ?? this.deleted,
    payloadVersion: payloadVersion ?? this.payloadVersion,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  ChangeEntry copyWithCompanion(ChangeEntriesCompanion data) {
    return ChangeEntry(
      sequence: data.sequence.present ? data.sequence.value : this.sequence,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      moduleId: data.moduleId.present ? data.moduleId.value : this.moduleId,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      parentsJson: data.parentsJson.present
          ? data.parentsJson.value
          : this.parentsJson,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      payloadVersion: data.payloadVersion.present
          ? data.payloadVersion.value
          : this.payloadVersion,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChangeEntry(')
          ..write('sequence: $sequence, ')
          ..write('eventId: $eventId, ')
          ..write('deviceId: $deviceId, ')
          ..write('moduleId: $moduleId, ')
          ..write('entityType: $entityType, ')
          ..write('recordId: $recordId, ')
          ..write('parentsJson: $parentsJson, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('deleted: $deleted, ')
          ..write('payloadVersion: $payloadVersion, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    sequence,
    eventId,
    deviceId,
    moduleId,
    entityType,
    recordId,
    parentsJson,
    payloadJson,
    deleted,
    payloadVersion,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChangeEntry &&
          other.sequence == this.sequence &&
          other.eventId == this.eventId &&
          other.deviceId == this.deviceId &&
          other.moduleId == this.moduleId &&
          other.entityType == this.entityType &&
          other.recordId == this.recordId &&
          other.parentsJson == this.parentsJson &&
          other.payloadJson == this.payloadJson &&
          other.deleted == this.deleted &&
          other.payloadVersion == this.payloadVersion &&
          other.createdAtUtc == this.createdAtUtc);
}

class ChangeEntriesCompanion extends UpdateCompanion<ChangeEntry> {
  final Value<int> sequence;
  final Value<String> eventId;
  final Value<String> deviceId;
  final Value<String> moduleId;
  final Value<String> entityType;
  final Value<String> recordId;
  final Value<String> parentsJson;
  final Value<String> payloadJson;
  final Value<bool> deleted;
  final Value<int> payloadVersion;
  final Value<int> createdAtUtc;
  const ChangeEntriesCompanion({
    this.sequence = const Value.absent(),
    this.eventId = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.moduleId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.recordId = const Value.absent(),
    this.parentsJson = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.deleted = const Value.absent(),
    this.payloadVersion = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
  });
  ChangeEntriesCompanion.insert({
    this.sequence = const Value.absent(),
    required String eventId,
    required String deviceId,
    required String moduleId,
    required String entityType,
    required String recordId,
    required String parentsJson,
    required String payloadJson,
    this.deleted = const Value.absent(),
    this.payloadVersion = const Value.absent(),
    required int createdAtUtc,
  }) : eventId = Value(eventId),
       deviceId = Value(deviceId),
       moduleId = Value(moduleId),
       entityType = Value(entityType),
       recordId = Value(recordId),
       parentsJson = Value(parentsJson),
       payloadJson = Value(payloadJson),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<ChangeEntry> custom({
    Expression<int>? sequence,
    Expression<String>? eventId,
    Expression<String>? deviceId,
    Expression<String>? moduleId,
    Expression<String>? entityType,
    Expression<String>? recordId,
    Expression<String>? parentsJson,
    Expression<String>? payloadJson,
    Expression<bool>? deleted,
    Expression<int>? payloadVersion,
    Expression<int>? createdAtUtc,
  }) {
    return RawValuesInsertable({
      if (sequence != null) 'sequence': sequence,
      if (eventId != null) 'event_id': eventId,
      if (deviceId != null) 'device_id': deviceId,
      if (moduleId != null) 'module_id': moduleId,
      if (entityType != null) 'entity_type': entityType,
      if (recordId != null) 'record_id': recordId,
      if (parentsJson != null) 'parents_json': parentsJson,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (deleted != null) 'deleted': deleted,
      if (payloadVersion != null) 'payload_version': payloadVersion,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
    });
  }

  ChangeEntriesCompanion copyWith({
    Value<int>? sequence,
    Value<String>? eventId,
    Value<String>? deviceId,
    Value<String>? moduleId,
    Value<String>? entityType,
    Value<String>? recordId,
    Value<String>? parentsJson,
    Value<String>? payloadJson,
    Value<bool>? deleted,
    Value<int>? payloadVersion,
    Value<int>? createdAtUtc,
  }) {
    return ChangeEntriesCompanion(
      sequence: sequence ?? this.sequence,
      eventId: eventId ?? this.eventId,
      deviceId: deviceId ?? this.deviceId,
      moduleId: moduleId ?? this.moduleId,
      entityType: entityType ?? this.entityType,
      recordId: recordId ?? this.recordId,
      parentsJson: parentsJson ?? this.parentsJson,
      payloadJson: payloadJson ?? this.payloadJson,
      deleted: deleted ?? this.deleted,
      payloadVersion: payloadVersion ?? this.payloadVersion,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (moduleId.present) {
      map['module_id'] = Variable<String>(moduleId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<String>(recordId.value);
    }
    if (parentsJson.present) {
      map['parents_json'] = Variable<String>(parentsJson.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (payloadVersion.present) {
      map['payload_version'] = Variable<int>(payloadVersion.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChangeEntriesCompanion(')
          ..write('sequence: $sequence, ')
          ..write('eventId: $eventId, ')
          ..write('deviceId: $deviceId, ')
          ..write('moduleId: $moduleId, ')
          ..write('entityType: $entityType, ')
          ..write('recordId: $recordId, ')
          ..write('parentsJson: $parentsJson, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('deleted: $deleted, ')
          ..write('payloadVersion: $payloadVersion, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }
}

class $RecordHeadsTable extends RecordHeads
    with TableInfo<$RecordHeadsTable, RecordHead> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecordHeadsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _moduleIdMeta = const VerificationMeta(
    'moduleId',
  );
  @override
  late final GeneratedColumn<String> moduleId = GeneratedColumn<String>(
    'module_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<String> recordId = GeneratedColumn<String>(
    'record_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES change_entries (event_id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    moduleId,
    entityType,
    recordId,
    eventId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'record_heads';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecordHead> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('module_id')) {
      context.handle(
        _moduleIdMeta,
        moduleId.isAcceptableOrUnknown(data['module_id']!, _moduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {
    moduleId,
    entityType,
    recordId,
    eventId,
  };
  @override
  RecordHead map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecordHead(
      moduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_id'],
      )!,
      eventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_id'],
      )!,
    );
  }

  @override
  $RecordHeadsTable createAlias(String alias) {
    return $RecordHeadsTable(attachedDatabase, alias);
  }
}

class RecordHead extends DataClass implements Insertable<RecordHead> {
  final String moduleId;
  final String entityType;
  final String recordId;
  final String eventId;
  const RecordHead({
    required this.moduleId,
    required this.entityType,
    required this.recordId,
    required this.eventId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['module_id'] = Variable<String>(moduleId);
    map['entity_type'] = Variable<String>(entityType);
    map['record_id'] = Variable<String>(recordId);
    map['event_id'] = Variable<String>(eventId);
    return map;
  }

  RecordHeadsCompanion toCompanion(bool nullToAbsent) {
    return RecordHeadsCompanion(
      moduleId: Value(moduleId),
      entityType: Value(entityType),
      recordId: Value(recordId),
      eventId: Value(eventId),
    );
  }

  factory RecordHead.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecordHead(
      moduleId: serializer.fromJson<String>(json['moduleId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      recordId: serializer.fromJson<String>(json['recordId']),
      eventId: serializer.fromJson<String>(json['eventId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'moduleId': serializer.toJson<String>(moduleId),
      'entityType': serializer.toJson<String>(entityType),
      'recordId': serializer.toJson<String>(recordId),
      'eventId': serializer.toJson<String>(eventId),
    };
  }

  RecordHead copyWith({
    String? moduleId,
    String? entityType,
    String? recordId,
    String? eventId,
  }) => RecordHead(
    moduleId: moduleId ?? this.moduleId,
    entityType: entityType ?? this.entityType,
    recordId: recordId ?? this.recordId,
    eventId: eventId ?? this.eventId,
  );
  RecordHead copyWithCompanion(RecordHeadsCompanion data) {
    return RecordHead(
      moduleId: data.moduleId.present ? data.moduleId.value : this.moduleId,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecordHead(')
          ..write('moduleId: $moduleId, ')
          ..write('entityType: $entityType, ')
          ..write('recordId: $recordId, ')
          ..write('eventId: $eventId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(moduleId, entityType, recordId, eventId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecordHead &&
          other.moduleId == this.moduleId &&
          other.entityType == this.entityType &&
          other.recordId == this.recordId &&
          other.eventId == this.eventId);
}

class RecordHeadsCompanion extends UpdateCompanion<RecordHead> {
  final Value<String> moduleId;
  final Value<String> entityType;
  final Value<String> recordId;
  final Value<String> eventId;
  final Value<int> rowid;
  const RecordHeadsCompanion({
    this.moduleId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.recordId = const Value.absent(),
    this.eventId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecordHeadsCompanion.insert({
    required String moduleId,
    required String entityType,
    required String recordId,
    required String eventId,
    this.rowid = const Value.absent(),
  }) : moduleId = Value(moduleId),
       entityType = Value(entityType),
       recordId = Value(recordId),
       eventId = Value(eventId);
  static Insertable<RecordHead> custom({
    Expression<String>? moduleId,
    Expression<String>? entityType,
    Expression<String>? recordId,
    Expression<String>? eventId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (moduleId != null) 'module_id': moduleId,
      if (entityType != null) 'entity_type': entityType,
      if (recordId != null) 'record_id': recordId,
      if (eventId != null) 'event_id': eventId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecordHeadsCompanion copyWith({
    Value<String>? moduleId,
    Value<String>? entityType,
    Value<String>? recordId,
    Value<String>? eventId,
    Value<int>? rowid,
  }) {
    return RecordHeadsCompanion(
      moduleId: moduleId ?? this.moduleId,
      entityType: entityType ?? this.entityType,
      recordId: recordId ?? this.recordId,
      eventId: eventId ?? this.eventId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (moduleId.present) {
      map['module_id'] = Variable<String>(moduleId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<String>(recordId.value);
    }
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecordHeadsCompanion(')
          ..write('moduleId: $moduleId, ')
          ..write('entityType: $entityType, ')
          ..write('recordId: $recordId, ')
          ..write('eventId: $eventId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrustedDevicesTable extends TrustedDevices
    with TableInfo<$TrustedDevicesTable, TrustedDevice> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrustedDevicesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _platformMeta = const VerificationMeta(
    'platform',
  );
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
    'platform',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pairedAtUtcMeta = const VerificationMeta(
    'pairedAtUtc',
  );
  @override
  late final GeneratedColumn<int> pairedAtUtc = GeneratedColumn<int>(
    'paired_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSeenUtcMeta = const VerificationMeta(
    'lastSeenUtc',
  );
  @override
  late final GeneratedColumn<int> lastSeenUtc = GeneratedColumn<int>(
    'last_seen_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _revokedMeta = const VerificationMeta(
    'revoked',
  );
  @override
  late final GeneratedColumn<bool> revoked = GeneratedColumn<bool>(
    'revoked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("revoked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    deviceId,
    name,
    platform,
    pairedAtUtc,
    lastSeenUtc,
    revoked,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trusted_devices';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrustedDevice> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('platform')) {
      context.handle(
        _platformMeta,
        platform.isAcceptableOrUnknown(data['platform']!, _platformMeta),
      );
    } else if (isInserting) {
      context.missing(_platformMeta);
    }
    if (data.containsKey('paired_at_utc')) {
      context.handle(
        _pairedAtUtcMeta,
        pairedAtUtc.isAcceptableOrUnknown(
          data['paired_at_utc']!,
          _pairedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pairedAtUtcMeta);
    }
    if (data.containsKey('last_seen_utc')) {
      context.handle(
        _lastSeenUtcMeta,
        lastSeenUtc.isAcceptableOrUnknown(
          data['last_seen_utc']!,
          _lastSeenUtcMeta,
        ),
      );
    }
    if (data.containsKey('revoked')) {
      context.handle(
        _revokedMeta,
        revoked.isAcceptableOrUnknown(data['revoked']!, _revokedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {deviceId};
  @override
  TrustedDevice map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrustedDevice(
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      platform: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}platform'],
      )!,
      pairedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paired_at_utc'],
      )!,
      lastSeenUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_seen_utc'],
      ),
      revoked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}revoked'],
      )!,
    );
  }

  @override
  $TrustedDevicesTable createAlias(String alias) {
    return $TrustedDevicesTable(attachedDatabase, alias);
  }
}

class TrustedDevice extends DataClass implements Insertable<TrustedDevice> {
  final String deviceId;
  final String name;
  final String platform;
  final int pairedAtUtc;
  final int? lastSeenUtc;
  final bool revoked;
  const TrustedDevice({
    required this.deviceId,
    required this.name,
    required this.platform,
    required this.pairedAtUtc,
    this.lastSeenUtc,
    required this.revoked,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['device_id'] = Variable<String>(deviceId);
    map['name'] = Variable<String>(name);
    map['platform'] = Variable<String>(platform);
    map['paired_at_utc'] = Variable<int>(pairedAtUtc);
    if (!nullToAbsent || lastSeenUtc != null) {
      map['last_seen_utc'] = Variable<int>(lastSeenUtc);
    }
    map['revoked'] = Variable<bool>(revoked);
    return map;
  }

  TrustedDevicesCompanion toCompanion(bool nullToAbsent) {
    return TrustedDevicesCompanion(
      deviceId: Value(deviceId),
      name: Value(name),
      platform: Value(platform),
      pairedAtUtc: Value(pairedAtUtc),
      lastSeenUtc: lastSeenUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSeenUtc),
      revoked: Value(revoked),
    );
  }

  factory TrustedDevice.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrustedDevice(
      deviceId: serializer.fromJson<String>(json['deviceId']),
      name: serializer.fromJson<String>(json['name']),
      platform: serializer.fromJson<String>(json['platform']),
      pairedAtUtc: serializer.fromJson<int>(json['pairedAtUtc']),
      lastSeenUtc: serializer.fromJson<int?>(json['lastSeenUtc']),
      revoked: serializer.fromJson<bool>(json['revoked']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'deviceId': serializer.toJson<String>(deviceId),
      'name': serializer.toJson<String>(name),
      'platform': serializer.toJson<String>(platform),
      'pairedAtUtc': serializer.toJson<int>(pairedAtUtc),
      'lastSeenUtc': serializer.toJson<int?>(lastSeenUtc),
      'revoked': serializer.toJson<bool>(revoked),
    };
  }

  TrustedDevice copyWith({
    String? deviceId,
    String? name,
    String? platform,
    int? pairedAtUtc,
    Value<int?> lastSeenUtc = const Value.absent(),
    bool? revoked,
  }) => TrustedDevice(
    deviceId: deviceId ?? this.deviceId,
    name: name ?? this.name,
    platform: platform ?? this.platform,
    pairedAtUtc: pairedAtUtc ?? this.pairedAtUtc,
    lastSeenUtc: lastSeenUtc.present ? lastSeenUtc.value : this.lastSeenUtc,
    revoked: revoked ?? this.revoked,
  );
  TrustedDevice copyWithCompanion(TrustedDevicesCompanion data) {
    return TrustedDevice(
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      name: data.name.present ? data.name.value : this.name,
      platform: data.platform.present ? data.platform.value : this.platform,
      pairedAtUtc: data.pairedAtUtc.present
          ? data.pairedAtUtc.value
          : this.pairedAtUtc,
      lastSeenUtc: data.lastSeenUtc.present
          ? data.lastSeenUtc.value
          : this.lastSeenUtc,
      revoked: data.revoked.present ? data.revoked.value : this.revoked,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrustedDevice(')
          ..write('deviceId: $deviceId, ')
          ..write('name: $name, ')
          ..write('platform: $platform, ')
          ..write('pairedAtUtc: $pairedAtUtc, ')
          ..write('lastSeenUtc: $lastSeenUtc, ')
          ..write('revoked: $revoked')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(deviceId, name, platform, pairedAtUtc, lastSeenUtc, revoked);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrustedDevice &&
          other.deviceId == this.deviceId &&
          other.name == this.name &&
          other.platform == this.platform &&
          other.pairedAtUtc == this.pairedAtUtc &&
          other.lastSeenUtc == this.lastSeenUtc &&
          other.revoked == this.revoked);
}

class TrustedDevicesCompanion extends UpdateCompanion<TrustedDevice> {
  final Value<String> deviceId;
  final Value<String> name;
  final Value<String> platform;
  final Value<int> pairedAtUtc;
  final Value<int?> lastSeenUtc;
  final Value<bool> revoked;
  final Value<int> rowid;
  const TrustedDevicesCompanion({
    this.deviceId = const Value.absent(),
    this.name = const Value.absent(),
    this.platform = const Value.absent(),
    this.pairedAtUtc = const Value.absent(),
    this.lastSeenUtc = const Value.absent(),
    this.revoked = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrustedDevicesCompanion.insert({
    required String deviceId,
    required String name,
    required String platform,
    required int pairedAtUtc,
    this.lastSeenUtc = const Value.absent(),
    this.revoked = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : deviceId = Value(deviceId),
       name = Value(name),
       platform = Value(platform),
       pairedAtUtc = Value(pairedAtUtc);
  static Insertable<TrustedDevice> custom({
    Expression<String>? deviceId,
    Expression<String>? name,
    Expression<String>? platform,
    Expression<int>? pairedAtUtc,
    Expression<int>? lastSeenUtc,
    Expression<bool>? revoked,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (deviceId != null) 'device_id': deviceId,
      if (name != null) 'name': name,
      if (platform != null) 'platform': platform,
      if (pairedAtUtc != null) 'paired_at_utc': pairedAtUtc,
      if (lastSeenUtc != null) 'last_seen_utc': lastSeenUtc,
      if (revoked != null) 'revoked': revoked,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrustedDevicesCompanion copyWith({
    Value<String>? deviceId,
    Value<String>? name,
    Value<String>? platform,
    Value<int>? pairedAtUtc,
    Value<int?>? lastSeenUtc,
    Value<bool>? revoked,
    Value<int>? rowid,
  }) {
    return TrustedDevicesCompanion(
      deviceId: deviceId ?? this.deviceId,
      name: name ?? this.name,
      platform: platform ?? this.platform,
      pairedAtUtc: pairedAtUtc ?? this.pairedAtUtc,
      lastSeenUtc: lastSeenUtc ?? this.lastSeenUtc,
      revoked: revoked ?? this.revoked,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (pairedAtUtc.present) {
      map['paired_at_utc'] = Variable<int>(pairedAtUtc.value);
    }
    if (lastSeenUtc.present) {
      map['last_seen_utc'] = Variable<int>(lastSeenUtc.value);
    }
    if (revoked.present) {
      map['revoked'] = Variable<bool>(revoked.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrustedDevicesCompanion(')
          ..write('deviceId: $deviceId, ')
          ..write('name: $name, ')
          ..write('platform: $platform, ')
          ..write('pairedAtUtc: $pairedAtUtc, ')
          ..write('lastSeenUtc: $lastSeenUtc, ')
          ..write('revoked: $revoked, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttachmentEntriesTable extends AttachmentEntries
    with TableInfo<$AttachmentEntriesTable, AttachmentEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttachmentEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _hashMeta = const VerificationMeta('hash');
  @override
  late final GeneratedColumn<String> hash = GeneratedColumn<String>(
    'hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _byteLengthMeta = const VerificationMeta(
    'byteLength',
  );
  @override
  late final GeneratedColumn<int> byteLength = GeneratedColumn<int>(
    'byte_length',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<int> createdAtUtc = GeneratedColumn<int>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [hash, byteLength, createdAtUtc];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attachment_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttachmentEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('hash')) {
      context.handle(
        _hashMeta,
        hash.isAcceptableOrUnknown(data['hash']!, _hashMeta),
      );
    } else if (isInserting) {
      context.missing(_hashMeta);
    }
    if (data.containsKey('byte_length')) {
      context.handle(
        _byteLengthMeta,
        byteLength.isAcceptableOrUnknown(data['byte_length']!, _byteLengthMeta),
      );
    } else if (isInserting) {
      context.missing(_byteLengthMeta);
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {hash};
  @override
  AttachmentEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttachmentEntry(
      hash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hash'],
      )!,
      byteLength: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}byte_length'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $AttachmentEntriesTable createAlias(String alias) {
    return $AttachmentEntriesTable(attachedDatabase, alias);
  }
}

class AttachmentEntry extends DataClass implements Insertable<AttachmentEntry> {
  final String hash;
  final int byteLength;
  final int createdAtUtc;
  const AttachmentEntry({
    required this.hash,
    required this.byteLength,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['hash'] = Variable<String>(hash);
    map['byte_length'] = Variable<int>(byteLength);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    return map;
  }

  AttachmentEntriesCompanion toCompanion(bool nullToAbsent) {
    return AttachmentEntriesCompanion(
      hash: Value(hash),
      byteLength: Value(byteLength),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory AttachmentEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttachmentEntry(
      hash: serializer.fromJson<String>(json['hash']),
      byteLength: serializer.fromJson<int>(json['byteLength']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'hash': serializer.toJson<String>(hash),
      'byteLength': serializer.toJson<int>(byteLength),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
    };
  }

  AttachmentEntry copyWith({
    String? hash,
    int? byteLength,
    int? createdAtUtc,
  }) => AttachmentEntry(
    hash: hash ?? this.hash,
    byteLength: byteLength ?? this.byteLength,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  AttachmentEntry copyWithCompanion(AttachmentEntriesCompanion data) {
    return AttachmentEntry(
      hash: data.hash.present ? data.hash.value : this.hash,
      byteLength: data.byteLength.present
          ? data.byteLength.value
          : this.byteLength,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentEntry(')
          ..write('hash: $hash, ')
          ..write('byteLength: $byteLength, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(hash, byteLength, createdAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttachmentEntry &&
          other.hash == this.hash &&
          other.byteLength == this.byteLength &&
          other.createdAtUtc == this.createdAtUtc);
}

class AttachmentEntriesCompanion extends UpdateCompanion<AttachmentEntry> {
  final Value<String> hash;
  final Value<int> byteLength;
  final Value<int> createdAtUtc;
  final Value<int> rowid;
  const AttachmentEntriesCompanion({
    this.hash = const Value.absent(),
    this.byteLength = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttachmentEntriesCompanion.insert({
    required String hash,
    required int byteLength,
    required int createdAtUtc,
    this.rowid = const Value.absent(),
  }) : hash = Value(hash),
       byteLength = Value(byteLength),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<AttachmentEntry> custom({
    Expression<String>? hash,
    Expression<int>? byteLength,
    Expression<int>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (hash != null) 'hash': hash,
      if (byteLength != null) 'byte_length': byteLength,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttachmentEntriesCompanion copyWith({
    Value<String>? hash,
    Value<int>? byteLength,
    Value<int>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return AttachmentEntriesCompanion(
      hash: hash ?? this.hash,
      byteLength: byteLength ?? this.byteLength,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (hash.present) {
      map['hash'] = Variable<String>(hash.value);
    }
    if (byteLength.present) {
      map['byte_length'] = Variable<int>(byteLength.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttachmentEntriesCompanion(')
          ..write('hash: $hash, ')
          ..write('byteLength: $byteLength, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncRunsTable extends SyncRuns with TableInfo<$SyncRunsTable, SyncRun> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncRunsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peerIdMeta = const VerificationMeta('peerId');
  @override
  late final GeneratedColumn<String> peerId = GeneratedColumn<String>(
    'peer_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtUtcMeta = const VerificationMeta(
    'startedAtUtc',
  );
  @override
  late final GeneratedColumn<int> startedAtUtc = GeneratedColumn<int>(
    'started_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finishedAtUtcMeta = const VerificationMeta(
    'finishedAtUtc',
  );
  @override
  late final GeneratedColumn<int> finishedAtUtc = GeneratedColumn<int>(
    'finished_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sentCountMeta = const VerificationMeta(
    'sentCount',
  );
  @override
  late final GeneratedColumn<int> sentCount = GeneratedColumn<int>(
    'sent_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _receivedCountMeta = const VerificationMeta(
    'receivedCount',
  );
  @override
  late final GeneratedColumn<int> receivedCount = GeneratedColumn<int>(
    'received_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _errorCodeMeta = const VerificationMeta(
    'errorCode',
  );
  @override
  late final GeneratedColumn<String> errorCode = GeneratedColumn<String>(
    'error_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    peerId,
    status,
    startedAtUtc,
    finishedAtUtc,
    sentCount,
    receivedCount,
    errorCode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_runs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncRun> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('peer_id')) {
      context.handle(
        _peerIdMeta,
        peerId.isAcceptableOrUnknown(data['peer_id']!, _peerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_peerIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('started_at_utc')) {
      context.handle(
        _startedAtUtcMeta,
        startedAtUtc.isAcceptableOrUnknown(
          data['started_at_utc']!,
          _startedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startedAtUtcMeta);
    }
    if (data.containsKey('finished_at_utc')) {
      context.handle(
        _finishedAtUtcMeta,
        finishedAtUtc.isAcceptableOrUnknown(
          data['finished_at_utc']!,
          _finishedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('sent_count')) {
      context.handle(
        _sentCountMeta,
        sentCount.isAcceptableOrUnknown(data['sent_count']!, _sentCountMeta),
      );
    }
    if (data.containsKey('received_count')) {
      context.handle(
        _receivedCountMeta,
        receivedCount.isAcceptableOrUnknown(
          data['received_count']!,
          _receivedCountMeta,
        ),
      );
    }
    if (data.containsKey('error_code')) {
      context.handle(
        _errorCodeMeta,
        errorCode.isAcceptableOrUnknown(data['error_code']!, _errorCodeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncRun map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncRun(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      peerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peer_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at_utc'],
      )!,
      finishedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}finished_at_utc'],
      ),
      sentCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sent_count'],
      )!,
      receivedCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}received_count'],
      )!,
      errorCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}error_code'],
      ),
    );
  }

  @override
  $SyncRunsTable createAlias(String alias) {
    return $SyncRunsTable(attachedDatabase, alias);
  }
}

class SyncRun extends DataClass implements Insertable<SyncRun> {
  final String id;
  final String peerId;
  final String status;
  final int startedAtUtc;
  final int? finishedAtUtc;
  final int sentCount;
  final int receivedCount;
  final String? errorCode;
  const SyncRun({
    required this.id,
    required this.peerId,
    required this.status,
    required this.startedAtUtc,
    this.finishedAtUtc,
    required this.sentCount,
    required this.receivedCount,
    this.errorCode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['peer_id'] = Variable<String>(peerId);
    map['status'] = Variable<String>(status);
    map['started_at_utc'] = Variable<int>(startedAtUtc);
    if (!nullToAbsent || finishedAtUtc != null) {
      map['finished_at_utc'] = Variable<int>(finishedAtUtc);
    }
    map['sent_count'] = Variable<int>(sentCount);
    map['received_count'] = Variable<int>(receivedCount);
    if (!nullToAbsent || errorCode != null) {
      map['error_code'] = Variable<String>(errorCode);
    }
    return map;
  }

  SyncRunsCompanion toCompanion(bool nullToAbsent) {
    return SyncRunsCompanion(
      id: Value(id),
      peerId: Value(peerId),
      status: Value(status),
      startedAtUtc: Value(startedAtUtc),
      finishedAtUtc: finishedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAtUtc),
      sentCount: Value(sentCount),
      receivedCount: Value(receivedCount),
      errorCode: errorCode == null && nullToAbsent
          ? const Value.absent()
          : Value(errorCode),
    );
  }

  factory SyncRun.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncRun(
      id: serializer.fromJson<String>(json['id']),
      peerId: serializer.fromJson<String>(json['peerId']),
      status: serializer.fromJson<String>(json['status']),
      startedAtUtc: serializer.fromJson<int>(json['startedAtUtc']),
      finishedAtUtc: serializer.fromJson<int?>(json['finishedAtUtc']),
      sentCount: serializer.fromJson<int>(json['sentCount']),
      receivedCount: serializer.fromJson<int>(json['receivedCount']),
      errorCode: serializer.fromJson<String?>(json['errorCode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'peerId': serializer.toJson<String>(peerId),
      'status': serializer.toJson<String>(status),
      'startedAtUtc': serializer.toJson<int>(startedAtUtc),
      'finishedAtUtc': serializer.toJson<int?>(finishedAtUtc),
      'sentCount': serializer.toJson<int>(sentCount),
      'receivedCount': serializer.toJson<int>(receivedCount),
      'errorCode': serializer.toJson<String?>(errorCode),
    };
  }

  SyncRun copyWith({
    String? id,
    String? peerId,
    String? status,
    int? startedAtUtc,
    Value<int?> finishedAtUtc = const Value.absent(),
    int? sentCount,
    int? receivedCount,
    Value<String?> errorCode = const Value.absent(),
  }) => SyncRun(
    id: id ?? this.id,
    peerId: peerId ?? this.peerId,
    status: status ?? this.status,
    startedAtUtc: startedAtUtc ?? this.startedAtUtc,
    finishedAtUtc: finishedAtUtc.present
        ? finishedAtUtc.value
        : this.finishedAtUtc,
    sentCount: sentCount ?? this.sentCount,
    receivedCount: receivedCount ?? this.receivedCount,
    errorCode: errorCode.present ? errorCode.value : this.errorCode,
  );
  SyncRun copyWithCompanion(SyncRunsCompanion data) {
    return SyncRun(
      id: data.id.present ? data.id.value : this.id,
      peerId: data.peerId.present ? data.peerId.value : this.peerId,
      status: data.status.present ? data.status.value : this.status,
      startedAtUtc: data.startedAtUtc.present
          ? data.startedAtUtc.value
          : this.startedAtUtc,
      finishedAtUtc: data.finishedAtUtc.present
          ? data.finishedAtUtc.value
          : this.finishedAtUtc,
      sentCount: data.sentCount.present ? data.sentCount.value : this.sentCount,
      receivedCount: data.receivedCount.present
          ? data.receivedCount.value
          : this.receivedCount,
      errorCode: data.errorCode.present ? data.errorCode.value : this.errorCode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncRun(')
          ..write('id: $id, ')
          ..write('peerId: $peerId, ')
          ..write('status: $status, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('finishedAtUtc: $finishedAtUtc, ')
          ..write('sentCount: $sentCount, ')
          ..write('receivedCount: $receivedCount, ')
          ..write('errorCode: $errorCode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    peerId,
    status,
    startedAtUtc,
    finishedAtUtc,
    sentCount,
    receivedCount,
    errorCode,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncRun &&
          other.id == this.id &&
          other.peerId == this.peerId &&
          other.status == this.status &&
          other.startedAtUtc == this.startedAtUtc &&
          other.finishedAtUtc == this.finishedAtUtc &&
          other.sentCount == this.sentCount &&
          other.receivedCount == this.receivedCount &&
          other.errorCode == this.errorCode);
}

class SyncRunsCompanion extends UpdateCompanion<SyncRun> {
  final Value<String> id;
  final Value<String> peerId;
  final Value<String> status;
  final Value<int> startedAtUtc;
  final Value<int?> finishedAtUtc;
  final Value<int> sentCount;
  final Value<int> receivedCount;
  final Value<String?> errorCode;
  final Value<int> rowid;
  const SyncRunsCompanion({
    this.id = const Value.absent(),
    this.peerId = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAtUtc = const Value.absent(),
    this.finishedAtUtc = const Value.absent(),
    this.sentCount = const Value.absent(),
    this.receivedCount = const Value.absent(),
    this.errorCode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncRunsCompanion.insert({
    required String id,
    required String peerId,
    required String status,
    required int startedAtUtc,
    this.finishedAtUtc = const Value.absent(),
    this.sentCount = const Value.absent(),
    this.receivedCount = const Value.absent(),
    this.errorCode = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       peerId = Value(peerId),
       status = Value(status),
       startedAtUtc = Value(startedAtUtc);
  static Insertable<SyncRun> custom({
    Expression<String>? id,
    Expression<String>? peerId,
    Expression<String>? status,
    Expression<int>? startedAtUtc,
    Expression<int>? finishedAtUtc,
    Expression<int>? sentCount,
    Expression<int>? receivedCount,
    Expression<String>? errorCode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (peerId != null) 'peer_id': peerId,
      if (status != null) 'status': status,
      if (startedAtUtc != null) 'started_at_utc': startedAtUtc,
      if (finishedAtUtc != null) 'finished_at_utc': finishedAtUtc,
      if (sentCount != null) 'sent_count': sentCount,
      if (receivedCount != null) 'received_count': receivedCount,
      if (errorCode != null) 'error_code': errorCode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncRunsCompanion copyWith({
    Value<String>? id,
    Value<String>? peerId,
    Value<String>? status,
    Value<int>? startedAtUtc,
    Value<int?>? finishedAtUtc,
    Value<int>? sentCount,
    Value<int>? receivedCount,
    Value<String?>? errorCode,
    Value<int>? rowid,
  }) {
    return SyncRunsCompanion(
      id: id ?? this.id,
      peerId: peerId ?? this.peerId,
      status: status ?? this.status,
      startedAtUtc: startedAtUtc ?? this.startedAtUtc,
      finishedAtUtc: finishedAtUtc ?? this.finishedAtUtc,
      sentCount: sentCount ?? this.sentCount,
      receivedCount: receivedCount ?? this.receivedCount,
      errorCode: errorCode ?? this.errorCode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (peerId.present) {
      map['peer_id'] = Variable<String>(peerId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startedAtUtc.present) {
      map['started_at_utc'] = Variable<int>(startedAtUtc.value);
    }
    if (finishedAtUtc.present) {
      map['finished_at_utc'] = Variable<int>(finishedAtUtc.value);
    }
    if (sentCount.present) {
      map['sent_count'] = Variable<int>(sentCount.value);
    }
    if (receivedCount.present) {
      map['received_count'] = Variable<int>(receivedCount.value);
    }
    if (errorCode.present) {
      map['error_code'] = Variable<String>(errorCode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncRunsCompanion(')
          ..write('id: $id, ')
          ..write('peerId: $peerId, ')
          ..write('status: $status, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('finishedAtUtc: $finishedAtUtc, ')
          ..write('sentCount: $sentCount, ')
          ..write('receivedCount: $receivedCount, ')
          ..write('errorCode: $errorCode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AwakenDatabase extends GeneratedDatabase {
  _$AwakenDatabase(QueryExecutor e) : super(e);
  $AwakenDatabaseManager get managers => $AwakenDatabaseManager(this);
  late final $LocalSettingsTable localSettings = $LocalSettingsTable(this);
  late final $ChangeEntriesTable changeEntries = $ChangeEntriesTable(this);
  late final $RecordHeadsTable recordHeads = $RecordHeadsTable(this);
  late final $TrustedDevicesTable trustedDevices = $TrustedDevicesTable(this);
  late final $AttachmentEntriesTable attachmentEntries =
      $AttachmentEntriesTable(this);
  late final $SyncRunsTable syncRuns = $SyncRunsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    localSettings,
    changeEntries,
    recordHeads,
    trustedDevices,
    attachmentEntries,
    syncRuns,
  ];
}

typedef $$LocalSettingsTableCreateCompanionBuilder =
    LocalSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$LocalSettingsTableUpdateCompanionBuilder =
    LocalSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$LocalSettingsTableFilterComposer
    extends Composer<_$AwakenDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableFilterComposer({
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

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalSettingsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableOrderingComposer({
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

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalSettingsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$LocalSettingsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $LocalSettingsTable,
          LocalSetting,
          $$LocalSettingsTableFilterComposer,
          $$LocalSettingsTableOrderingComposer,
          $$LocalSettingsTableAnnotationComposer,
          $$LocalSettingsTableCreateCompanionBuilder,
          $$LocalSettingsTableUpdateCompanionBuilder,
          (
            LocalSetting,
            BaseReferences<_$AwakenDatabase, $LocalSettingsTable, LocalSetting>,
          ),
          LocalSetting,
          PrefetchHooks Function()
        > {
  $$LocalSettingsTableTableManager(
    _$AwakenDatabase db,
    $LocalSettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) =>
                  LocalSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => LocalSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalSettingsTable, LocalSetting>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $LocalSettingsTable,
                    LocalSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $LocalSettingsTable,
      LocalSetting,
      $$LocalSettingsTableFilterComposer,
      $$LocalSettingsTableOrderingComposer,
      $$LocalSettingsTableAnnotationComposer,
      $$LocalSettingsTableCreateCompanionBuilder,
      $$LocalSettingsTableUpdateCompanionBuilder,
      (
        LocalSetting,
        BaseReferences<_$AwakenDatabase, $LocalSettingsTable, LocalSetting>,
      ),
      LocalSetting,
      PrefetchHooks Function()
    >;
typedef $$ChangeEntriesTableCreateCompanionBuilder =
    ChangeEntriesCompanion Function({
      Value<int> sequence,
      required String eventId,
      required String deviceId,
      required String moduleId,
      required String entityType,
      required String recordId,
      required String parentsJson,
      required String payloadJson,
      Value<bool> deleted,
      Value<int> payloadVersion,
      required int createdAtUtc,
    });
typedef $$ChangeEntriesTableUpdateCompanionBuilder =
    ChangeEntriesCompanion Function({
      Value<int> sequence,
      Value<String> eventId,
      Value<String> deviceId,
      Value<String> moduleId,
      Value<String> entityType,
      Value<String> recordId,
      Value<String> parentsJson,
      Value<String> payloadJson,
      Value<bool> deleted,
      Value<int> payloadVersion,
      Value<int> createdAtUtc,
    });

final class $$ChangeEntriesTableReferences
    extends BaseReferences<_$AwakenDatabase, $ChangeEntriesTable, ChangeEntry> {
  $$ChangeEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$RecordHeadsTable, List<RecordHead>>
  _recordHeadsRefsTable(_$AwakenDatabase db) => MultiTypedResultKey.fromTable(
    db.recordHeads,
    aliasName: 'change_entries__event_id__record_heads__event_id',
  );

  $$RecordHeadsTableProcessedTableManager get recordHeadsRefs {
    final manager = $$RecordHeadsTableTableManager($_db, $_db.recordHeads)
        .filter(
          (f) => f.eventId.eventId.sqlEquals($_itemColumn<String>('event_id')!),
        );

    final cache = $_typedResult.readTableOrNull(_recordHeadsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChangeEntriesTableFilterComposer
    extends Composer<_$AwakenDatabase, $ChangeEntriesTable> {
  $$ChangeEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentsJson => $composableBuilder(
    column: $table.parentsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get payloadVersion => $composableBuilder(
    column: $table.payloadVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> recordHeadsRefs(
    Expression<bool> Function($$RecordHeadsTableFilterComposer f) f,
  ) {
    final $$RecordHeadsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.recordHeads,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecordHeadsTableFilterComposer(
            $db: $db,
            $table: $db.recordHeads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChangeEntriesTableOrderingComposer
    extends Composer<_$AwakenDatabase, $ChangeEntriesTable> {
  $$ChangeEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentsJson => $composableBuilder(
    column: $table.parentsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get payloadVersion => $composableBuilder(
    column: $table.payloadVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChangeEntriesTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $ChangeEntriesTable> {
  $$ChangeEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get sequence =>
      $composableBuilder(column: $table.sequence, builder: (column) => column);

  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get moduleId =>
      $composableBuilder(column: $table.moduleId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recordId =>
      $composableBuilder(column: $table.recordId, builder: (column) => column);

  GeneratedColumn<String> get parentsJson => $composableBuilder(
    column: $table.parentsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get payloadVersion => $composableBuilder(
    column: $table.payloadVersion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  Expression<T> recordHeadsRefs<T extends Object>(
    Expression<T> Function($$RecordHeadsTableAnnotationComposer a) f,
  ) {
    final $$RecordHeadsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.recordHeads,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecordHeadsTableAnnotationComposer(
            $db: $db,
            $table: $db.recordHeads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChangeEntriesTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $ChangeEntriesTable,
          ChangeEntry,
          $$ChangeEntriesTableFilterComposer,
          $$ChangeEntriesTableOrderingComposer,
          $$ChangeEntriesTableAnnotationComposer,
          $$ChangeEntriesTableCreateCompanionBuilder,
          $$ChangeEntriesTableUpdateCompanionBuilder,
          (ChangeEntry, $$ChangeEntriesTableReferences),
          ChangeEntry,
          PrefetchHooks Function({bool recordHeadsRefs})
        > {
  $$ChangeEntriesTableTableManager(
    _$AwakenDatabase db,
    $ChangeEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ChangeEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ChangeEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ChangeEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> sequence = const Value.absent(),
                Value<String> eventId = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> moduleId = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> recordId = const Value.absent(),
                Value<String> parentsJson = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> payloadVersion = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
              }) => ChangeEntriesCompanion(
                sequence: sequence,
                eventId: eventId,
                deviceId: deviceId,
                moduleId: moduleId,
                entityType: entityType,
                recordId: recordId,
                parentsJson: parentsJson,
                payloadJson: payloadJson,
                deleted: deleted,
                payloadVersion: payloadVersion,
                createdAtUtc: createdAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> sequence = const Value.absent(),
                required String eventId,
                required String deviceId,
                required String moduleId,
                required String entityType,
                required String recordId,
                required String parentsJson,
                required String payloadJson,
                Value<bool> deleted = const Value.absent(),
                Value<int> payloadVersion = const Value.absent(),
                required int createdAtUtc,
              }) => ChangeEntriesCompanion.insert(
                sequence: sequence,
                eventId: eventId,
                deviceId: deviceId,
                moduleId: moduleId,
                entityType: entityType,
                recordId: recordId,
                parentsJson: parentsJson,
                payloadJson: payloadJson,
                deleted: deleted,
                payloadVersion: payloadVersion,
                createdAtUtc: createdAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChangeEntriesTable, ChangeEntry>(table),
                  $$ChangeEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recordHeadsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (recordHeadsRefs) db.recordHeads],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (recordHeadsRefs)
                    await $_getPrefetchedDataByColumns<
                      ChangeEntry,
                      $ChangeEntriesTable,
                      RecordHead,
                      $RecordHeadsTable
                    >(
                      currentTable: table,
                      referencedTable: $$ChangeEntriesTableReferences
                          ._recordHeadsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ChangeEntriesTableReferences(
                            db,
                            table,
                            p0,
                          ).recordHeadsRefs,
                      currentColumn: 'event_id',
                      referencedColumn: 'event_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ChangeEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $ChangeEntriesTable,
      ChangeEntry,
      $$ChangeEntriesTableFilterComposer,
      $$ChangeEntriesTableOrderingComposer,
      $$ChangeEntriesTableAnnotationComposer,
      $$ChangeEntriesTableCreateCompanionBuilder,
      $$ChangeEntriesTableUpdateCompanionBuilder,
      (ChangeEntry, $$ChangeEntriesTableReferences),
      ChangeEntry,
      PrefetchHooks Function({bool recordHeadsRefs})
    >;
typedef $$RecordHeadsTableCreateCompanionBuilder =
    RecordHeadsCompanion Function({
      required String moduleId,
      required String entityType,
      required String recordId,
      required String eventId,
      Value<int> rowid,
    });
typedef $$RecordHeadsTableUpdateCompanionBuilder =
    RecordHeadsCompanion Function({
      Value<String> moduleId,
      Value<String> entityType,
      Value<String> recordId,
      Value<String> eventId,
      Value<int> rowid,
    });

final class $$RecordHeadsTableReferences
    extends BaseReferences<_$AwakenDatabase, $RecordHeadsTable, RecordHead> {
  $$RecordHeadsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChangeEntriesTable _eventIdTable(_$AwakenDatabase db) => db
      .changeEntries
      .createAlias('record_heads__event_id__change_entries__event_id');

  $$ChangeEntriesTableProcessedTableManager get eventId {
    final $_column = $_itemColumn<String>('event_id')!;

    final manager = $$ChangeEntriesTableTableManager(
      $_db,
      $_db.changeEntries,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_eventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecordHeadsTableFilterComposer
    extends Composer<_$AwakenDatabase, $RecordHeadsTable> {
  $$RecordHeadsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnFilters(column),
  );

  $$ChangeEntriesTableFilterComposer get eventId {
    final $$ChangeEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.changeEntries,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChangeEntriesTableFilterComposer(
            $db: $db,
            $table: $db.changeEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecordHeadsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $RecordHeadsTable> {
  $$RecordHeadsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get moduleId => $composableBuilder(
    column: $table.moduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChangeEntriesTableOrderingComposer get eventId {
    final $$ChangeEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.changeEntries,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChangeEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.changeEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecordHeadsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $RecordHeadsTable> {
  $$RecordHeadsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get moduleId =>
      $composableBuilder(column: $table.moduleId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recordId =>
      $composableBuilder(column: $table.recordId, builder: (column) => column);

  $$ChangeEntriesTableAnnotationComposer get eventId {
    final $$ChangeEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.changeEntries,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChangeEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.changeEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecordHeadsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $RecordHeadsTable,
          RecordHead,
          $$RecordHeadsTableFilterComposer,
          $$RecordHeadsTableOrderingComposer,
          $$RecordHeadsTableAnnotationComposer,
          $$RecordHeadsTableCreateCompanionBuilder,
          $$RecordHeadsTableUpdateCompanionBuilder,
          (RecordHead, $$RecordHeadsTableReferences),
          RecordHead,
          PrefetchHooks Function({bool eventId})
        > {
  $$RecordHeadsTableTableManager(_$AwakenDatabase db, $RecordHeadsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecordHeadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecordHeadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecordHeadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> moduleId = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> recordId = const Value.absent(),
                Value<String> eventId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecordHeadsCompanion(
                moduleId: moduleId,
                entityType: entityType,
                recordId: recordId,
                eventId: eventId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String moduleId,
                required String entityType,
                required String recordId,
                required String eventId,
                Value<int> rowid = const Value.absent(),
              }) => RecordHeadsCompanion.insert(
                moduleId: moduleId,
                entityType: entityType,
                recordId: recordId,
                eventId: eventId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecordHeadsTable, RecordHead>(table),
                  $$RecordHeadsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({eventId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (eventId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.eventId,
                                referencedTable: $$RecordHeadsTableReferences
                                    ._eventIdTable(db),
                                referencedColumn: $$RecordHeadsTableReferences
                                    ._eventIdTable(db)
                                    .eventId,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RecordHeadsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $RecordHeadsTable,
      RecordHead,
      $$RecordHeadsTableFilterComposer,
      $$RecordHeadsTableOrderingComposer,
      $$RecordHeadsTableAnnotationComposer,
      $$RecordHeadsTableCreateCompanionBuilder,
      $$RecordHeadsTableUpdateCompanionBuilder,
      (RecordHead, $$RecordHeadsTableReferences),
      RecordHead,
      PrefetchHooks Function({bool eventId})
    >;
typedef $$TrustedDevicesTableCreateCompanionBuilder =
    TrustedDevicesCompanion Function({
      required String deviceId,
      required String name,
      required String platform,
      required int pairedAtUtc,
      Value<int?> lastSeenUtc,
      Value<bool> revoked,
      Value<int> rowid,
    });
typedef $$TrustedDevicesTableUpdateCompanionBuilder =
    TrustedDevicesCompanion Function({
      Value<String> deviceId,
      Value<String> name,
      Value<String> platform,
      Value<int> pairedAtUtc,
      Value<int?> lastSeenUtc,
      Value<bool> revoked,
      Value<int> rowid,
    });

class $$TrustedDevicesTableFilterComposer
    extends Composer<_$AwakenDatabase, $TrustedDevicesTable> {
  $$TrustedDevicesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pairedAtUtc => $composableBuilder(
    column: $table.pairedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastSeenUtc => $composableBuilder(
    column: $table.lastSeenUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get revoked => $composableBuilder(
    column: $table.revoked,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TrustedDevicesTableOrderingComposer
    extends Composer<_$AwakenDatabase, $TrustedDevicesTable> {
  $$TrustedDevicesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get platform => $composableBuilder(
    column: $table.platform,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pairedAtUtc => $composableBuilder(
    column: $table.pairedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastSeenUtc => $composableBuilder(
    column: $table.lastSeenUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get revoked => $composableBuilder(
    column: $table.revoked,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrustedDevicesTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $TrustedDevicesTable> {
  $$TrustedDevicesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<int> get pairedAtUtc => $composableBuilder(
    column: $table.pairedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastSeenUtc => $composableBuilder(
    column: $table.lastSeenUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get revoked =>
      $composableBuilder(column: $table.revoked, builder: (column) => column);
}

class $$TrustedDevicesTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $TrustedDevicesTable,
          TrustedDevice,
          $$TrustedDevicesTableFilterComposer,
          $$TrustedDevicesTableOrderingComposer,
          $$TrustedDevicesTableAnnotationComposer,
          $$TrustedDevicesTableCreateCompanionBuilder,
          $$TrustedDevicesTableUpdateCompanionBuilder,
          (
            TrustedDevice,
            BaseReferences<
              _$AwakenDatabase,
              $TrustedDevicesTable,
              TrustedDevice
            >,
          ),
          TrustedDevice,
          PrefetchHooks Function()
        > {
  $$TrustedDevicesTableTableManager(
    _$AwakenDatabase db,
    $TrustedDevicesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrustedDevicesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrustedDevicesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrustedDevicesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> deviceId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> platform = const Value.absent(),
                Value<int> pairedAtUtc = const Value.absent(),
                Value<int?> lastSeenUtc = const Value.absent(),
                Value<bool> revoked = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrustedDevicesCompanion(
                deviceId: deviceId,
                name: name,
                platform: platform,
                pairedAtUtc: pairedAtUtc,
                lastSeenUtc: lastSeenUtc,
                revoked: revoked,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String deviceId,
                required String name,
                required String platform,
                required int pairedAtUtc,
                Value<int?> lastSeenUtc = const Value.absent(),
                Value<bool> revoked = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrustedDevicesCompanion.insert(
                deviceId: deviceId,
                name: name,
                platform: platform,
                pairedAtUtc: pairedAtUtc,
                lastSeenUtc: lastSeenUtc,
                revoked: revoked,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrustedDevicesTable, TrustedDevice>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $TrustedDevicesTable,
                    TrustedDevice
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TrustedDevicesTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $TrustedDevicesTable,
      TrustedDevice,
      $$TrustedDevicesTableFilterComposer,
      $$TrustedDevicesTableOrderingComposer,
      $$TrustedDevicesTableAnnotationComposer,
      $$TrustedDevicesTableCreateCompanionBuilder,
      $$TrustedDevicesTableUpdateCompanionBuilder,
      (
        TrustedDevice,
        BaseReferences<_$AwakenDatabase, $TrustedDevicesTable, TrustedDevice>,
      ),
      TrustedDevice,
      PrefetchHooks Function()
    >;
typedef $$AttachmentEntriesTableCreateCompanionBuilder =
    AttachmentEntriesCompanion Function({
      required String hash,
      required int byteLength,
      required int createdAtUtc,
      Value<int> rowid,
    });
typedef $$AttachmentEntriesTableUpdateCompanionBuilder =
    AttachmentEntriesCompanion Function({
      Value<String> hash,
      Value<int> byteLength,
      Value<int> createdAtUtc,
      Value<int> rowid,
    });

class $$AttachmentEntriesTableFilterComposer
    extends Composer<_$AwakenDatabase, $AttachmentEntriesTable> {
  $$AttachmentEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get byteLength => $composableBuilder(
    column: $table.byteLength,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AttachmentEntriesTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AttachmentEntriesTable> {
  $$AttachmentEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get hash => $composableBuilder(
    column: $table.hash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get byteLength => $composableBuilder(
    column: $table.byteLength,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AttachmentEntriesTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AttachmentEntriesTable> {
  $$AttachmentEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get hash =>
      $composableBuilder(column: $table.hash, builder: (column) => column);

  GeneratedColumn<int> get byteLength => $composableBuilder(
    column: $table.byteLength,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );
}

class $$AttachmentEntriesTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AttachmentEntriesTable,
          AttachmentEntry,
          $$AttachmentEntriesTableFilterComposer,
          $$AttachmentEntriesTableOrderingComposer,
          $$AttachmentEntriesTableAnnotationComposer,
          $$AttachmentEntriesTableCreateCompanionBuilder,
          $$AttachmentEntriesTableUpdateCompanionBuilder,
          (
            AttachmentEntry,
            BaseReferences<
              _$AwakenDatabase,
              $AttachmentEntriesTable,
              AttachmentEntry
            >,
          ),
          AttachmentEntry,
          PrefetchHooks Function()
        > {
  $$AttachmentEntriesTableTableManager(
    _$AwakenDatabase db,
    $AttachmentEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttachmentEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttachmentEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttachmentEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> hash = const Value.absent(),
                Value<int> byteLength = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AttachmentEntriesCompanion(
                hash: hash,
                byteLength: byteLength,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String hash,
                required int byteLength,
                required int createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => AttachmentEntriesCompanion.insert(
                hash: hash,
                byteLength: byteLength,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AttachmentEntriesTable, AttachmentEntry>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AttachmentEntriesTable,
                    AttachmentEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AttachmentEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AttachmentEntriesTable,
      AttachmentEntry,
      $$AttachmentEntriesTableFilterComposer,
      $$AttachmentEntriesTableOrderingComposer,
      $$AttachmentEntriesTableAnnotationComposer,
      $$AttachmentEntriesTableCreateCompanionBuilder,
      $$AttachmentEntriesTableUpdateCompanionBuilder,
      (
        AttachmentEntry,
        BaseReferences<
          _$AwakenDatabase,
          $AttachmentEntriesTable,
          AttachmentEntry
        >,
      ),
      AttachmentEntry,
      PrefetchHooks Function()
    >;
typedef $$SyncRunsTableCreateCompanionBuilder =
    SyncRunsCompanion Function({
      required String id,
      required String peerId,
      required String status,
      required int startedAtUtc,
      Value<int?> finishedAtUtc,
      Value<int> sentCount,
      Value<int> receivedCount,
      Value<String?> errorCode,
      Value<int> rowid,
    });
typedef $$SyncRunsTableUpdateCompanionBuilder =
    SyncRunsCompanion Function({
      Value<String> id,
      Value<String> peerId,
      Value<String> status,
      Value<int> startedAtUtc,
      Value<int?> finishedAtUtc,
      Value<int> sentCount,
      Value<int> receivedCount,
      Value<String?> errorCode,
      Value<int> rowid,
    });

class $$SyncRunsTableFilterComposer
    extends Composer<_$AwakenDatabase, $SyncRunsTable> {
  $$SyncRunsTableFilterComposer({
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

  ColumnFilters<String> get peerId => $composableBuilder(
    column: $table.peerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get finishedAtUtc => $composableBuilder(
    column: $table.finishedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sentCount => $composableBuilder(
    column: $table.sentCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get receivedCount => $composableBuilder(
    column: $table.receivedCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get errorCode => $composableBuilder(
    column: $table.errorCode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncRunsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $SyncRunsTable> {
  $$SyncRunsTableOrderingComposer({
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

  ColumnOrderings<String> get peerId => $composableBuilder(
    column: $table.peerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get finishedAtUtc => $composableBuilder(
    column: $table.finishedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sentCount => $composableBuilder(
    column: $table.sentCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get receivedCount => $composableBuilder(
    column: $table.receivedCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get errorCode => $composableBuilder(
    column: $table.errorCode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncRunsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $SyncRunsTable> {
  $$SyncRunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get peerId =>
      $composableBuilder(column: $table.peerId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get finishedAtUtc => $composableBuilder(
    column: $table.finishedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sentCount =>
      $composableBuilder(column: $table.sentCount, builder: (column) => column);

  GeneratedColumn<int> get receivedCount => $composableBuilder(
    column: $table.receivedCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get errorCode =>
      $composableBuilder(column: $table.errorCode, builder: (column) => column);
}

class $$SyncRunsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $SyncRunsTable,
          SyncRun,
          $$SyncRunsTableFilterComposer,
          $$SyncRunsTableOrderingComposer,
          $$SyncRunsTableAnnotationComposer,
          $$SyncRunsTableCreateCompanionBuilder,
          $$SyncRunsTableUpdateCompanionBuilder,
          (SyncRun, BaseReferences<_$AwakenDatabase, $SyncRunsTable, SyncRun>),
          SyncRun,
          PrefetchHooks Function()
        > {
  $$SyncRunsTableTableManager(_$AwakenDatabase db, $SyncRunsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncRunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncRunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncRunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> peerId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> startedAtUtc = const Value.absent(),
                Value<int?> finishedAtUtc = const Value.absent(),
                Value<int> sentCount = const Value.absent(),
                Value<int> receivedCount = const Value.absent(),
                Value<String?> errorCode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncRunsCompanion(
                id: id,
                peerId: peerId,
                status: status,
                startedAtUtc: startedAtUtc,
                finishedAtUtc: finishedAtUtc,
                sentCount: sentCount,
                receivedCount: receivedCount,
                errorCode: errorCode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String peerId,
                required String status,
                required int startedAtUtc,
                Value<int?> finishedAtUtc = const Value.absent(),
                Value<int> sentCount = const Value.absent(),
                Value<int> receivedCount = const Value.absent(),
                Value<String?> errorCode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncRunsCompanion.insert(
                id: id,
                peerId: peerId,
                status: status,
                startedAtUtc: startedAtUtc,
                finishedAtUtc: finishedAtUtc,
                sentCount: sentCount,
                receivedCount: receivedCount,
                errorCode: errorCode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncRunsTable, SyncRun>(table),
                  BaseReferences<_$AwakenDatabase, $SyncRunsTable, SyncRun>(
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

typedef $$SyncRunsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $SyncRunsTable,
      SyncRun,
      $$SyncRunsTableFilterComposer,
      $$SyncRunsTableOrderingComposer,
      $$SyncRunsTableAnnotationComposer,
      $$SyncRunsTableCreateCompanionBuilder,
      $$SyncRunsTableUpdateCompanionBuilder,
      (SyncRun, BaseReferences<_$AwakenDatabase, $SyncRunsTable, SyncRun>),
      SyncRun,
      PrefetchHooks Function()
    >;

class $AwakenDatabaseManager {
  final _$AwakenDatabase _db;
  $AwakenDatabaseManager(this._db);
  $$LocalSettingsTableTableManager get localSettings =>
      $$LocalSettingsTableTableManager(_db, _db.localSettings);
  $$ChangeEntriesTableTableManager get changeEntries =>
      $$ChangeEntriesTableTableManager(_db, _db.changeEntries);
  $$RecordHeadsTableTableManager get recordHeads =>
      $$RecordHeadsTableTableManager(_db, _db.recordHeads);
  $$TrustedDevicesTableTableManager get trustedDevices =>
      $$TrustedDevicesTableTableManager(_db, _db.trustedDevices);
  $$AttachmentEntriesTableTableManager get attachmentEntries =>
      $$AttachmentEntriesTableTableManager(_db, _db.attachmentEntries);
  $$SyncRunsTableTableManager get syncRuns =>
      $$SyncRunsTableTableManager(_db, _db.syncRuns);
}
