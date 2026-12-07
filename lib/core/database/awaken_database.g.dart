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

class $PlannerTasksTable extends PlannerTasks
    with TableInfo<$PlannerTasksTable, PlannerTask> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlannerTasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('General'),
  );
  static const VerificationMeta _priorityMeta = const VerificationMeta(
    'priority',
  );
  @override
  late final GeneratedColumn<String> priority = GeneratedColumn<String>(
    'priority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('normal'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('todo'),
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<String> dueDate = GeneratedColumn<String>(
    'due_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduledDateMeta = const VerificationMeta(
    'scheduledDate',
  );
  @override
  late final GeneratedColumn<String> scheduledDate = GeneratedColumn<String>(
    'scheduled_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _estimatedMinutesMeta = const VerificationMeta(
    'estimatedMinutes',
  );
  @override
  late final GeneratedColumn<int> estimatedMinutes = GeneratedColumn<int>(
    'estimated_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _actualMinutesMeta = const VerificationMeta(
    'actualMinutes',
  );
  @override
  late final GeneratedColumn<int> actualMinutes = GeneratedColumn<int>(
    'actual_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _checklistJsonMeta = const VerificationMeta(
    'checklistJson',
  );
  @override
  late final GeneratedColumn<String> checklistJson = GeneratedColumn<String>(
    'checklist_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _tagsJsonMeta = const VerificationMeta(
    'tagsJson',
  );
  @override
  late final GeneratedColumn<String> tagsJson = GeneratedColumn<String>(
    'tags_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _recurrenceMeta = const VerificationMeta(
    'recurrence',
  );
  @override
  late final GeneratedColumn<String> recurrence = GeneratedColumn<String>(
    'recurrence',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _completedAtUtcMeta = const VerificationMeta(
    'completedAtUtc',
  );
  @override
  late final GeneratedColumn<int> completedAtUtc = GeneratedColumn<int>(
    'completed_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    notes,
    category,
    priority,
    status,
    dueDate,
    scheduledDate,
    estimatedMinutes,
    actualMinutes,
    checklistJson,
    tagsJson,
    recurrence,
    createdAtUtc,
    updatedAtUtc,
    completedAtUtc,
    revisionId,
    deleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'planner_tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlannerTask> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('priority')) {
      context.handle(
        _priorityMeta,
        priority.isAcceptableOrUnknown(data['priority']!, _priorityMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    }
    if (data.containsKey('scheduled_date')) {
      context.handle(
        _scheduledDateMeta,
        scheduledDate.isAcceptableOrUnknown(
          data['scheduled_date']!,
          _scheduledDateMeta,
        ),
      );
    }
    if (data.containsKey('estimated_minutes')) {
      context.handle(
        _estimatedMinutesMeta,
        estimatedMinutes.isAcceptableOrUnknown(
          data['estimated_minutes']!,
          _estimatedMinutesMeta,
        ),
      );
    }
    if (data.containsKey('actual_minutes')) {
      context.handle(
        _actualMinutesMeta,
        actualMinutes.isAcceptableOrUnknown(
          data['actual_minutes']!,
          _actualMinutesMeta,
        ),
      );
    }
    if (data.containsKey('checklist_json')) {
      context.handle(
        _checklistJsonMeta,
        checklistJson.isAcceptableOrUnknown(
          data['checklist_json']!,
          _checklistJsonMeta,
        ),
      );
    }
    if (data.containsKey('tags_json')) {
      context.handle(
        _tagsJsonMeta,
        tagsJson.isAcceptableOrUnknown(data['tags_json']!, _tagsJsonMeta),
      );
    }
    if (data.containsKey('recurrence')) {
      context.handle(
        _recurrenceMeta,
        recurrence.isAcceptableOrUnknown(data['recurrence']!, _recurrenceMeta),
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('completed_at_utc')) {
      context.handle(
        _completedAtUtcMeta,
        completedAtUtc.isAcceptableOrUnknown(
          data['completed_at_utc']!,
          _completedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
  PlannerTask map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlannerTask(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      priority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}priority'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date'],
      ),
      scheduledDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scheduled_date'],
      ),
      estimatedMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimated_minutes'],
      )!,
      actualMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}actual_minutes'],
      )!,
      checklistJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checklist_json'],
      )!,
      tagsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags_json'],
      )!,
      recurrence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurrence'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      completedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_at_utc'],
      ),
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
    );
  }

  @override
  $PlannerTasksTable createAlias(String alias) {
    return $PlannerTasksTable(attachedDatabase, alias);
  }
}

class PlannerTask extends DataClass implements Insertable<PlannerTask> {
  final String id;
  final String title;
  final String notes;
  final String category;
  final String priority;
  final String status;
  final String? dueDate;
  final String? scheduledDate;
  final int estimatedMinutes;
  final int actualMinutes;
  final String checklistJson;
  final String tagsJson;
  final String recurrence;
  final int createdAtUtc;
  final int updatedAtUtc;
  final int? completedAtUtc;
  final String revisionId;
  final bool deleted;
  const PlannerTask({
    required this.id,
    required this.title,
    required this.notes,
    required this.category,
    required this.priority,
    required this.status,
    this.dueDate,
    this.scheduledDate,
    required this.estimatedMinutes,
    required this.actualMinutes,
    required this.checklistJson,
    required this.tagsJson,
    required this.recurrence,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    this.completedAtUtc,
    required this.revisionId,
    required this.deleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['notes'] = Variable<String>(notes);
    map['category'] = Variable<String>(category);
    map['priority'] = Variable<String>(priority);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<String>(dueDate);
    }
    if (!nullToAbsent || scheduledDate != null) {
      map['scheduled_date'] = Variable<String>(scheduledDate);
    }
    map['estimated_minutes'] = Variable<int>(estimatedMinutes);
    map['actual_minutes'] = Variable<int>(actualMinutes);
    map['checklist_json'] = Variable<String>(checklistJson);
    map['tags_json'] = Variable<String>(tagsJson);
    map['recurrence'] = Variable<String>(recurrence);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    if (!nullToAbsent || completedAtUtc != null) {
      map['completed_at_utc'] = Variable<int>(completedAtUtc);
    }
    map['revision_id'] = Variable<String>(revisionId);
    map['deleted'] = Variable<bool>(deleted);
    return map;
  }

  PlannerTasksCompanion toCompanion(bool nullToAbsent) {
    return PlannerTasksCompanion(
      id: Value(id),
      title: Value(title),
      notes: Value(notes),
      category: Value(category),
      priority: Value(priority),
      status: Value(status),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      scheduledDate: scheduledDate == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduledDate),
      estimatedMinutes: Value(estimatedMinutes),
      actualMinutes: Value(actualMinutes),
      checklistJson: Value(checklistJson),
      tagsJson: Value(tagsJson),
      recurrence: Value(recurrence),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      completedAtUtc: completedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAtUtc),
      revisionId: Value(revisionId),
      deleted: Value(deleted),
    );
  }

  factory PlannerTask.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlannerTask(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      notes: serializer.fromJson<String>(json['notes']),
      category: serializer.fromJson<String>(json['category']),
      priority: serializer.fromJson<String>(json['priority']),
      status: serializer.fromJson<String>(json['status']),
      dueDate: serializer.fromJson<String?>(json['dueDate']),
      scheduledDate: serializer.fromJson<String?>(json['scheduledDate']),
      estimatedMinutes: serializer.fromJson<int>(json['estimatedMinutes']),
      actualMinutes: serializer.fromJson<int>(json['actualMinutes']),
      checklistJson: serializer.fromJson<String>(json['checklistJson']),
      tagsJson: serializer.fromJson<String>(json['tagsJson']),
      recurrence: serializer.fromJson<String>(json['recurrence']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      completedAtUtc: serializer.fromJson<int?>(json['completedAtUtc']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'notes': serializer.toJson<String>(notes),
      'category': serializer.toJson<String>(category),
      'priority': serializer.toJson<String>(priority),
      'status': serializer.toJson<String>(status),
      'dueDate': serializer.toJson<String?>(dueDate),
      'scheduledDate': serializer.toJson<String?>(scheduledDate),
      'estimatedMinutes': serializer.toJson<int>(estimatedMinutes),
      'actualMinutes': serializer.toJson<int>(actualMinutes),
      'checklistJson': serializer.toJson<String>(checklistJson),
      'tagsJson': serializer.toJson<String>(tagsJson),
      'recurrence': serializer.toJson<String>(recurrence),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'completedAtUtc': serializer.toJson<int?>(completedAtUtc),
      'revisionId': serializer.toJson<String>(revisionId),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  PlannerTask copyWith({
    String? id,
    String? title,
    String? notes,
    String? category,
    String? priority,
    String? status,
    Value<String?> dueDate = const Value.absent(),
    Value<String?> scheduledDate = const Value.absent(),
    int? estimatedMinutes,
    int? actualMinutes,
    String? checklistJson,
    String? tagsJson,
    String? recurrence,
    int? createdAtUtc,
    int? updatedAtUtc,
    Value<int?> completedAtUtc = const Value.absent(),
    String? revisionId,
    bool? deleted,
  }) => PlannerTask(
    id: id ?? this.id,
    title: title ?? this.title,
    notes: notes ?? this.notes,
    category: category ?? this.category,
    priority: priority ?? this.priority,
    status: status ?? this.status,
    dueDate: dueDate.present ? dueDate.value : this.dueDate,
    scheduledDate: scheduledDate.present
        ? scheduledDate.value
        : this.scheduledDate,
    estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
    actualMinutes: actualMinutes ?? this.actualMinutes,
    checklistJson: checklistJson ?? this.checklistJson,
    tagsJson: tagsJson ?? this.tagsJson,
    recurrence: recurrence ?? this.recurrence,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    completedAtUtc: completedAtUtc.present
        ? completedAtUtc.value
        : this.completedAtUtc,
    revisionId: revisionId ?? this.revisionId,
    deleted: deleted ?? this.deleted,
  );
  PlannerTask copyWithCompanion(PlannerTasksCompanion data) {
    return PlannerTask(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      notes: data.notes.present ? data.notes.value : this.notes,
      category: data.category.present ? data.category.value : this.category,
      priority: data.priority.present ? data.priority.value : this.priority,
      status: data.status.present ? data.status.value : this.status,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      scheduledDate: data.scheduledDate.present
          ? data.scheduledDate.value
          : this.scheduledDate,
      estimatedMinutes: data.estimatedMinutes.present
          ? data.estimatedMinutes.value
          : this.estimatedMinutes,
      actualMinutes: data.actualMinutes.present
          ? data.actualMinutes.value
          : this.actualMinutes,
      checklistJson: data.checklistJson.present
          ? data.checklistJson.value
          : this.checklistJson,
      tagsJson: data.tagsJson.present ? data.tagsJson.value : this.tagsJson,
      recurrence: data.recurrence.present
          ? data.recurrence.value
          : this.recurrence,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      completedAtUtc: data.completedAtUtc.present
          ? data.completedAtUtc.value
          : this.completedAtUtc,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlannerTask(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('category: $category, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('dueDate: $dueDate, ')
          ..write('scheduledDate: $scheduledDate, ')
          ..write('estimatedMinutes: $estimatedMinutes, ')
          ..write('actualMinutes: $actualMinutes, ')
          ..write('checklistJson: $checklistJson, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('recurrence: $recurrence, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('completedAtUtc: $completedAtUtc, ')
          ..write('revisionId: $revisionId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    notes,
    category,
    priority,
    status,
    dueDate,
    scheduledDate,
    estimatedMinutes,
    actualMinutes,
    checklistJson,
    tagsJson,
    recurrence,
    createdAtUtc,
    updatedAtUtc,
    completedAtUtc,
    revisionId,
    deleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlannerTask &&
          other.id == this.id &&
          other.title == this.title &&
          other.notes == this.notes &&
          other.category == this.category &&
          other.priority == this.priority &&
          other.status == this.status &&
          other.dueDate == this.dueDate &&
          other.scheduledDate == this.scheduledDate &&
          other.estimatedMinutes == this.estimatedMinutes &&
          other.actualMinutes == this.actualMinutes &&
          other.checklistJson == this.checklistJson &&
          other.tagsJson == this.tagsJson &&
          other.recurrence == this.recurrence &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.completedAtUtc == this.completedAtUtc &&
          other.revisionId == this.revisionId &&
          other.deleted == this.deleted);
}

class PlannerTasksCompanion extends UpdateCompanion<PlannerTask> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> notes;
  final Value<String> category;
  final Value<String> priority;
  final Value<String> status;
  final Value<String?> dueDate;
  final Value<String?> scheduledDate;
  final Value<int> estimatedMinutes;
  final Value<int> actualMinutes;
  final Value<String> checklistJson;
  final Value<String> tagsJson;
  final Value<String> recurrence;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<int?> completedAtUtc;
  final Value<String> revisionId;
  final Value<bool> deleted;
  final Value<int> rowid;
  const PlannerTasksCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.notes = const Value.absent(),
    this.category = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.scheduledDate = const Value.absent(),
    this.estimatedMinutes = const Value.absent(),
    this.actualMinutes = const Value.absent(),
    this.checklistJson = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.recurrence = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.completedAtUtc = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlannerTasksCompanion.insert({
    required String id,
    required String title,
    this.notes = const Value.absent(),
    this.category = const Value.absent(),
    this.priority = const Value.absent(),
    this.status = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.scheduledDate = const Value.absent(),
    this.estimatedMinutes = const Value.absent(),
    this.actualMinutes = const Value.absent(),
    this.checklistJson = const Value.absent(),
    this.tagsJson = const Value.absent(),
    this.recurrence = const Value.absent(),
    required int createdAtUtc,
    required int updatedAtUtc,
    this.completedAtUtc = const Value.absent(),
    required String revisionId,
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       revisionId = Value(revisionId);
  static Insertable<PlannerTask> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? notes,
    Expression<String>? category,
    Expression<String>? priority,
    Expression<String>? status,
    Expression<String>? dueDate,
    Expression<String>? scheduledDate,
    Expression<int>? estimatedMinutes,
    Expression<int>? actualMinutes,
    Expression<String>? checklistJson,
    Expression<String>? tagsJson,
    Expression<String>? recurrence,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<int>? completedAtUtc,
    Expression<String>? revisionId,
    Expression<bool>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (notes != null) 'notes': notes,
      if (category != null) 'category': category,
      if (priority != null) 'priority': priority,
      if (status != null) 'status': status,
      if (dueDate != null) 'due_date': dueDate,
      if (scheduledDate != null) 'scheduled_date': scheduledDate,
      if (estimatedMinutes != null) 'estimated_minutes': estimatedMinutes,
      if (actualMinutes != null) 'actual_minutes': actualMinutes,
      if (checklistJson != null) 'checklist_json': checklistJson,
      if (tagsJson != null) 'tags_json': tagsJson,
      if (recurrence != null) 'recurrence': recurrence,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (completedAtUtc != null) 'completed_at_utc': completedAtUtc,
      if (revisionId != null) 'revision_id': revisionId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlannerTasksCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? notes,
    Value<String>? category,
    Value<String>? priority,
    Value<String>? status,
    Value<String?>? dueDate,
    Value<String?>? scheduledDate,
    Value<int>? estimatedMinutes,
    Value<int>? actualMinutes,
    Value<String>? checklistJson,
    Value<String>? tagsJson,
    Value<String>? recurrence,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<int?>? completedAtUtc,
    Value<String>? revisionId,
    Value<bool>? deleted,
    Value<int>? rowid,
  }) {
    return PlannerTasksCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      dueDate: dueDate ?? this.dueDate,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      actualMinutes: actualMinutes ?? this.actualMinutes,
      checklistJson: checklistJson ?? this.checklistJson,
      tagsJson: tagsJson ?? this.tagsJson,
      recurrence: recurrence ?? this.recurrence,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      completedAtUtc: completedAtUtc ?? this.completedAtUtc,
      revisionId: revisionId ?? this.revisionId,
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
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (priority.present) {
      map['priority'] = Variable<String>(priority.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(dueDate.value);
    }
    if (scheduledDate.present) {
      map['scheduled_date'] = Variable<String>(scheduledDate.value);
    }
    if (estimatedMinutes.present) {
      map['estimated_minutes'] = Variable<int>(estimatedMinutes.value);
    }
    if (actualMinutes.present) {
      map['actual_minutes'] = Variable<int>(actualMinutes.value);
    }
    if (checklistJson.present) {
      map['checklist_json'] = Variable<String>(checklistJson.value);
    }
    if (tagsJson.present) {
      map['tags_json'] = Variable<String>(tagsJson.value);
    }
    if (recurrence.present) {
      map['recurrence'] = Variable<String>(recurrence.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (completedAtUtc.present) {
      map['completed_at_utc'] = Variable<int>(completedAtUtc.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlannerTasksCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('notes: $notes, ')
          ..write('category: $category, ')
          ..write('priority: $priority, ')
          ..write('status: $status, ')
          ..write('dueDate: $dueDate, ')
          ..write('scheduledDate: $scheduledDate, ')
          ..write('estimatedMinutes: $estimatedMinutes, ')
          ..write('actualMinutes: $actualMinutes, ')
          ..write('checklistJson: $checklistJson, ')
          ..write('tagsJson: $tagsJson, ')
          ..write('recurrence: $recurrence, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('completedAtUtc: $completedAtUtc, ')
          ..write('revisionId: $revisionId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PersonalCalendarsTable extends PersonalCalendars
    with TableInfo<$PersonalCalendarsTable, PersonalCalendar> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonalCalendarsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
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
  @override
  List<GeneratedColumn> get $columns => [id, name, color, revisionId, deleted];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'personal_calendars';
  @override
  VerificationContext validateIntegrity(
    Insertable<PersonalCalendar> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
  PersonalCalendar map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonalCalendar(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
    );
  }

  @override
  $PersonalCalendarsTable createAlias(String alias) {
    return $PersonalCalendarsTable(attachedDatabase, alias);
  }
}

class PersonalCalendar extends DataClass
    implements Insertable<PersonalCalendar> {
  final String id;
  final String name;
  final int color;
  final String revisionId;
  final bool deleted;
  const PersonalCalendar({
    required this.id,
    required this.name,
    required this.color,
    required this.revisionId,
    required this.deleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['color'] = Variable<int>(color);
    map['revision_id'] = Variable<String>(revisionId);
    map['deleted'] = Variable<bool>(deleted);
    return map;
  }

  PersonalCalendarsCompanion toCompanion(bool nullToAbsent) {
    return PersonalCalendarsCompanion(
      id: Value(id),
      name: Value(name),
      color: Value(color),
      revisionId: Value(revisionId),
      deleted: Value(deleted),
    );
  }

  factory PersonalCalendar.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonalCalendar(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<int>(json['color']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<int>(color),
      'revisionId': serializer.toJson<String>(revisionId),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  PersonalCalendar copyWith({
    String? id,
    String? name,
    int? color,
    String? revisionId,
    bool? deleted,
  }) => PersonalCalendar(
    id: id ?? this.id,
    name: name ?? this.name,
    color: color ?? this.color,
    revisionId: revisionId ?? this.revisionId,
    deleted: deleted ?? this.deleted,
  );
  PersonalCalendar copyWithCompanion(PersonalCalendarsCompanion data) {
    return PersonalCalendar(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersonalCalendar(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('revisionId: $revisionId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, color, revisionId, deleted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonalCalendar &&
          other.id == this.id &&
          other.name == this.name &&
          other.color == this.color &&
          other.revisionId == this.revisionId &&
          other.deleted == this.deleted);
}

class PersonalCalendarsCompanion extends UpdateCompanion<PersonalCalendar> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> color;
  final Value<String> revisionId;
  final Value<bool> deleted;
  final Value<int> rowid;
  const PersonalCalendarsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PersonalCalendarsCompanion.insert({
    required String id,
    required String name,
    required int color,
    required String revisionId,
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       color = Value(color),
       revisionId = Value(revisionId);
  static Insertable<PersonalCalendar> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? color,
    Expression<String>? revisionId,
    Expression<bool>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (revisionId != null) 'revision_id': revisionId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PersonalCalendarsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? color,
    Value<String>? revisionId,
    Value<bool>? deleted,
    Value<int>? rowid,
  }) {
    return PersonalCalendarsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      revisionId: revisionId ?? this.revisionId,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonalCalendarsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('revisionId: $revisionId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CalendarEventsTable extends CalendarEvents
    with TableInfo<$CalendarEventsTable, CalendarEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CalendarEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _calendarIdMeta = const VerificationMeta(
    'calendarId',
  );
  @override
  late final GeneratedColumn<String> calendarId = GeneratedColumn<String>(
    'calendar_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES personal_calendars (id)',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _allDayMeta = const VerificationMeta('allDay');
  @override
  late final GeneratedColumn<bool> allDay = GeneratedColumn<bool>(
    'all_day',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("all_day" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _startUtcMeta = const VerificationMeta(
    'startUtc',
  );
  @override
  late final GeneratedColumn<int> startUtc = GeneratedColumn<int>(
    'start_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endUtcMeta = const VerificationMeta('endUtc');
  @override
  late final GeneratedColumn<int> endUtc = GeneratedColumn<int>(
    'end_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recurrenceMeta = const VerificationMeta(
    'recurrence',
  );
  @override
  late final GeneratedColumn<String> recurrence = GeneratedColumn<String>(
    'recurrence',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    calendarId,
    title,
    description,
    location,
    allDay,
    startUtc,
    endUtc,
    startDate,
    endDate,
    recurrence,
    createdAtUtc,
    updatedAtUtc,
    revisionId,
    deleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'calendar_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<CalendarEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('calendar_id')) {
      context.handle(
        _calendarIdMeta,
        calendarId.isAcceptableOrUnknown(data['calendar_id']!, _calendarIdMeta),
      );
    } else if (isInserting) {
      context.missing(_calendarIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    }
    if (data.containsKey('all_day')) {
      context.handle(
        _allDayMeta,
        allDay.isAcceptableOrUnknown(data['all_day']!, _allDayMeta),
      );
    }
    if (data.containsKey('start_utc')) {
      context.handle(
        _startUtcMeta,
        startUtc.isAcceptableOrUnknown(data['start_utc']!, _startUtcMeta),
      );
    } else if (isInserting) {
      context.missing(_startUtcMeta);
    }
    if (data.containsKey('end_utc')) {
      context.handle(
        _endUtcMeta,
        endUtc.isAcceptableOrUnknown(data['end_utc']!, _endUtcMeta),
      );
    } else if (isInserting) {
      context.missing(_endUtcMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('recurrence')) {
      context.handle(
        _recurrenceMeta,
        recurrence.isAcceptableOrUnknown(data['recurrence']!, _recurrenceMeta),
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
  CalendarEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CalendarEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      calendarId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}calendar_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      allDay: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}all_day'],
      )!,
      startUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_utc'],
      )!,
      endUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_utc'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      ),
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      ),
      recurrence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recurrence'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
    );
  }

  @override
  $CalendarEventsTable createAlias(String alias) {
    return $CalendarEventsTable(attachedDatabase, alias);
  }
}

class CalendarEvent extends DataClass implements Insertable<CalendarEvent> {
  final String id;
  final String calendarId;
  final String title;
  final String description;
  final String location;
  final bool allDay;
  final int startUtc;
  final int endUtc;
  final String? startDate;
  final String? endDate;
  final String recurrence;
  final int createdAtUtc;
  final int updatedAtUtc;
  final String revisionId;
  final bool deleted;
  const CalendarEvent({
    required this.id,
    required this.calendarId,
    required this.title,
    required this.description,
    required this.location,
    required this.allDay,
    required this.startUtc,
    required this.endUtc,
    this.startDate,
    this.endDate,
    required this.recurrence,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.revisionId,
    required this.deleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['calendar_id'] = Variable<String>(calendarId);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['location'] = Variable<String>(location);
    map['all_day'] = Variable<bool>(allDay);
    map['start_utc'] = Variable<int>(startUtc);
    map['end_utc'] = Variable<int>(endUtc);
    if (!nullToAbsent || startDate != null) {
      map['start_date'] = Variable<String>(startDate);
    }
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<String>(endDate);
    }
    map['recurrence'] = Variable<String>(recurrence);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['revision_id'] = Variable<String>(revisionId);
    map['deleted'] = Variable<bool>(deleted);
    return map;
  }

  CalendarEventsCompanion toCompanion(bool nullToAbsent) {
    return CalendarEventsCompanion(
      id: Value(id),
      calendarId: Value(calendarId),
      title: Value(title),
      description: Value(description),
      location: Value(location),
      allDay: Value(allDay),
      startUtc: Value(startUtc),
      endUtc: Value(endUtc),
      startDate: startDate == null && nullToAbsent
          ? const Value.absent()
          : Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      recurrence: Value(recurrence),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      revisionId: Value(revisionId),
      deleted: Value(deleted),
    );
  }

  factory CalendarEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CalendarEvent(
      id: serializer.fromJson<String>(json['id']),
      calendarId: serializer.fromJson<String>(json['calendarId']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      location: serializer.fromJson<String>(json['location']),
      allDay: serializer.fromJson<bool>(json['allDay']),
      startUtc: serializer.fromJson<int>(json['startUtc']),
      endUtc: serializer.fromJson<int>(json['endUtc']),
      startDate: serializer.fromJson<String?>(json['startDate']),
      endDate: serializer.fromJson<String?>(json['endDate']),
      recurrence: serializer.fromJson<String>(json['recurrence']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      deleted: serializer.fromJson<bool>(json['deleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'calendarId': serializer.toJson<String>(calendarId),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'location': serializer.toJson<String>(location),
      'allDay': serializer.toJson<bool>(allDay),
      'startUtc': serializer.toJson<int>(startUtc),
      'endUtc': serializer.toJson<int>(endUtc),
      'startDate': serializer.toJson<String?>(startDate),
      'endDate': serializer.toJson<String?>(endDate),
      'recurrence': serializer.toJson<String>(recurrence),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'revisionId': serializer.toJson<String>(revisionId),
      'deleted': serializer.toJson<bool>(deleted),
    };
  }

  CalendarEvent copyWith({
    String? id,
    String? calendarId,
    String? title,
    String? description,
    String? location,
    bool? allDay,
    int? startUtc,
    int? endUtc,
    Value<String?> startDate = const Value.absent(),
    Value<String?> endDate = const Value.absent(),
    String? recurrence,
    int? createdAtUtc,
    int? updatedAtUtc,
    String? revisionId,
    bool? deleted,
  }) => CalendarEvent(
    id: id ?? this.id,
    calendarId: calendarId ?? this.calendarId,
    title: title ?? this.title,
    description: description ?? this.description,
    location: location ?? this.location,
    allDay: allDay ?? this.allDay,
    startUtc: startUtc ?? this.startUtc,
    endUtc: endUtc ?? this.endUtc,
    startDate: startDate.present ? startDate.value : this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    recurrence: recurrence ?? this.recurrence,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    revisionId: revisionId ?? this.revisionId,
    deleted: deleted ?? this.deleted,
  );
  CalendarEvent copyWithCompanion(CalendarEventsCompanion data) {
    return CalendarEvent(
      id: data.id.present ? data.id.value : this.id,
      calendarId: data.calendarId.present
          ? data.calendarId.value
          : this.calendarId,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      location: data.location.present ? data.location.value : this.location,
      allDay: data.allDay.present ? data.allDay.value : this.allDay,
      startUtc: data.startUtc.present ? data.startUtc.value : this.startUtc,
      endUtc: data.endUtc.present ? data.endUtc.value : this.endUtc,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      recurrence: data.recurrence.present
          ? data.recurrence.value
          : this.recurrence,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CalendarEvent(')
          ..write('id: $id, ')
          ..write('calendarId: $calendarId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('location: $location, ')
          ..write('allDay: $allDay, ')
          ..write('startUtc: $startUtc, ')
          ..write('endUtc: $endUtc, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('recurrence: $recurrence, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('revisionId: $revisionId, ')
          ..write('deleted: $deleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    calendarId,
    title,
    description,
    location,
    allDay,
    startUtc,
    endUtc,
    startDate,
    endDate,
    recurrence,
    createdAtUtc,
    updatedAtUtc,
    revisionId,
    deleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CalendarEvent &&
          other.id == this.id &&
          other.calendarId == this.calendarId &&
          other.title == this.title &&
          other.description == this.description &&
          other.location == this.location &&
          other.allDay == this.allDay &&
          other.startUtc == this.startUtc &&
          other.endUtc == this.endUtc &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.recurrence == this.recurrence &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.revisionId == this.revisionId &&
          other.deleted == this.deleted);
}

class CalendarEventsCompanion extends UpdateCompanion<CalendarEvent> {
  final Value<String> id;
  final Value<String> calendarId;
  final Value<String> title;
  final Value<String> description;
  final Value<String> location;
  final Value<bool> allDay;
  final Value<int> startUtc;
  final Value<int> endUtc;
  final Value<String?> startDate;
  final Value<String?> endDate;
  final Value<String> recurrence;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<String> revisionId;
  final Value<bool> deleted;
  final Value<int> rowid;
  const CalendarEventsCompanion({
    this.id = const Value.absent(),
    this.calendarId = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.location = const Value.absent(),
    this.allDay = const Value.absent(),
    this.startUtc = const Value.absent(),
    this.endUtc = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.recurrence = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CalendarEventsCompanion.insert({
    required String id,
    required String calendarId,
    required String title,
    this.description = const Value.absent(),
    this.location = const Value.absent(),
    this.allDay = const Value.absent(),
    required int startUtc,
    required int endUtc,
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.recurrence = const Value.absent(),
    required int createdAtUtc,
    required int updatedAtUtc,
    required String revisionId,
    this.deleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       calendarId = Value(calendarId),
       title = Value(title),
       startUtc = Value(startUtc),
       endUtc = Value(endUtc),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       revisionId = Value(revisionId);
  static Insertable<CalendarEvent> custom({
    Expression<String>? id,
    Expression<String>? calendarId,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? location,
    Expression<bool>? allDay,
    Expression<int>? startUtc,
    Expression<int>? endUtc,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? recurrence,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<String>? revisionId,
    Expression<bool>? deleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (calendarId != null) 'calendar_id': calendarId,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (location != null) 'location': location,
      if (allDay != null) 'all_day': allDay,
      if (startUtc != null) 'start_utc': startUtc,
      if (endUtc != null) 'end_utc': endUtc,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (recurrence != null) 'recurrence': recurrence,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (revisionId != null) 'revision_id': revisionId,
      if (deleted != null) 'deleted': deleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CalendarEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? calendarId,
    Value<String>? title,
    Value<String>? description,
    Value<String>? location,
    Value<bool>? allDay,
    Value<int>? startUtc,
    Value<int>? endUtc,
    Value<String?>? startDate,
    Value<String?>? endDate,
    Value<String>? recurrence,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<String>? revisionId,
    Value<bool>? deleted,
    Value<int>? rowid,
  }) {
    return CalendarEventsCompanion(
      id: id ?? this.id,
      calendarId: calendarId ?? this.calendarId,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      allDay: allDay ?? this.allDay,
      startUtc: startUtc ?? this.startUtc,
      endUtc: endUtc ?? this.endUtc,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      recurrence: recurrence ?? this.recurrence,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      revisionId: revisionId ?? this.revisionId,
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
    if (calendarId.present) {
      map['calendar_id'] = Variable<String>(calendarId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (allDay.present) {
      map['all_day'] = Variable<bool>(allDay.value);
    }
    if (startUtc.present) {
      map['start_utc'] = Variable<int>(startUtc.value);
    }
    if (endUtc.present) {
      map['end_utc'] = Variable<int>(endUtc.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (recurrence.present) {
      map['recurrence'] = Variable<String>(recurrence.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CalendarEventsCompanion(')
          ..write('id: $id, ')
          ..write('calendarId: $calendarId, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('location: $location, ')
          ..write('allDay: $allDay, ')
          ..write('startUtc: $startUtc, ')
          ..write('endUtc: $endUtc, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('recurrence: $recurrence, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('revisionId: $revisionId, ')
          ..write('deleted: $deleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HabitDefinitionsTable extends HabitDefinitions
    with TableInfo<$HabitDefinitionsTable, HabitDefinition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HabitDefinitionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trackingTypeMeta = const VerificationMeta(
    'trackingType',
  );
  @override
  late final GeneratedColumn<String> trackingType = GeneratedColumn<String>(
    'tracking_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetMeta = const VerificationMeta('target');
  @override
  late final GeneratedColumn<double> target = GeneratedColumn<double>(
    'target',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weekdaysJsonMeta = const VerificationMeta(
    'weekdaysJson',
  );
  @override
  late final GeneratedColumn<String> weekdaysJson = GeneratedColumn<String>(
    'weekdays_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weeklyTargetMeta = const VerificationMeta(
    'weeklyTarget',
  );
  @override
  late final GeneratedColumn<int> weeklyTarget = GeneratedColumn<int>(
    'weekly_target',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routineMeta = const VerificationMeta(
    'routine',
  );
  @override
  late final GeneratedColumn<String> routine = GeneratedColumn<String>(
    'routine',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _goalIdMeta = const VerificationMeta('goalId');
  @override
  late final GeneratedColumn<String> goalId = GeneratedColumn<String>(
    'goal_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    category,
    trackingType,
    unit,
    target,
    frequency,
    weekdaysJson,
    weeklyTarget,
    startDate,
    routine,
    color,
    goalId,
    archived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habit_definitions';
  @override
  VerificationContext validateIntegrity(
    Insertable<HabitDefinition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('tracking_type')) {
      context.handle(
        _trackingTypeMeta,
        trackingType.isAcceptableOrUnknown(
          data['tracking_type']!,
          _trackingTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trackingTypeMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('target')) {
      context.handle(
        _targetMeta,
        target.isAcceptableOrUnknown(data['target']!, _targetMeta),
      );
    } else if (isInserting) {
      context.missing(_targetMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('weekdays_json')) {
      context.handle(
        _weekdaysJsonMeta,
        weekdaysJson.isAcceptableOrUnknown(
          data['weekdays_json']!,
          _weekdaysJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weekdaysJsonMeta);
    }
    if (data.containsKey('weekly_target')) {
      context.handle(
        _weeklyTargetMeta,
        weeklyTarget.isAcceptableOrUnknown(
          data['weekly_target']!,
          _weeklyTargetMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weeklyTargetMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('routine')) {
      context.handle(
        _routineMeta,
        routine.isAcceptableOrUnknown(data['routine']!, _routineMeta),
      );
    } else if (isInserting) {
      context.missing(_routineMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('goal_id')) {
      context.handle(
        _goalIdMeta,
        goalId.isAcceptableOrUnknown(data['goal_id']!, _goalIdMeta),
      );
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    } else if (isInserting) {
      context.missing(_archivedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HabitDefinition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HabitDefinition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      trackingType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tracking_type'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      target: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      weekdaysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weekdays_json'],
      )!,
      weeklyTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_target'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      routine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}routine'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      goalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal_id'],
      ),
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
    );
  }

  @override
  $HabitDefinitionsTable createAlias(String alias) {
    return $HabitDefinitionsTable(attachedDatabase, alias);
  }
}

class HabitDefinition extends DataClass implements Insertable<HabitDefinition> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String title;
  final String category;
  final String trackingType;
  final String unit;
  final double target;
  final String frequency;
  final String weekdaysJson;
  final int weeklyTarget;
  final String startDate;
  final String routine;
  final int color;
  final String? goalId;
  final bool archived;
  const HabitDefinition({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.title,
    required this.category,
    required this.trackingType,
    required this.unit,
    required this.target,
    required this.frequency,
    required this.weekdaysJson,
    required this.weeklyTarget,
    required this.startDate,
    required this.routine,
    required this.color,
    this.goalId,
    required this.archived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['tracking_type'] = Variable<String>(trackingType);
    map['unit'] = Variable<String>(unit);
    map['target'] = Variable<double>(target);
    map['frequency'] = Variable<String>(frequency);
    map['weekdays_json'] = Variable<String>(weekdaysJson);
    map['weekly_target'] = Variable<int>(weeklyTarget);
    map['start_date'] = Variable<String>(startDate);
    map['routine'] = Variable<String>(routine);
    map['color'] = Variable<int>(color);
    if (!nullToAbsent || goalId != null) {
      map['goal_id'] = Variable<String>(goalId);
    }
    map['archived'] = Variable<bool>(archived);
    return map;
  }

  HabitDefinitionsCompanion toCompanion(bool nullToAbsent) {
    return HabitDefinitionsCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      title: Value(title),
      category: Value(category),
      trackingType: Value(trackingType),
      unit: Value(unit),
      target: Value(target),
      frequency: Value(frequency),
      weekdaysJson: Value(weekdaysJson),
      weeklyTarget: Value(weeklyTarget),
      startDate: Value(startDate),
      routine: Value(routine),
      color: Value(color),
      goalId: goalId == null && nullToAbsent
          ? const Value.absent()
          : Value(goalId),
      archived: Value(archived),
    );
  }

  factory HabitDefinition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HabitDefinition(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      trackingType: serializer.fromJson<String>(json['trackingType']),
      unit: serializer.fromJson<String>(json['unit']),
      target: serializer.fromJson<double>(json['target']),
      frequency: serializer.fromJson<String>(json['frequency']),
      weekdaysJson: serializer.fromJson<String>(json['weekdaysJson']),
      weeklyTarget: serializer.fromJson<int>(json['weeklyTarget']),
      startDate: serializer.fromJson<String>(json['startDate']),
      routine: serializer.fromJson<String>(json['routine']),
      color: serializer.fromJson<int>(json['color']),
      goalId: serializer.fromJson<String?>(json['goalId']),
      archived: serializer.fromJson<bool>(json['archived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'trackingType': serializer.toJson<String>(trackingType),
      'unit': serializer.toJson<String>(unit),
      'target': serializer.toJson<double>(target),
      'frequency': serializer.toJson<String>(frequency),
      'weekdaysJson': serializer.toJson<String>(weekdaysJson),
      'weeklyTarget': serializer.toJson<int>(weeklyTarget),
      'startDate': serializer.toJson<String>(startDate),
      'routine': serializer.toJson<String>(routine),
      'color': serializer.toJson<int>(color),
      'goalId': serializer.toJson<String?>(goalId),
      'archived': serializer.toJson<bool>(archived),
    };
  }

  HabitDefinition copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? title,
    String? category,
    String? trackingType,
    String? unit,
    double? target,
    String? frequency,
    String? weekdaysJson,
    int? weeklyTarget,
    String? startDate,
    String? routine,
    int? color,
    Value<String?> goalId = const Value.absent(),
    bool? archived,
  }) => HabitDefinition(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    title: title ?? this.title,
    category: category ?? this.category,
    trackingType: trackingType ?? this.trackingType,
    unit: unit ?? this.unit,
    target: target ?? this.target,
    frequency: frequency ?? this.frequency,
    weekdaysJson: weekdaysJson ?? this.weekdaysJson,
    weeklyTarget: weeklyTarget ?? this.weeklyTarget,
    startDate: startDate ?? this.startDate,
    routine: routine ?? this.routine,
    color: color ?? this.color,
    goalId: goalId.present ? goalId.value : this.goalId,
    archived: archived ?? this.archived,
  );
  HabitDefinition copyWithCompanion(HabitDefinitionsCompanion data) {
    return HabitDefinition(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      trackingType: data.trackingType.present
          ? data.trackingType.value
          : this.trackingType,
      unit: data.unit.present ? data.unit.value : this.unit,
      target: data.target.present ? data.target.value : this.target,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      weekdaysJson: data.weekdaysJson.present
          ? data.weekdaysJson.value
          : this.weekdaysJson,
      weeklyTarget: data.weeklyTarget.present
          ? data.weeklyTarget.value
          : this.weeklyTarget,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      routine: data.routine.present ? data.routine.value : this.routine,
      color: data.color.present ? data.color.value : this.color,
      goalId: data.goalId.present ? data.goalId.value : this.goalId,
      archived: data.archived.present ? data.archived.value : this.archived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HabitDefinition(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('trackingType: $trackingType, ')
          ..write('unit: $unit, ')
          ..write('target: $target, ')
          ..write('frequency: $frequency, ')
          ..write('weekdaysJson: $weekdaysJson, ')
          ..write('weeklyTarget: $weeklyTarget, ')
          ..write('startDate: $startDate, ')
          ..write('routine: $routine, ')
          ..write('color: $color, ')
          ..write('goalId: $goalId, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    category,
    trackingType,
    unit,
    target,
    frequency,
    weekdaysJson,
    weeklyTarget,
    startDate,
    routine,
    color,
    goalId,
    archived,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HabitDefinition &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.title == this.title &&
          other.category == this.category &&
          other.trackingType == this.trackingType &&
          other.unit == this.unit &&
          other.target == this.target &&
          other.frequency == this.frequency &&
          other.weekdaysJson == this.weekdaysJson &&
          other.weeklyTarget == this.weeklyTarget &&
          other.startDate == this.startDate &&
          other.routine == this.routine &&
          other.color == this.color &&
          other.goalId == this.goalId &&
          other.archived == this.archived);
}

class HabitDefinitionsCompanion extends UpdateCompanion<HabitDefinition> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> title;
  final Value<String> category;
  final Value<String> trackingType;
  final Value<String> unit;
  final Value<double> target;
  final Value<String> frequency;
  final Value<String> weekdaysJson;
  final Value<int> weeklyTarget;
  final Value<String> startDate;
  final Value<String> routine;
  final Value<int> color;
  final Value<String?> goalId;
  final Value<bool> archived;
  final Value<int> rowid;
  const HabitDefinitionsCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.trackingType = const Value.absent(),
    this.unit = const Value.absent(),
    this.target = const Value.absent(),
    this.frequency = const Value.absent(),
    this.weekdaysJson = const Value.absent(),
    this.weeklyTarget = const Value.absent(),
    this.startDate = const Value.absent(),
    this.routine = const Value.absent(),
    this.color = const Value.absent(),
    this.goalId = const Value.absent(),
    this.archived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HabitDefinitionsCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String title,
    required String category,
    required String trackingType,
    required String unit,
    required double target,
    required String frequency,
    required String weekdaysJson,
    required int weeklyTarget,
    required String startDate,
    required String routine,
    required int color,
    this.goalId = const Value.absent(),
    required bool archived,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       title = Value(title),
       category = Value(category),
       trackingType = Value(trackingType),
       unit = Value(unit),
       target = Value(target),
       frequency = Value(frequency),
       weekdaysJson = Value(weekdaysJson),
       weeklyTarget = Value(weeklyTarget),
       startDate = Value(startDate),
       routine = Value(routine),
       color = Value(color),
       archived = Value(archived);
  static Insertable<HabitDefinition> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? trackingType,
    Expression<String>? unit,
    Expression<double>? target,
    Expression<String>? frequency,
    Expression<String>? weekdaysJson,
    Expression<int>? weeklyTarget,
    Expression<String>? startDate,
    Expression<String>? routine,
    Expression<int>? color,
    Expression<String>? goalId,
    Expression<bool>? archived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (trackingType != null) 'tracking_type': trackingType,
      if (unit != null) 'unit': unit,
      if (target != null) 'target': target,
      if (frequency != null) 'frequency': frequency,
      if (weekdaysJson != null) 'weekdays_json': weekdaysJson,
      if (weeklyTarget != null) 'weekly_target': weeklyTarget,
      if (startDate != null) 'start_date': startDate,
      if (routine != null) 'routine': routine,
      if (color != null) 'color': color,
      if (goalId != null) 'goal_id': goalId,
      if (archived != null) 'archived': archived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HabitDefinitionsCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? title,
    Value<String>? category,
    Value<String>? trackingType,
    Value<String>? unit,
    Value<double>? target,
    Value<String>? frequency,
    Value<String>? weekdaysJson,
    Value<int>? weeklyTarget,
    Value<String>? startDate,
    Value<String>? routine,
    Value<int>? color,
    Value<String?>? goalId,
    Value<bool>? archived,
    Value<int>? rowid,
  }) {
    return HabitDefinitionsCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      title: title ?? this.title,
      category: category ?? this.category,
      trackingType: trackingType ?? this.trackingType,
      unit: unit ?? this.unit,
      target: target ?? this.target,
      frequency: frequency ?? this.frequency,
      weekdaysJson: weekdaysJson ?? this.weekdaysJson,
      weeklyTarget: weeklyTarget ?? this.weeklyTarget,
      startDate: startDate ?? this.startDate,
      routine: routine ?? this.routine,
      color: color ?? this.color,
      goalId: goalId ?? this.goalId,
      archived: archived ?? this.archived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (trackingType.present) {
      map['tracking_type'] = Variable<String>(trackingType.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (target.present) {
      map['target'] = Variable<double>(target.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (weekdaysJson.present) {
      map['weekdays_json'] = Variable<String>(weekdaysJson.value);
    }
    if (weeklyTarget.present) {
      map['weekly_target'] = Variable<int>(weeklyTarget.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (routine.present) {
      map['routine'] = Variable<String>(routine.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (goalId.present) {
      map['goal_id'] = Variable<String>(goalId.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HabitDefinitionsCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('trackingType: $trackingType, ')
          ..write('unit: $unit, ')
          ..write('target: $target, ')
          ..write('frequency: $frequency, ')
          ..write('weekdaysJson: $weekdaysJson, ')
          ..write('weeklyTarget: $weeklyTarget, ')
          ..write('startDate: $startDate, ')
          ..write('routine: $routine, ')
          ..write('color: $color, ')
          ..write('goalId: $goalId, ')
          ..write('archived: $archived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HabitLogsTable extends HabitLogs
    with TableInfo<$HabitLogsTable, HabitLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HabitLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _habitIdMeta = const VerificationMeta(
    'habitId',
  );
  @override
  late final GeneratedColumn<String> habitId = GeneratedColumn<String>(
    'habit_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    habitId,
    date,
    amount,
    status,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'habit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<HabitLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('habit_id')) {
      context.handle(
        _habitIdMeta,
        habitId.isAcceptableOrUnknown(data['habit_id']!, _habitIdMeta),
      );
    } else if (isInserting) {
      context.missing(_habitIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HabitLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HabitLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      habitId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}habit_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $HabitLogsTable createAlias(String alias) {
    return $HabitLogsTable(attachedDatabase, alias);
  }
}

class HabitLog extends DataClass implements Insertable<HabitLog> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String habitId;
  final String date;
  final double amount;
  final String status;
  final String notes;
  const HabitLog({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.habitId,
    required this.date,
    required this.amount,
    required this.status,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['habit_id'] = Variable<String>(habitId);
    map['date'] = Variable<String>(date);
    map['amount'] = Variable<double>(amount);
    map['status'] = Variable<String>(status);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  HabitLogsCompanion toCompanion(bool nullToAbsent) {
    return HabitLogsCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      habitId: Value(habitId),
      date: Value(date),
      amount: Value(amount),
      status: Value(status),
      notes: Value(notes),
    );
  }

  factory HabitLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HabitLog(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      habitId: serializer.fromJson<String>(json['habitId']),
      date: serializer.fromJson<String>(json['date']),
      amount: serializer.fromJson<double>(json['amount']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'habitId': serializer.toJson<String>(habitId),
      'date': serializer.toJson<String>(date),
      'amount': serializer.toJson<double>(amount),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String>(notes),
    };
  }

  HabitLog copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? habitId,
    String? date,
    double? amount,
    String? status,
    String? notes,
  }) => HabitLog(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    habitId: habitId ?? this.habitId,
    date: date ?? this.date,
    amount: amount ?? this.amount,
    status: status ?? this.status,
    notes: notes ?? this.notes,
  );
  HabitLog copyWithCompanion(HabitLogsCompanion data) {
    return HabitLog(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      habitId: data.habitId.present ? data.habitId.value : this.habitId,
      date: data.date.present ? data.date.value : this.date,
      amount: data.amount.present ? data.amount.value : this.amount,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HabitLog(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('habitId: $habitId, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    habitId,
    date,
    amount,
    status,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HabitLog &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.habitId == this.habitId &&
          other.date == this.date &&
          other.amount == this.amount &&
          other.status == this.status &&
          other.notes == this.notes);
}

class HabitLogsCompanion extends UpdateCompanion<HabitLog> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> habitId;
  final Value<String> date;
  final Value<double> amount;
  final Value<String> status;
  final Value<String> notes;
  final Value<int> rowid;
  const HabitLogsCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.habitId = const Value.absent(),
    this.date = const Value.absent(),
    this.amount = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HabitLogsCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String habitId,
    required String date,
    required double amount,
    required String status,
    required String notes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       habitId = Value(habitId),
       date = Value(date),
       amount = Value(amount),
       status = Value(status),
       notes = Value(notes);
  static Insertable<HabitLog> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? habitId,
    Expression<String>? date,
    Expression<double>? amount,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (habitId != null) 'habit_id': habitId,
      if (date != null) 'date': date,
      if (amount != null) 'amount': amount,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HabitLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? habitId,
    Value<String>? date,
    Value<double>? amount,
    Value<String>? status,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return HabitLogsCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      habitId: habitId ?? this.habitId,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (habitId.present) {
      map['habit_id'] = Variable<String>(habitId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HabitLogsCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('habitId: $habitId, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GoalDefinitionsTable extends GoalDefinitions
    with TableInfo<$GoalDefinitionsTable, GoalDefinition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalDefinitionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _periodMeta = const VerificationMeta('period');
  @override
  late final GeneratedColumn<String> period = GeneratedColumn<String>(
    'period',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trackingTypeMeta = const VerificationMeta(
    'trackingType',
  );
  @override
  late final GeneratedColumn<String> trackingType = GeneratedColumn<String>(
    'tracking_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetMeta = const VerificationMeta('target');
  @override
  late final GeneratedColumn<double> target = GeneratedColumn<double>(
    'target',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _linkedTaskIdMeta = const VerificationMeta(
    'linkedTaskId',
  );
  @override
  late final GeneratedColumn<String> linkedTaskId = GeneratedColumn<String>(
    'linked_task_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _previousGoalIdMeta = const VerificationMeta(
    'previousGoalId',
  );
  @override
  late final GeneratedColumn<String> previousGoalId = GeneratedColumn<String>(
    'previous_goal_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    description,
    category,
    period,
    trackingType,
    unit,
    target,
    startDate,
    endDate,
    status,
    linkedTaskId,
    previousGoalId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goal_definitions';
  @override
  VerificationContext validateIntegrity(
    Insertable<GoalDefinition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('period')) {
      context.handle(
        _periodMeta,
        period.isAcceptableOrUnknown(data['period']!, _periodMeta),
      );
    } else if (isInserting) {
      context.missing(_periodMeta);
    }
    if (data.containsKey('tracking_type')) {
      context.handle(
        _trackingTypeMeta,
        trackingType.isAcceptableOrUnknown(
          data['tracking_type']!,
          _trackingTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trackingTypeMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('target')) {
      context.handle(
        _targetMeta,
        target.isAcceptableOrUnknown(data['target']!, _targetMeta),
      );
    } else if (isInserting) {
      context.missing(_targetMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('linked_task_id')) {
      context.handle(
        _linkedTaskIdMeta,
        linkedTaskId.isAcceptableOrUnknown(
          data['linked_task_id']!,
          _linkedTaskIdMeta,
        ),
      );
    }
    if (data.containsKey('previous_goal_id')) {
      context.handle(
        _previousGoalIdMeta,
        previousGoalId.isAcceptableOrUnknown(
          data['previous_goal_id']!,
          _previousGoalIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GoalDefinition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalDefinition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      period: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period'],
      )!,
      trackingType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tracking_type'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      target: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      linkedTaskId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}linked_task_id'],
      ),
      previousGoalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_goal_id'],
      ),
    );
  }

  @override
  $GoalDefinitionsTable createAlias(String alias) {
    return $GoalDefinitionsTable(attachedDatabase, alias);
  }
}

class GoalDefinition extends DataClass implements Insertable<GoalDefinition> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String title;
  final String description;
  final String category;
  final String period;
  final String trackingType;
  final String unit;
  final double target;
  final String startDate;
  final String? endDate;
  final String status;
  final String? linkedTaskId;
  final String? previousGoalId;
  const GoalDefinition({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.title,
    required this.description,
    required this.category,
    required this.period,
    required this.trackingType,
    required this.unit,
    required this.target,
    required this.startDate,
    this.endDate,
    required this.status,
    this.linkedTaskId,
    this.previousGoalId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['category'] = Variable<String>(category);
    map['period'] = Variable<String>(period);
    map['tracking_type'] = Variable<String>(trackingType);
    map['unit'] = Variable<String>(unit);
    map['target'] = Variable<double>(target);
    map['start_date'] = Variable<String>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<String>(endDate);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || linkedTaskId != null) {
      map['linked_task_id'] = Variable<String>(linkedTaskId);
    }
    if (!nullToAbsent || previousGoalId != null) {
      map['previous_goal_id'] = Variable<String>(previousGoalId);
    }
    return map;
  }

  GoalDefinitionsCompanion toCompanion(bool nullToAbsent) {
    return GoalDefinitionsCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      title: Value(title),
      description: Value(description),
      category: Value(category),
      period: Value(period),
      trackingType: Value(trackingType),
      unit: Value(unit),
      target: Value(target),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      status: Value(status),
      linkedTaskId: linkedTaskId == null && nullToAbsent
          ? const Value.absent()
          : Value(linkedTaskId),
      previousGoalId: previousGoalId == null && nullToAbsent
          ? const Value.absent()
          : Value(previousGoalId),
    );
  }

  factory GoalDefinition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalDefinition(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      category: serializer.fromJson<String>(json['category']),
      period: serializer.fromJson<String>(json['period']),
      trackingType: serializer.fromJson<String>(json['trackingType']),
      unit: serializer.fromJson<String>(json['unit']),
      target: serializer.fromJson<double>(json['target']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String?>(json['endDate']),
      status: serializer.fromJson<String>(json['status']),
      linkedTaskId: serializer.fromJson<String?>(json['linkedTaskId']),
      previousGoalId: serializer.fromJson<String?>(json['previousGoalId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'category': serializer.toJson<String>(category),
      'period': serializer.toJson<String>(period),
      'trackingType': serializer.toJson<String>(trackingType),
      'unit': serializer.toJson<String>(unit),
      'target': serializer.toJson<double>(target),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String?>(endDate),
      'status': serializer.toJson<String>(status),
      'linkedTaskId': serializer.toJson<String?>(linkedTaskId),
      'previousGoalId': serializer.toJson<String?>(previousGoalId),
    };
  }

  GoalDefinition copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? title,
    String? description,
    String? category,
    String? period,
    String? trackingType,
    String? unit,
    double? target,
    String? startDate,
    Value<String?> endDate = const Value.absent(),
    String? status,
    Value<String?> linkedTaskId = const Value.absent(),
    Value<String?> previousGoalId = const Value.absent(),
  }) => GoalDefinition(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    title: title ?? this.title,
    description: description ?? this.description,
    category: category ?? this.category,
    period: period ?? this.period,
    trackingType: trackingType ?? this.trackingType,
    unit: unit ?? this.unit,
    target: target ?? this.target,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    status: status ?? this.status,
    linkedTaskId: linkedTaskId.present ? linkedTaskId.value : this.linkedTaskId,
    previousGoalId: previousGoalId.present
        ? previousGoalId.value
        : this.previousGoalId,
  );
  GoalDefinition copyWithCompanion(GoalDefinitionsCompanion data) {
    return GoalDefinition(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      category: data.category.present ? data.category.value : this.category,
      period: data.period.present ? data.period.value : this.period,
      trackingType: data.trackingType.present
          ? data.trackingType.value
          : this.trackingType,
      unit: data.unit.present ? data.unit.value : this.unit,
      target: data.target.present ? data.target.value : this.target,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
      linkedTaskId: data.linkedTaskId.present
          ? data.linkedTaskId.value
          : this.linkedTaskId,
      previousGoalId: data.previousGoalId.present
          ? data.previousGoalId.value
          : this.previousGoalId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GoalDefinition(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('period: $period, ')
          ..write('trackingType: $trackingType, ')
          ..write('unit: $unit, ')
          ..write('target: $target, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('linkedTaskId: $linkedTaskId, ')
          ..write('previousGoalId: $previousGoalId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    description,
    category,
    period,
    trackingType,
    unit,
    target,
    startDate,
    endDate,
    status,
    linkedTaskId,
    previousGoalId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalDefinition &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.title == this.title &&
          other.description == this.description &&
          other.category == this.category &&
          other.period == this.period &&
          other.trackingType == this.trackingType &&
          other.unit == this.unit &&
          other.target == this.target &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status &&
          other.linkedTaskId == this.linkedTaskId &&
          other.previousGoalId == this.previousGoalId);
}

class GoalDefinitionsCompanion extends UpdateCompanion<GoalDefinition> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> title;
  final Value<String> description;
  final Value<String> category;
  final Value<String> period;
  final Value<String> trackingType;
  final Value<String> unit;
  final Value<double> target;
  final Value<String> startDate;
  final Value<String?> endDate;
  final Value<String> status;
  final Value<String?> linkedTaskId;
  final Value<String?> previousGoalId;
  final Value<int> rowid;
  const GoalDefinitionsCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.period = const Value.absent(),
    this.trackingType = const Value.absent(),
    this.unit = const Value.absent(),
    this.target = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.linkedTaskId = const Value.absent(),
    this.previousGoalId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GoalDefinitionsCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String title,
    required String description,
    required String category,
    required String period,
    required String trackingType,
    required String unit,
    required double target,
    required String startDate,
    this.endDate = const Value.absent(),
    required String status,
    this.linkedTaskId = const Value.absent(),
    this.previousGoalId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       title = Value(title),
       description = Value(description),
       category = Value(category),
       period = Value(period),
       trackingType = Value(trackingType),
       unit = Value(unit),
       target = Value(target),
       startDate = Value(startDate),
       status = Value(status);
  static Insertable<GoalDefinition> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? category,
    Expression<String>? period,
    Expression<String>? trackingType,
    Expression<String>? unit,
    Expression<double>? target,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? status,
    Expression<String>? linkedTaskId,
    Expression<String>? previousGoalId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (period != null) 'period': period,
      if (trackingType != null) 'tracking_type': trackingType,
      if (unit != null) 'unit': unit,
      if (target != null) 'target': target,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (linkedTaskId != null) 'linked_task_id': linkedTaskId,
      if (previousGoalId != null) 'previous_goal_id': previousGoalId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GoalDefinitionsCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? title,
    Value<String>? description,
    Value<String>? category,
    Value<String>? period,
    Value<String>? trackingType,
    Value<String>? unit,
    Value<double>? target,
    Value<String>? startDate,
    Value<String?>? endDate,
    Value<String>? status,
    Value<String?>? linkedTaskId,
    Value<String?>? previousGoalId,
    Value<int>? rowid,
  }) {
    return GoalDefinitionsCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      period: period ?? this.period,
      trackingType: trackingType ?? this.trackingType,
      unit: unit ?? this.unit,
      target: target ?? this.target,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      linkedTaskId: linkedTaskId ?? this.linkedTaskId,
      previousGoalId: previousGoalId ?? this.previousGoalId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (period.present) {
      map['period'] = Variable<String>(period.value);
    }
    if (trackingType.present) {
      map['tracking_type'] = Variable<String>(trackingType.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (target.present) {
      map['target'] = Variable<double>(target.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (linkedTaskId.present) {
      map['linked_task_id'] = Variable<String>(linkedTaskId.value);
    }
    if (previousGoalId.present) {
      map['previous_goal_id'] = Variable<String>(previousGoalId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalDefinitionsCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('period: $period, ')
          ..write('trackingType: $trackingType, ')
          ..write('unit: $unit, ')
          ..write('target: $target, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('linkedTaskId: $linkedTaskId, ')
          ..write('previousGoalId: $previousGoalId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GoalMilestonesTable extends GoalMilestones
    with TableInfo<$GoalMilestonesTable, GoalMilestone> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalMilestonesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _goalIdMeta = const VerificationMeta('goalId');
  @override
  late final GeneratedColumn<String> goalId = GeneratedColumn<String>(
    'goal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<String> dueDate = GeneratedColumn<String>(
    'due_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  @override
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("completed" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    goalId,
    title,
    dueDate,
    completed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goal_milestones';
  @override
  VerificationContext validateIntegrity(
    Insertable<GoalMilestone> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('goal_id')) {
      context.handle(
        _goalIdMeta,
        goalId.isAcceptableOrUnknown(data['goal_id']!, _goalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_goalIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
      );
    } else if (isInserting) {
      context.missing(_completedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GoalMilestone map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalMilestone(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      goalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date'],
      ),
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
    );
  }

  @override
  $GoalMilestonesTable createAlias(String alias) {
    return $GoalMilestonesTable(attachedDatabase, alias);
  }
}

class GoalMilestone extends DataClass implements Insertable<GoalMilestone> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String goalId;
  final String title;
  final String? dueDate;
  final bool completed;
  const GoalMilestone({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.goalId,
    required this.title,
    this.dueDate,
    required this.completed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['goal_id'] = Variable<String>(goalId);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || dueDate != null) {
      map['due_date'] = Variable<String>(dueDate);
    }
    map['completed'] = Variable<bool>(completed);
    return map;
  }

  GoalMilestonesCompanion toCompanion(bool nullToAbsent) {
    return GoalMilestonesCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      goalId: Value(goalId),
      title: Value(title),
      dueDate: dueDate == null && nullToAbsent
          ? const Value.absent()
          : Value(dueDate),
      completed: Value(completed),
    );
  }

  factory GoalMilestone.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalMilestone(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      goalId: serializer.fromJson<String>(json['goalId']),
      title: serializer.fromJson<String>(json['title']),
      dueDate: serializer.fromJson<String?>(json['dueDate']),
      completed: serializer.fromJson<bool>(json['completed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'goalId': serializer.toJson<String>(goalId),
      'title': serializer.toJson<String>(title),
      'dueDate': serializer.toJson<String?>(dueDate),
      'completed': serializer.toJson<bool>(completed),
    };
  }

  GoalMilestone copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? goalId,
    String? title,
    Value<String?> dueDate = const Value.absent(),
    bool? completed,
  }) => GoalMilestone(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    goalId: goalId ?? this.goalId,
    title: title ?? this.title,
    dueDate: dueDate.present ? dueDate.value : this.dueDate,
    completed: completed ?? this.completed,
  );
  GoalMilestone copyWithCompanion(GoalMilestonesCompanion data) {
    return GoalMilestone(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      goalId: data.goalId.present ? data.goalId.value : this.goalId,
      title: data.title.present ? data.title.value : this.title,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      completed: data.completed.present ? data.completed.value : this.completed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GoalMilestone(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('goalId: $goalId, ')
          ..write('title: $title, ')
          ..write('dueDate: $dueDate, ')
          ..write('completed: $completed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    goalId,
    title,
    dueDate,
    completed,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalMilestone &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.goalId == this.goalId &&
          other.title == this.title &&
          other.dueDate == this.dueDate &&
          other.completed == this.completed);
}

class GoalMilestonesCompanion extends UpdateCompanion<GoalMilestone> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> goalId;
  final Value<String> title;
  final Value<String?> dueDate;
  final Value<bool> completed;
  final Value<int> rowid;
  const GoalMilestonesCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.goalId = const Value.absent(),
    this.title = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.completed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GoalMilestonesCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String goalId,
    required String title,
    this.dueDate = const Value.absent(),
    required bool completed,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       goalId = Value(goalId),
       title = Value(title),
       completed = Value(completed);
  static Insertable<GoalMilestone> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? goalId,
    Expression<String>? title,
    Expression<String>? dueDate,
    Expression<bool>? completed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (goalId != null) 'goal_id': goalId,
      if (title != null) 'title': title,
      if (dueDate != null) 'due_date': dueDate,
      if (completed != null) 'completed': completed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GoalMilestonesCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? goalId,
    Value<String>? title,
    Value<String?>? dueDate,
    Value<bool>? completed,
    Value<int>? rowid,
  }) {
    return GoalMilestonesCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      goalId: goalId ?? this.goalId,
      title: title ?? this.title,
      dueDate: dueDate ?? this.dueDate,
      completed: completed ?? this.completed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (goalId.present) {
      map['goal_id'] = Variable<String>(goalId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(dueDate.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalMilestonesCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('goalId: $goalId, ')
          ..write('title: $title, ')
          ..write('dueDate: $dueDate, ')
          ..write('completed: $completed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GoalProgressEntriesTable extends GoalProgressEntries
    with TableInfo<$GoalProgressEntriesTable, GoalProgressEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalProgressEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _goalIdMeta = const VerificationMeta('goalId');
  @override
  late final GeneratedColumn<String> goalId = GeneratedColumn<String>(
    'goal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entryTypeMeta = const VerificationMeta(
    'entryType',
  );
  @override
  late final GeneratedColumn<String> entryType = GeneratedColumn<String>(
    'entry_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    goalId,
    date,
    amount,
    entryType,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'goal_progress_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<GoalProgressEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('goal_id')) {
      context.handle(
        _goalIdMeta,
        goalId.isAcceptableOrUnknown(data['goal_id']!, _goalIdMeta),
      );
    } else if (isInserting) {
      context.missing(_goalIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('entry_type')) {
      context.handle(
        _entryTypeMeta,
        entryType.isAcceptableOrUnknown(data['entry_type']!, _entryTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entryTypeMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GoalProgressEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalProgressEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      goalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goal_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      entryType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_type'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $GoalProgressEntriesTable createAlias(String alias) {
    return $GoalProgressEntriesTable(attachedDatabase, alias);
  }
}

class GoalProgressEntry extends DataClass
    implements Insertable<GoalProgressEntry> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String goalId;
  final String date;
  final double amount;
  final String entryType;
  final String notes;
  const GoalProgressEntry({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.goalId,
    required this.date,
    required this.amount,
    required this.entryType,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['goal_id'] = Variable<String>(goalId);
    map['date'] = Variable<String>(date);
    map['amount'] = Variable<double>(amount);
    map['entry_type'] = Variable<String>(entryType);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  GoalProgressEntriesCompanion toCompanion(bool nullToAbsent) {
    return GoalProgressEntriesCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      goalId: Value(goalId),
      date: Value(date),
      amount: Value(amount),
      entryType: Value(entryType),
      notes: Value(notes),
    );
  }

  factory GoalProgressEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalProgressEntry(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      goalId: serializer.fromJson<String>(json['goalId']),
      date: serializer.fromJson<String>(json['date']),
      amount: serializer.fromJson<double>(json['amount']),
      entryType: serializer.fromJson<String>(json['entryType']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'goalId': serializer.toJson<String>(goalId),
      'date': serializer.toJson<String>(date),
      'amount': serializer.toJson<double>(amount),
      'entryType': serializer.toJson<String>(entryType),
      'notes': serializer.toJson<String>(notes),
    };
  }

  GoalProgressEntry copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? goalId,
    String? date,
    double? amount,
    String? entryType,
    String? notes,
  }) => GoalProgressEntry(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    goalId: goalId ?? this.goalId,
    date: date ?? this.date,
    amount: amount ?? this.amount,
    entryType: entryType ?? this.entryType,
    notes: notes ?? this.notes,
  );
  GoalProgressEntry copyWithCompanion(GoalProgressEntriesCompanion data) {
    return GoalProgressEntry(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      goalId: data.goalId.present ? data.goalId.value : this.goalId,
      date: data.date.present ? data.date.value : this.date,
      amount: data.amount.present ? data.amount.value : this.amount,
      entryType: data.entryType.present ? data.entryType.value : this.entryType,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GoalProgressEntry(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('goalId: $goalId, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('entryType: $entryType, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    goalId,
    date,
    amount,
    entryType,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalProgressEntry &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.goalId == this.goalId &&
          other.date == this.date &&
          other.amount == this.amount &&
          other.entryType == this.entryType &&
          other.notes == this.notes);
}

class GoalProgressEntriesCompanion extends UpdateCompanion<GoalProgressEntry> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> goalId;
  final Value<String> date;
  final Value<double> amount;
  final Value<String> entryType;
  final Value<String> notes;
  final Value<int> rowid;
  const GoalProgressEntriesCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.goalId = const Value.absent(),
    this.date = const Value.absent(),
    this.amount = const Value.absent(),
    this.entryType = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GoalProgressEntriesCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String goalId,
    required String date,
    required double amount,
    required String entryType,
    required String notes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       goalId = Value(goalId),
       date = Value(date),
       amount = Value(amount),
       entryType = Value(entryType),
       notes = Value(notes);
  static Insertable<GoalProgressEntry> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? goalId,
    Expression<String>? date,
    Expression<double>? amount,
    Expression<String>? entryType,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (goalId != null) 'goal_id': goalId,
      if (date != null) 'date': date,
      if (amount != null) 'amount': amount,
      if (entryType != null) 'entry_type': entryType,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GoalProgressEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? goalId,
    Value<String>? date,
    Value<double>? amount,
    Value<String>? entryType,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return GoalProgressEntriesCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      goalId: goalId ?? this.goalId,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      entryType: entryType ?? this.entryType,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (goalId.present) {
      map['goal_id'] = Variable<String>(goalId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (entryType.present) {
      map['entry_type'] = Variable<String>(entryType.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalProgressEntriesCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('goalId: $goalId, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('entryType: $entryType, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FocusSessionsTable extends FocusSessions
    with TableInfo<$FocusSessionsTable, FocusSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FocusSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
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
  static const VerificationMeta _plannedSecondsMeta = const VerificationMeta(
    'plannedSeconds',
  );
  @override
  late final GeneratedColumn<int> plannedSeconds = GeneratedColumn<int>(
    'planned_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accumulatedSecondsMeta =
      const VerificationMeta('accumulatedSeconds');
  @override
  late final GeneratedColumn<int> accumulatedSeconds = GeneratedColumn<int>(
    'accumulated_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _runningSinceUtcMeta = const VerificationMeta(
    'runningSinceUtc',
  );
  @override
  late final GeneratedColumn<int> runningSinceUtc = GeneratedColumn<int>(
    'running_since_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endedAtUtcMeta = const VerificationMeta(
    'endedAtUtc',
  );
  @override
  late final GeneratedColumn<int> endedAtUtc = GeneratedColumn<int>(
    'ended_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _taskIdMeta = const VerificationMeta('taskId');
  @override
  late final GeneratedColumn<String> taskId = GeneratedColumn<String>(
    'task_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distractionsJsonMeta = const VerificationMeta(
    'distractionsJson',
  );
  @override
  late final GeneratedColumn<String> distractionsJson = GeneratedColumn<String>(
    'distractions_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    category,
    mode,
    status,
    plannedSeconds,
    accumulatedSeconds,
    startedAtUtc,
    runningSinceUtc,
    endedAtUtc,
    taskId,
    distractionsJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FocusSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('planned_seconds')) {
      context.handle(
        _plannedSecondsMeta,
        plannedSeconds.isAcceptableOrUnknown(
          data['planned_seconds']!,
          _plannedSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedSecondsMeta);
    }
    if (data.containsKey('accumulated_seconds')) {
      context.handle(
        _accumulatedSecondsMeta,
        accumulatedSeconds.isAcceptableOrUnknown(
          data['accumulated_seconds']!,
          _accumulatedSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accumulatedSecondsMeta);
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
    if (data.containsKey('running_since_utc')) {
      context.handle(
        _runningSinceUtcMeta,
        runningSinceUtc.isAcceptableOrUnknown(
          data['running_since_utc']!,
          _runningSinceUtcMeta,
        ),
      );
    }
    if (data.containsKey('ended_at_utc')) {
      context.handle(
        _endedAtUtcMeta,
        endedAtUtc.isAcceptableOrUnknown(
          data['ended_at_utc']!,
          _endedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('task_id')) {
      context.handle(
        _taskIdMeta,
        taskId.isAcceptableOrUnknown(data['task_id']!, _taskIdMeta),
      );
    }
    if (data.containsKey('distractions_json')) {
      context.handle(
        _distractionsJsonMeta,
        distractionsJson.isAcceptableOrUnknown(
          data['distractions_json']!,
          _distractionsJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distractionsJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FocusSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      plannedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}planned_seconds'],
      )!,
      accumulatedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accumulated_seconds'],
      )!,
      startedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at_utc'],
      )!,
      runningSinceUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}running_since_utc'],
      ),
      endedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ended_at_utc'],
      ),
      taskId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}task_id'],
      ),
      distractionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}distractions_json'],
      )!,
    );
  }

  @override
  $FocusSessionsTable createAlias(String alias) {
    return $FocusSessionsTable(attachedDatabase, alias);
  }
}

class FocusSession extends DataClass implements Insertable<FocusSession> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String title;
  final String category;
  final String mode;
  final String status;
  final int plannedSeconds;
  final int accumulatedSeconds;
  final int startedAtUtc;
  final int? runningSinceUtc;
  final int? endedAtUtc;
  final String? taskId;
  final String distractionsJson;
  const FocusSession({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.title,
    required this.category,
    required this.mode,
    required this.status,
    required this.plannedSeconds,
    required this.accumulatedSeconds,
    required this.startedAtUtc,
    this.runningSinceUtc,
    this.endedAtUtc,
    this.taskId,
    required this.distractionsJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['title'] = Variable<String>(title);
    map['category'] = Variable<String>(category);
    map['mode'] = Variable<String>(mode);
    map['status'] = Variable<String>(status);
    map['planned_seconds'] = Variable<int>(plannedSeconds);
    map['accumulated_seconds'] = Variable<int>(accumulatedSeconds);
    map['started_at_utc'] = Variable<int>(startedAtUtc);
    if (!nullToAbsent || runningSinceUtc != null) {
      map['running_since_utc'] = Variable<int>(runningSinceUtc);
    }
    if (!nullToAbsent || endedAtUtc != null) {
      map['ended_at_utc'] = Variable<int>(endedAtUtc);
    }
    if (!nullToAbsent || taskId != null) {
      map['task_id'] = Variable<String>(taskId);
    }
    map['distractions_json'] = Variable<String>(distractionsJson);
    return map;
  }

  FocusSessionsCompanion toCompanion(bool nullToAbsent) {
    return FocusSessionsCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      title: Value(title),
      category: Value(category),
      mode: Value(mode),
      status: Value(status),
      plannedSeconds: Value(plannedSeconds),
      accumulatedSeconds: Value(accumulatedSeconds),
      startedAtUtc: Value(startedAtUtc),
      runningSinceUtc: runningSinceUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(runningSinceUtc),
      endedAtUtc: endedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAtUtc),
      taskId: taskId == null && nullToAbsent
          ? const Value.absent()
          : Value(taskId),
      distractionsJson: Value(distractionsJson),
    );
  }

  factory FocusSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusSession(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String>(json['category']),
      mode: serializer.fromJson<String>(json['mode']),
      status: serializer.fromJson<String>(json['status']),
      plannedSeconds: serializer.fromJson<int>(json['plannedSeconds']),
      accumulatedSeconds: serializer.fromJson<int>(json['accumulatedSeconds']),
      startedAtUtc: serializer.fromJson<int>(json['startedAtUtc']),
      runningSinceUtc: serializer.fromJson<int?>(json['runningSinceUtc']),
      endedAtUtc: serializer.fromJson<int?>(json['endedAtUtc']),
      taskId: serializer.fromJson<String?>(json['taskId']),
      distractionsJson: serializer.fromJson<String>(json['distractionsJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String>(category),
      'mode': serializer.toJson<String>(mode),
      'status': serializer.toJson<String>(status),
      'plannedSeconds': serializer.toJson<int>(plannedSeconds),
      'accumulatedSeconds': serializer.toJson<int>(accumulatedSeconds),
      'startedAtUtc': serializer.toJson<int>(startedAtUtc),
      'runningSinceUtc': serializer.toJson<int?>(runningSinceUtc),
      'endedAtUtc': serializer.toJson<int?>(endedAtUtc),
      'taskId': serializer.toJson<String?>(taskId),
      'distractionsJson': serializer.toJson<String>(distractionsJson),
    };
  }

  FocusSession copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? title,
    String? category,
    String? mode,
    String? status,
    int? plannedSeconds,
    int? accumulatedSeconds,
    int? startedAtUtc,
    Value<int?> runningSinceUtc = const Value.absent(),
    Value<int?> endedAtUtc = const Value.absent(),
    Value<String?> taskId = const Value.absent(),
    String? distractionsJson,
  }) => FocusSession(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    title: title ?? this.title,
    category: category ?? this.category,
    mode: mode ?? this.mode,
    status: status ?? this.status,
    plannedSeconds: plannedSeconds ?? this.plannedSeconds,
    accumulatedSeconds: accumulatedSeconds ?? this.accumulatedSeconds,
    startedAtUtc: startedAtUtc ?? this.startedAtUtc,
    runningSinceUtc: runningSinceUtc.present
        ? runningSinceUtc.value
        : this.runningSinceUtc,
    endedAtUtc: endedAtUtc.present ? endedAtUtc.value : this.endedAtUtc,
    taskId: taskId.present ? taskId.value : this.taskId,
    distractionsJson: distractionsJson ?? this.distractionsJson,
  );
  FocusSession copyWithCompanion(FocusSessionsCompanion data) {
    return FocusSession(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
      mode: data.mode.present ? data.mode.value : this.mode,
      status: data.status.present ? data.status.value : this.status,
      plannedSeconds: data.plannedSeconds.present
          ? data.plannedSeconds.value
          : this.plannedSeconds,
      accumulatedSeconds: data.accumulatedSeconds.present
          ? data.accumulatedSeconds.value
          : this.accumulatedSeconds,
      startedAtUtc: data.startedAtUtc.present
          ? data.startedAtUtc.value
          : this.startedAtUtc,
      runningSinceUtc: data.runningSinceUtc.present
          ? data.runningSinceUtc.value
          : this.runningSinceUtc,
      endedAtUtc: data.endedAtUtc.present
          ? data.endedAtUtc.value
          : this.endedAtUtc,
      taskId: data.taskId.present ? data.taskId.value : this.taskId,
      distractionsJson: data.distractionsJson.present
          ? data.distractionsJson.value
          : this.distractionsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusSession(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('mode: $mode, ')
          ..write('status: $status, ')
          ..write('plannedSeconds: $plannedSeconds, ')
          ..write('accumulatedSeconds: $accumulatedSeconds, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('runningSinceUtc: $runningSinceUtc, ')
          ..write('endedAtUtc: $endedAtUtc, ')
          ..write('taskId: $taskId, ')
          ..write('distractionsJson: $distractionsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    category,
    mode,
    status,
    plannedSeconds,
    accumulatedSeconds,
    startedAtUtc,
    runningSinceUtc,
    endedAtUtc,
    taskId,
    distractionsJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusSession &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.title == this.title &&
          other.category == this.category &&
          other.mode == this.mode &&
          other.status == this.status &&
          other.plannedSeconds == this.plannedSeconds &&
          other.accumulatedSeconds == this.accumulatedSeconds &&
          other.startedAtUtc == this.startedAtUtc &&
          other.runningSinceUtc == this.runningSinceUtc &&
          other.endedAtUtc == this.endedAtUtc &&
          other.taskId == this.taskId &&
          other.distractionsJson == this.distractionsJson);
}

class FocusSessionsCompanion extends UpdateCompanion<FocusSession> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> title;
  final Value<String> category;
  final Value<String> mode;
  final Value<String> status;
  final Value<int> plannedSeconds;
  final Value<int> accumulatedSeconds;
  final Value<int> startedAtUtc;
  final Value<int?> runningSinceUtc;
  final Value<int?> endedAtUtc;
  final Value<String?> taskId;
  final Value<String> distractionsJson;
  final Value<int> rowid;
  const FocusSessionsCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
    this.mode = const Value.absent(),
    this.status = const Value.absent(),
    this.plannedSeconds = const Value.absent(),
    this.accumulatedSeconds = const Value.absent(),
    this.startedAtUtc = const Value.absent(),
    this.runningSinceUtc = const Value.absent(),
    this.endedAtUtc = const Value.absent(),
    this.taskId = const Value.absent(),
    this.distractionsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FocusSessionsCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String title,
    required String category,
    required String mode,
    required String status,
    required int plannedSeconds,
    required int accumulatedSeconds,
    required int startedAtUtc,
    this.runningSinceUtc = const Value.absent(),
    this.endedAtUtc = const Value.absent(),
    this.taskId = const Value.absent(),
    required String distractionsJson,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       title = Value(title),
       category = Value(category),
       mode = Value(mode),
       status = Value(status),
       plannedSeconds = Value(plannedSeconds),
       accumulatedSeconds = Value(accumulatedSeconds),
       startedAtUtc = Value(startedAtUtc),
       distractionsJson = Value(distractionsJson);
  static Insertable<FocusSession> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? title,
    Expression<String>? category,
    Expression<String>? mode,
    Expression<String>? status,
    Expression<int>? plannedSeconds,
    Expression<int>? accumulatedSeconds,
    Expression<int>? startedAtUtc,
    Expression<int>? runningSinceUtc,
    Expression<int>? endedAtUtc,
    Expression<String>? taskId,
    Expression<String>? distractionsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
      if (mode != null) 'mode': mode,
      if (status != null) 'status': status,
      if (plannedSeconds != null) 'planned_seconds': plannedSeconds,
      if (accumulatedSeconds != null) 'accumulated_seconds': accumulatedSeconds,
      if (startedAtUtc != null) 'started_at_utc': startedAtUtc,
      if (runningSinceUtc != null) 'running_since_utc': runningSinceUtc,
      if (endedAtUtc != null) 'ended_at_utc': endedAtUtc,
      if (taskId != null) 'task_id': taskId,
      if (distractionsJson != null) 'distractions_json': distractionsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FocusSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? title,
    Value<String>? category,
    Value<String>? mode,
    Value<String>? status,
    Value<int>? plannedSeconds,
    Value<int>? accumulatedSeconds,
    Value<int>? startedAtUtc,
    Value<int?>? runningSinceUtc,
    Value<int?>? endedAtUtc,
    Value<String?>? taskId,
    Value<String>? distractionsJson,
    Value<int>? rowid,
  }) {
    return FocusSessionsCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      title: title ?? this.title,
      category: category ?? this.category,
      mode: mode ?? this.mode,
      status: status ?? this.status,
      plannedSeconds: plannedSeconds ?? this.plannedSeconds,
      accumulatedSeconds: accumulatedSeconds ?? this.accumulatedSeconds,
      startedAtUtc: startedAtUtc ?? this.startedAtUtc,
      runningSinceUtc: runningSinceUtc ?? this.runningSinceUtc,
      endedAtUtc: endedAtUtc ?? this.endedAtUtc,
      taskId: taskId ?? this.taskId,
      distractionsJson: distractionsJson ?? this.distractionsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (plannedSeconds.present) {
      map['planned_seconds'] = Variable<int>(plannedSeconds.value);
    }
    if (accumulatedSeconds.present) {
      map['accumulated_seconds'] = Variable<int>(accumulatedSeconds.value);
    }
    if (startedAtUtc.present) {
      map['started_at_utc'] = Variable<int>(startedAtUtc.value);
    }
    if (runningSinceUtc.present) {
      map['running_since_utc'] = Variable<int>(runningSinceUtc.value);
    }
    if (endedAtUtc.present) {
      map['ended_at_utc'] = Variable<int>(endedAtUtc.value);
    }
    if (taskId.present) {
      map['task_id'] = Variable<String>(taskId.value);
    }
    if (distractionsJson.present) {
      map['distractions_json'] = Variable<String>(distractionsJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusSessionsCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('category: $category, ')
          ..write('mode: $mode, ')
          ..write('status: $status, ')
          ..write('plannedSeconds: $plannedSeconds, ')
          ..write('accumulatedSeconds: $accumulatedSeconds, ')
          ..write('startedAtUtc: $startedAtUtc, ')
          ..write('runningSinceUtc: $runningSinceUtc, ')
          ..write('endedAtUtc: $endedAtUtc, ')
          ..write('taskId: $taskId, ')
          ..write('distractionsJson: $distractionsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FocusTargetsTable extends FocusTargets
    with TableInfo<$FocusTargetsTable, FocusTarget> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FocusTargetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _periodMeta = const VerificationMeta('period');
  @override
  late final GeneratedColumn<String> period = GeneratedColumn<String>(
    'period',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetMinutesMeta = const VerificationMeta(
    'targetMinutes',
  );
  @override
  late final GeneratedColumn<int> targetMinutes = GeneratedColumn<int>(
    'target_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    period,
    targetMinutes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'focus_targets';
  @override
  VerificationContext validateIntegrity(
    Insertable<FocusTarget> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('period')) {
      context.handle(
        _periodMeta,
        period.isAcceptableOrUnknown(data['period']!, _periodMeta),
      );
    } else if (isInserting) {
      context.missing(_periodMeta);
    }
    if (data.containsKey('target_minutes')) {
      context.handle(
        _targetMinutesMeta,
        targetMinutes.isAcceptableOrUnknown(
          data['target_minutes']!,
          _targetMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetMinutesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FocusTarget map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FocusTarget(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      period: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}period'],
      )!,
      targetMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_minutes'],
      )!,
    );
  }

  @override
  $FocusTargetsTable createAlias(String alias) {
    return $FocusTargetsTable(attachedDatabase, alias);
  }
}

class FocusTarget extends DataClass implements Insertable<FocusTarget> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String period;
  final int targetMinutes;
  const FocusTarget({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.period,
    required this.targetMinutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['period'] = Variable<String>(period);
    map['target_minutes'] = Variable<int>(targetMinutes);
    return map;
  }

  FocusTargetsCompanion toCompanion(bool nullToAbsent) {
    return FocusTargetsCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      period: Value(period),
      targetMinutes: Value(targetMinutes),
    );
  }

  factory FocusTarget.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FocusTarget(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      period: serializer.fromJson<String>(json['period']),
      targetMinutes: serializer.fromJson<int>(json['targetMinutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'period': serializer.toJson<String>(period),
      'targetMinutes': serializer.toJson<int>(targetMinutes),
    };
  }

  FocusTarget copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? period,
    int? targetMinutes,
  }) => FocusTarget(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    period: period ?? this.period,
    targetMinutes: targetMinutes ?? this.targetMinutes,
  );
  FocusTarget copyWithCompanion(FocusTargetsCompanion data) {
    return FocusTarget(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      period: data.period.present ? data.period.value : this.period,
      targetMinutes: data.targetMinutes.present
          ? data.targetMinutes.value
          : this.targetMinutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FocusTarget(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('period: $period, ')
          ..write('targetMinutes: $targetMinutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    period,
    targetMinutes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FocusTarget &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.period == this.period &&
          other.targetMinutes == this.targetMinutes);
}

class FocusTargetsCompanion extends UpdateCompanion<FocusTarget> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> period;
  final Value<int> targetMinutes;
  final Value<int> rowid;
  const FocusTargetsCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.period = const Value.absent(),
    this.targetMinutes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FocusTargetsCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String period,
    required int targetMinutes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       period = Value(period),
       targetMinutes = Value(targetMinutes);
  static Insertable<FocusTarget> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? period,
    Expression<int>? targetMinutes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (period != null) 'period': period,
      if (targetMinutes != null) 'target_minutes': targetMinutes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FocusTargetsCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? period,
    Value<int>? targetMinutes,
    Value<int>? rowid,
  }) {
    return FocusTargetsCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      period: period ?? this.period,
      targetMinutes: targetMinutes ?? this.targetMinutes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (period.present) {
      map['period'] = Variable<String>(period.value);
    }
    if (targetMinutes.present) {
      map['target_minutes'] = Variable<int>(targetMinutes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FocusTargetsCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('period: $period, ')
          ..write('targetMinutes: $targetMinutes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicProfilesTable extends AcademicProfiles
    with TableInfo<$AcademicProfilesTable, AcademicProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _programMeta = const VerificationMeta(
    'program',
  );
  @override
  late final GeneratedColumn<String> program = GeneratedColumn<String>(
    'program',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    program,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('program')) {
      context.handle(
        _programMeta,
        program.isAcceptableOrUnknown(data['program']!, _programMeta),
      );
    } else if (isInserting) {
      context.missing(_programMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicProfile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      program: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}program'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $AcademicProfilesTable createAlias(String alias) {
    return $AcademicProfilesTable(attachedDatabase, alias);
  }
}

class AcademicProfile extends DataClass implements Insertable<AcademicProfile> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String title;
  final String program;
  final String notes;
  const AcademicProfile({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.title,
    required this.program,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['title'] = Variable<String>(title);
    map['program'] = Variable<String>(program);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  AcademicProfilesCompanion toCompanion(bool nullToAbsent) {
    return AcademicProfilesCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      title: Value(title),
      program: Value(program),
      notes: Value(notes),
    );
  }

  factory AcademicProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicProfile(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      title: serializer.fromJson<String>(json['title']),
      program: serializer.fromJson<String>(json['program']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'title': serializer.toJson<String>(title),
      'program': serializer.toJson<String>(program),
      'notes': serializer.toJson<String>(notes),
    };
  }

  AcademicProfile copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? title,
    String? program,
    String? notes,
  }) => AcademicProfile(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    title: title ?? this.title,
    program: program ?? this.program,
    notes: notes ?? this.notes,
  );
  AcademicProfile copyWithCompanion(AcademicProfilesCompanion data) {
    return AcademicProfile(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      title: data.title.present ? data.title.value : this.title,
      program: data.program.present ? data.program.value : this.program,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicProfile(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('program: $program, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    program,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicProfile &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.title == this.title &&
          other.program == this.program &&
          other.notes == this.notes);
}

class AcademicProfilesCompanion extends UpdateCompanion<AcademicProfile> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> title;
  final Value<String> program;
  final Value<String> notes;
  final Value<int> rowid;
  const AcademicProfilesCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.title = const Value.absent(),
    this.program = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicProfilesCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String title,
    required String program,
    required String notes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       title = Value(title),
       program = Value(program),
       notes = Value(notes);
  static Insertable<AcademicProfile> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? title,
    Expression<String>? program,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (title != null) 'title': title,
      if (program != null) 'program': program,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? title,
    Value<String>? program,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return AcademicProfilesCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      title: title ?? this.title,
      program: program ?? this.program,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (program.present) {
      map['program'] = Variable<String>(program.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicProfilesCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('program: $program, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicSemestersTable extends AcademicSemesters
    with TableInfo<$AcademicSemestersTable, AcademicSemester> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicSemestersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    profileId,
    startDate,
    endDate,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_semesters';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicSemester> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicSemester map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicSemester(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $AcademicSemestersTable createAlias(String alias) {
    return $AcademicSemestersTable(attachedDatabase, alias);
  }
}

class AcademicSemester extends DataClass
    implements Insertable<AcademicSemester> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String title;
  final String profileId;
  final String startDate;
  final String endDate;
  final String status;
  const AcademicSemester({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.title,
    required this.profileId,
    required this.startDate,
    required this.endDate,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['title'] = Variable<String>(title);
    map['profile_id'] = Variable<String>(profileId);
    map['start_date'] = Variable<String>(startDate);
    map['end_date'] = Variable<String>(endDate);
    map['status'] = Variable<String>(status);
    return map;
  }

  AcademicSemestersCompanion toCompanion(bool nullToAbsent) {
    return AcademicSemestersCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      title: Value(title),
      profileId: Value(profileId),
      startDate: Value(startDate),
      endDate: Value(endDate),
      status: Value(status),
    );
  }

  factory AcademicSemester.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicSemester(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      title: serializer.fromJson<String>(json['title']),
      profileId: serializer.fromJson<String>(json['profileId']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String>(json['endDate']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'title': serializer.toJson<String>(title),
      'profileId': serializer.toJson<String>(profileId),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String>(endDate),
      'status': serializer.toJson<String>(status),
    };
  }

  AcademicSemester copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? title,
    String? profileId,
    String? startDate,
    String? endDate,
    String? status,
  }) => AcademicSemester(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    title: title ?? this.title,
    profileId: profileId ?? this.profileId,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    status: status ?? this.status,
  );
  AcademicSemester copyWithCompanion(AcademicSemestersCompanion data) {
    return AcademicSemester(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      title: data.title.present ? data.title.value : this.title,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicSemester(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('profileId: $profileId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    profileId,
    startDate,
    endDate,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicSemester &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.title == this.title &&
          other.profileId == this.profileId &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.status == this.status);
}

class AcademicSemestersCompanion extends UpdateCompanion<AcademicSemester> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> title;
  final Value<String> profileId;
  final Value<String> startDate;
  final Value<String> endDate;
  final Value<String> status;
  final Value<int> rowid;
  const AcademicSemestersCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.title = const Value.absent(),
    this.profileId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicSemestersCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String title,
    required String profileId,
    required String startDate,
    required String endDate,
    required String status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       title = Value(title),
       profileId = Value(profileId),
       startDate = Value(startDate),
       endDate = Value(endDate),
       status = Value(status);
  static Insertable<AcademicSemester> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? title,
    Expression<String>? profileId,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (title != null) 'title': title,
      if (profileId != null) 'profile_id': profileId,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicSemestersCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? title,
    Value<String>? profileId,
    Value<String>? startDate,
    Value<String>? endDate,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return AcademicSemestersCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      title: title ?? this.title,
      profileId: profileId ?? this.profileId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicSemestersCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('profileId: $profileId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicSubjectsTable extends AcademicSubjects
    with TableInfo<$AcademicSubjectsTable, AcademicSubject> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicSubjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _semesterIdMeta = const VerificationMeta(
    'semesterId',
  );
  @override
  late final GeneratedColumn<String> semesterId = GeneratedColumn<String>(
    'semester_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _creditsMeta = const VerificationMeta(
    'credits',
  );
  @override
  late final GeneratedColumn<double> credits = GeneratedColumn<double>(
    'credits',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetMeta = const VerificationMeta('target');
  @override
  late final GeneratedColumn<double> target = GeneratedColumn<double>(
    'target',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    semesterId,
    code,
    credits,
    target,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_subjects';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicSubject> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('semester_id')) {
      context.handle(
        _semesterIdMeta,
        semesterId.isAcceptableOrUnknown(data['semester_id']!, _semesterIdMeta),
      );
    } else if (isInserting) {
      context.missing(_semesterIdMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('credits')) {
      context.handle(
        _creditsMeta,
        credits.isAcceptableOrUnknown(data['credits']!, _creditsMeta),
      );
    } else if (isInserting) {
      context.missing(_creditsMeta);
    }
    if (data.containsKey('target')) {
      context.handle(
        _targetMeta,
        target.isAcceptableOrUnknown(data['target']!, _targetMeta),
      );
    } else if (isInserting) {
      context.missing(_targetMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicSubject map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicSubject(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      semesterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}semester_id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      credits: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credits'],
      )!,
      target: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target'],
      )!,
    );
  }

  @override
  $AcademicSubjectsTable createAlias(String alias) {
    return $AcademicSubjectsTable(attachedDatabase, alias);
  }
}

class AcademicSubject extends DataClass implements Insertable<AcademicSubject> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String title;
  final String semesterId;
  final String code;
  final double credits;
  final double target;
  const AcademicSubject({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.title,
    required this.semesterId,
    required this.code,
    required this.credits,
    required this.target,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['title'] = Variable<String>(title);
    map['semester_id'] = Variable<String>(semesterId);
    map['code'] = Variable<String>(code);
    map['credits'] = Variable<double>(credits);
    map['target'] = Variable<double>(target);
    return map;
  }

  AcademicSubjectsCompanion toCompanion(bool nullToAbsent) {
    return AcademicSubjectsCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      title: Value(title),
      semesterId: Value(semesterId),
      code: Value(code),
      credits: Value(credits),
      target: Value(target),
    );
  }

  factory AcademicSubject.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicSubject(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      title: serializer.fromJson<String>(json['title']),
      semesterId: serializer.fromJson<String>(json['semesterId']),
      code: serializer.fromJson<String>(json['code']),
      credits: serializer.fromJson<double>(json['credits']),
      target: serializer.fromJson<double>(json['target']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'title': serializer.toJson<String>(title),
      'semesterId': serializer.toJson<String>(semesterId),
      'code': serializer.toJson<String>(code),
      'credits': serializer.toJson<double>(credits),
      'target': serializer.toJson<double>(target),
    };
  }

  AcademicSubject copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? title,
    String? semesterId,
    String? code,
    double? credits,
    double? target,
  }) => AcademicSubject(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    title: title ?? this.title,
    semesterId: semesterId ?? this.semesterId,
    code: code ?? this.code,
    credits: credits ?? this.credits,
    target: target ?? this.target,
  );
  AcademicSubject copyWithCompanion(AcademicSubjectsCompanion data) {
    return AcademicSubject(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      title: data.title.present ? data.title.value : this.title,
      semesterId: data.semesterId.present
          ? data.semesterId.value
          : this.semesterId,
      code: data.code.present ? data.code.value : this.code,
      credits: data.credits.present ? data.credits.value : this.credits,
      target: data.target.present ? data.target.value : this.target,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicSubject(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('semesterId: $semesterId, ')
          ..write('code: $code, ')
          ..write('credits: $credits, ')
          ..write('target: $target')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    title,
    semesterId,
    code,
    credits,
    target,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicSubject &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.title == this.title &&
          other.semesterId == this.semesterId &&
          other.code == this.code &&
          other.credits == this.credits &&
          other.target == this.target);
}

class AcademicSubjectsCompanion extends UpdateCompanion<AcademicSubject> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> title;
  final Value<String> semesterId;
  final Value<String> code;
  final Value<double> credits;
  final Value<double> target;
  final Value<int> rowid;
  const AcademicSubjectsCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.title = const Value.absent(),
    this.semesterId = const Value.absent(),
    this.code = const Value.absent(),
    this.credits = const Value.absent(),
    this.target = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicSubjectsCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String title,
    required String semesterId,
    required String code,
    required double credits,
    required double target,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       title = Value(title),
       semesterId = Value(semesterId),
       code = Value(code),
       credits = Value(credits),
       target = Value(target);
  static Insertable<AcademicSubject> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? title,
    Expression<String>? semesterId,
    Expression<String>? code,
    Expression<double>? credits,
    Expression<double>? target,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (title != null) 'title': title,
      if (semesterId != null) 'semester_id': semesterId,
      if (code != null) 'code': code,
      if (credits != null) 'credits': credits,
      if (target != null) 'target': target,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicSubjectsCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? title,
    Value<String>? semesterId,
    Value<String>? code,
    Value<double>? credits,
    Value<double>? target,
    Value<int>? rowid,
  }) {
    return AcademicSubjectsCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      title: title ?? this.title,
      semesterId: semesterId ?? this.semesterId,
      code: code ?? this.code,
      credits: credits ?? this.credits,
      target: target ?? this.target,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (semesterId.present) {
      map['semester_id'] = Variable<String>(semesterId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (credits.present) {
      map['credits'] = Variable<double>(credits.value);
    }
    if (target.present) {
      map['target'] = Variable<double>(target.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicSubjectsCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('title: $title, ')
          ..write('semesterId: $semesterId, ')
          ..write('code: $code, ')
          ..write('credits: $credits, ')
          ..write('target: $target, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicAttendanceTable extends AcademicAttendance
    with TableInfo<$AcademicAttendanceTable, AcademicAttendanceRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicAttendanceTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heldMeta = const VerificationMeta('held');
  @override
  late final GeneratedColumn<int> held = GeneratedColumn<int>(
    'held',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attendedMeta = const VerificationMeta(
    'attended',
  );
  @override
  late final GeneratedColumn<int> attended = GeneratedColumn<int>(
    'attended',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    date,
    held,
    attended,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_attendance';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicAttendanceRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('held')) {
      context.handle(
        _heldMeta,
        held.isAcceptableOrUnknown(data['held']!, _heldMeta),
      );
    } else if (isInserting) {
      context.missing(_heldMeta);
    }
    if (data.containsKey('attended')) {
      context.handle(
        _attendedMeta,
        attended.isAcceptableOrUnknown(data['attended']!, _attendedMeta),
      );
    } else if (isInserting) {
      context.missing(_attendedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicAttendanceRecord map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicAttendanceRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      held: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}held'],
      )!,
      attended: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attended'],
      )!,
    );
  }

  @override
  $AcademicAttendanceTable createAlias(String alias) {
    return $AcademicAttendanceTable(attachedDatabase, alias);
  }
}

class AcademicAttendanceRecord extends DataClass
    implements Insertable<AcademicAttendanceRecord> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String subjectId;
  final String date;
  final int held;
  final int attended;
  const AcademicAttendanceRecord({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.subjectId,
    required this.date,
    required this.held,
    required this.attended,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['subject_id'] = Variable<String>(subjectId);
    map['date'] = Variable<String>(date);
    map['held'] = Variable<int>(held);
    map['attended'] = Variable<int>(attended);
    return map;
  }

  AcademicAttendanceCompanion toCompanion(bool nullToAbsent) {
    return AcademicAttendanceCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      subjectId: Value(subjectId),
      date: Value(date),
      held: Value(held),
      attended: Value(attended),
    );
  }

  factory AcademicAttendanceRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicAttendanceRecord(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      subjectId: serializer.fromJson<String>(json['subjectId']),
      date: serializer.fromJson<String>(json['date']),
      held: serializer.fromJson<int>(json['held']),
      attended: serializer.fromJson<int>(json['attended']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'subjectId': serializer.toJson<String>(subjectId),
      'date': serializer.toJson<String>(date),
      'held': serializer.toJson<int>(held),
      'attended': serializer.toJson<int>(attended),
    };
  }

  AcademicAttendanceRecord copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? subjectId,
    String? date,
    int? held,
    int? attended,
  }) => AcademicAttendanceRecord(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    subjectId: subjectId ?? this.subjectId,
    date: date ?? this.date,
    held: held ?? this.held,
    attended: attended ?? this.attended,
  );
  AcademicAttendanceRecord copyWithCompanion(AcademicAttendanceCompanion data) {
    return AcademicAttendanceRecord(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      date: data.date.present ? data.date.value : this.date,
      held: data.held.present ? data.held.value : this.held,
      attended: data.attended.present ? data.attended.value : this.attended,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicAttendanceRecord(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('date: $date, ')
          ..write('held: $held, ')
          ..write('attended: $attended')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    date,
    held,
    attended,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicAttendanceRecord &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.subjectId == this.subjectId &&
          other.date == this.date &&
          other.held == this.held &&
          other.attended == this.attended);
}

class AcademicAttendanceCompanion
    extends UpdateCompanion<AcademicAttendanceRecord> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> subjectId;
  final Value<String> date;
  final Value<int> held;
  final Value<int> attended;
  final Value<int> rowid;
  const AcademicAttendanceCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.date = const Value.absent(),
    this.held = const Value.absent(),
    this.attended = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicAttendanceCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String subjectId,
    required String date,
    required int held,
    required int attended,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       subjectId = Value(subjectId),
       date = Value(date),
       held = Value(held),
       attended = Value(attended);
  static Insertable<AcademicAttendanceRecord> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? subjectId,
    Expression<String>? date,
    Expression<int>? held,
    Expression<int>? attended,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (subjectId != null) 'subject_id': subjectId,
      if (date != null) 'date': date,
      if (held != null) 'held': held,
      if (attended != null) 'attended': attended,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicAttendanceCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? subjectId,
    Value<String>? date,
    Value<int>? held,
    Value<int>? attended,
    Value<int>? rowid,
  }) {
    return AcademicAttendanceCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      subjectId: subjectId ?? this.subjectId,
      date: date ?? this.date,
      held: held ?? this.held,
      attended: attended ?? this.attended,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (held.present) {
      map['held'] = Variable<int>(held.value);
    }
    if (attended.present) {
      map['attended'] = Variable<int>(attended.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicAttendanceCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('date: $date, ')
          ..write('held: $held, ')
          ..write('attended: $attended, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicAttendanceBaselinesTable extends AcademicAttendanceBaselines
    with
        TableInfo<
          $AcademicAttendanceBaselinesTable,
          AcademicAttendanceBaseline
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicAttendanceBaselinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _heldMeta = const VerificationMeta('held');
  @override
  late final GeneratedColumn<int> held = GeneratedColumn<int>(
    'held',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attendedMeta = const VerificationMeta(
    'attended',
  );
  @override
  late final GeneratedColumn<int> attended = GeneratedColumn<int>(
    'attended',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    date,
    held,
    attended,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_attendance_baselines';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicAttendanceBaseline> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('held')) {
      context.handle(
        _heldMeta,
        held.isAcceptableOrUnknown(data['held']!, _heldMeta),
      );
    } else if (isInserting) {
      context.missing(_heldMeta);
    }
    if (data.containsKey('attended')) {
      context.handle(
        _attendedMeta,
        attended.isAcceptableOrUnknown(data['attended']!, _attendedMeta),
      );
    } else if (isInserting) {
      context.missing(_attendedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicAttendanceBaseline map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicAttendanceBaseline(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      held: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}held'],
      )!,
      attended: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attended'],
      )!,
    );
  }

  @override
  $AcademicAttendanceBaselinesTable createAlias(String alias) {
    return $AcademicAttendanceBaselinesTable(attachedDatabase, alias);
  }
}

class AcademicAttendanceBaseline extends DataClass
    implements Insertable<AcademicAttendanceBaseline> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String subjectId;
  final String date;
  final int held;
  final int attended;
  const AcademicAttendanceBaseline({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.subjectId,
    required this.date,
    required this.held,
    required this.attended,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['subject_id'] = Variable<String>(subjectId);
    map['date'] = Variable<String>(date);
    map['held'] = Variable<int>(held);
    map['attended'] = Variable<int>(attended);
    return map;
  }

  AcademicAttendanceBaselinesCompanion toCompanion(bool nullToAbsent) {
    return AcademicAttendanceBaselinesCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      subjectId: Value(subjectId),
      date: Value(date),
      held: Value(held),
      attended: Value(attended),
    );
  }

  factory AcademicAttendanceBaseline.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicAttendanceBaseline(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      subjectId: serializer.fromJson<String>(json['subjectId']),
      date: serializer.fromJson<String>(json['date']),
      held: serializer.fromJson<int>(json['held']),
      attended: serializer.fromJson<int>(json['attended']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'subjectId': serializer.toJson<String>(subjectId),
      'date': serializer.toJson<String>(date),
      'held': serializer.toJson<int>(held),
      'attended': serializer.toJson<int>(attended),
    };
  }

  AcademicAttendanceBaseline copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? subjectId,
    String? date,
    int? held,
    int? attended,
  }) => AcademicAttendanceBaseline(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    subjectId: subjectId ?? this.subjectId,
    date: date ?? this.date,
    held: held ?? this.held,
    attended: attended ?? this.attended,
  );
  AcademicAttendanceBaseline copyWithCompanion(
    AcademicAttendanceBaselinesCompanion data,
  ) {
    return AcademicAttendanceBaseline(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      date: data.date.present ? data.date.value : this.date,
      held: data.held.present ? data.held.value : this.held,
      attended: data.attended.present ? data.attended.value : this.attended,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicAttendanceBaseline(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('date: $date, ')
          ..write('held: $held, ')
          ..write('attended: $attended')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    date,
    held,
    attended,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicAttendanceBaseline &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.subjectId == this.subjectId &&
          other.date == this.date &&
          other.held == this.held &&
          other.attended == this.attended);
}

class AcademicAttendanceBaselinesCompanion
    extends UpdateCompanion<AcademicAttendanceBaseline> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> subjectId;
  final Value<String> date;
  final Value<int> held;
  final Value<int> attended;
  final Value<int> rowid;
  const AcademicAttendanceBaselinesCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.date = const Value.absent(),
    this.held = const Value.absent(),
    this.attended = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicAttendanceBaselinesCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String subjectId,
    required String date,
    required int held,
    required int attended,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       subjectId = Value(subjectId),
       date = Value(date),
       held = Value(held),
       attended = Value(attended);
  static Insertable<AcademicAttendanceBaseline> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? subjectId,
    Expression<String>? date,
    Expression<int>? held,
    Expression<int>? attended,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (subjectId != null) 'subject_id': subjectId,
      if (date != null) 'date': date,
      if (held != null) 'held': held,
      if (attended != null) 'attended': attended,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicAttendanceBaselinesCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? subjectId,
    Value<String>? date,
    Value<int>? held,
    Value<int>? attended,
    Value<int>? rowid,
  }) {
    return AcademicAttendanceBaselinesCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      subjectId: subjectId ?? this.subjectId,
      date: date ?? this.date,
      held: held ?? this.held,
      attended: attended ?? this.attended,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (held.present) {
      map['held'] = Variable<int>(held.value);
    }
    if (attended.present) {
      map['attended'] = Variable<int>(attended.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicAttendanceBaselinesCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('date: $date, ')
          ..write('held: $held, ')
          ..write('attended: $attended, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicTimetableTable extends AcademicTimetable
    with TableInfo<$AcademicTimetableTable, AcademicTimetableRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicTimetableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<String> start = GeneratedColumn<String>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endMeta = const VerificationMeta('end');
  @override
  late final GeneratedColumn<String> end = GeneratedColumn<String>(
    'end',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomMeta = const VerificationMeta('room');
  @override
  late final GeneratedColumn<String> room = GeneratedColumn<String>(
    'room',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    weekday,
    start,
    end,
    room,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_timetable';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicTimetableRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    } else if (isInserting) {
      context.missing(_weekdayMeta);
    }
    if (data.containsKey('start')) {
      context.handle(
        _startMeta,
        start.isAcceptableOrUnknown(data['start']!, _startMeta),
      );
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('end')) {
      context.handle(
        _endMeta,
        end.isAcceptableOrUnknown(data['end']!, _endMeta),
      );
    } else if (isInserting) {
      context.missing(_endMeta);
    }
    if (data.containsKey('room')) {
      context.handle(
        _roomMeta,
        room.isAcceptableOrUnknown(data['room']!, _roomMeta),
      );
    } else if (isInserting) {
      context.missing(_roomMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicTimetableRecord map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicTimetableRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      )!,
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      )!,
      start: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start'],
      )!,
      end: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end'],
      )!,
      room: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room'],
      )!,
    );
  }

  @override
  $AcademicTimetableTable createAlias(String alias) {
    return $AcademicTimetableTable(attachedDatabase, alias);
  }
}

class AcademicTimetableRecord extends DataClass
    implements Insertable<AcademicTimetableRecord> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String subjectId;
  final int weekday;
  final String start;
  final String end;
  final String room;
  const AcademicTimetableRecord({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.subjectId,
    required this.weekday,
    required this.start,
    required this.end,
    required this.room,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['subject_id'] = Variable<String>(subjectId);
    map['weekday'] = Variable<int>(weekday);
    map['start'] = Variable<String>(start);
    map['end'] = Variable<String>(end);
    map['room'] = Variable<String>(room);
    return map;
  }

  AcademicTimetableCompanion toCompanion(bool nullToAbsent) {
    return AcademicTimetableCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      subjectId: Value(subjectId),
      weekday: Value(weekday),
      start: Value(start),
      end: Value(end),
      room: Value(room),
    );
  }

  factory AcademicTimetableRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicTimetableRecord(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      subjectId: serializer.fromJson<String>(json['subjectId']),
      weekday: serializer.fromJson<int>(json['weekday']),
      start: serializer.fromJson<String>(json['start']),
      end: serializer.fromJson<String>(json['end']),
      room: serializer.fromJson<String>(json['room']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'subjectId': serializer.toJson<String>(subjectId),
      'weekday': serializer.toJson<int>(weekday),
      'start': serializer.toJson<String>(start),
      'end': serializer.toJson<String>(end),
      'room': serializer.toJson<String>(room),
    };
  }

  AcademicTimetableRecord copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? subjectId,
    int? weekday,
    String? start,
    String? end,
    String? room,
  }) => AcademicTimetableRecord(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    subjectId: subjectId ?? this.subjectId,
    weekday: weekday ?? this.weekday,
    start: start ?? this.start,
    end: end ?? this.end,
    room: room ?? this.room,
  );
  AcademicTimetableRecord copyWithCompanion(AcademicTimetableCompanion data) {
    return AcademicTimetableRecord(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      start: data.start.present ? data.start.value : this.start,
      end: data.end.present ? data.end.value : this.end,
      room: data.room.present ? data.room.value : this.room,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicTimetableRecord(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('weekday: $weekday, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('room: $room')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    weekday,
    start,
    end,
    room,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicTimetableRecord &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.subjectId == this.subjectId &&
          other.weekday == this.weekday &&
          other.start == this.start &&
          other.end == this.end &&
          other.room == this.room);
}

class AcademicTimetableCompanion
    extends UpdateCompanion<AcademicTimetableRecord> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> subjectId;
  final Value<int> weekday;
  final Value<String> start;
  final Value<String> end;
  final Value<String> room;
  final Value<int> rowid;
  const AcademicTimetableCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.weekday = const Value.absent(),
    this.start = const Value.absent(),
    this.end = const Value.absent(),
    this.room = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicTimetableCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String subjectId,
    required int weekday,
    required String start,
    required String end,
    required String room,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       subjectId = Value(subjectId),
       weekday = Value(weekday),
       start = Value(start),
       end = Value(end),
       room = Value(room);
  static Insertable<AcademicTimetableRecord> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? subjectId,
    Expression<int>? weekday,
    Expression<String>? start,
    Expression<String>? end,
    Expression<String>? room,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (subjectId != null) 'subject_id': subjectId,
      if (weekday != null) 'weekday': weekday,
      if (start != null) 'start': start,
      if (end != null) 'end': end,
      if (room != null) 'room': room,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicTimetableCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? subjectId,
    Value<int>? weekday,
    Value<String>? start,
    Value<String>? end,
    Value<String>? room,
    Value<int>? rowid,
  }) {
    return AcademicTimetableCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      subjectId: subjectId ?? this.subjectId,
      weekday: weekday ?? this.weekday,
      start: start ?? this.start,
      end: end ?? this.end,
      room: room ?? this.room,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (start.present) {
      map['start'] = Variable<String>(start.value);
    }
    if (end.present) {
      map['end'] = Variable<String>(end.value);
    }
    if (room.present) {
      map['room'] = Variable<String>(room.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicTimetableCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('weekday: $weekday, ')
          ..write('start: $start, ')
          ..write('end: $end, ')
          ..write('room: $room, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicAssignmentsTable extends AcademicAssignments
    with TableInfo<$AcademicAssignmentsTable, AcademicAssignment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicAssignmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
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
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    title,
    date,
    status,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_assignments';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicAssignment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicAssignment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicAssignment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $AcademicAssignmentsTable createAlias(String alias) {
    return $AcademicAssignmentsTable(attachedDatabase, alias);
  }
}

class AcademicAssignment extends DataClass
    implements Insertable<AcademicAssignment> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String subjectId;
  final String title;
  final String date;
  final String status;
  final String notes;
  const AcademicAssignment({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.subjectId,
    required this.title,
    required this.date,
    required this.status,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['subject_id'] = Variable<String>(subjectId);
    map['title'] = Variable<String>(title);
    map['date'] = Variable<String>(date);
    map['status'] = Variable<String>(status);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  AcademicAssignmentsCompanion toCompanion(bool nullToAbsent) {
    return AcademicAssignmentsCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      subjectId: Value(subjectId),
      title: Value(title),
      date: Value(date),
      status: Value(status),
      notes: Value(notes),
    );
  }

  factory AcademicAssignment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicAssignment(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      subjectId: serializer.fromJson<String>(json['subjectId']),
      title: serializer.fromJson<String>(json['title']),
      date: serializer.fromJson<String>(json['date']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'subjectId': serializer.toJson<String>(subjectId),
      'title': serializer.toJson<String>(title),
      'date': serializer.toJson<String>(date),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String>(notes),
    };
  }

  AcademicAssignment copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? subjectId,
    String? title,
    String? date,
    String? status,
    String? notes,
  }) => AcademicAssignment(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    subjectId: subjectId ?? this.subjectId,
    title: title ?? this.title,
    date: date ?? this.date,
    status: status ?? this.status,
    notes: notes ?? this.notes,
  );
  AcademicAssignment copyWithCompanion(AcademicAssignmentsCompanion data) {
    return AcademicAssignment(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      title: data.title.present ? data.title.value : this.title,
      date: data.date.present ? data.date.value : this.date,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicAssignment(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    title,
    date,
    status,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicAssignment &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.subjectId == this.subjectId &&
          other.title == this.title &&
          other.date == this.date &&
          other.status == this.status &&
          other.notes == this.notes);
}

class AcademicAssignmentsCompanion extends UpdateCompanion<AcademicAssignment> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> subjectId;
  final Value<String> title;
  final Value<String> date;
  final Value<String> status;
  final Value<String> notes;
  final Value<int> rowid;
  const AcademicAssignmentsCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.title = const Value.absent(),
    this.date = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicAssignmentsCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String subjectId,
    required String title,
    required String date,
    required String status,
    required String notes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       subjectId = Value(subjectId),
       title = Value(title),
       date = Value(date),
       status = Value(status),
       notes = Value(notes);
  static Insertable<AcademicAssignment> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? subjectId,
    Expression<String>? title,
    Expression<String>? date,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (subjectId != null) 'subject_id': subjectId,
      if (title != null) 'title': title,
      if (date != null) 'date': date,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicAssignmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? subjectId,
    Value<String>? title,
    Value<String>? date,
    Value<String>? status,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return AcademicAssignmentsCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      subjectId: subjectId ?? this.subjectId,
      title: title ?? this.title,
      date: date ?? this.date,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicAssignmentsCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('date: $date, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicExaminationsTable extends AcademicExaminations
    with TableInfo<$AcademicExaminationsTable, AcademicExamination> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicExaminationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<String> start = GeneratedColumn<String>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roomMeta = const VerificationMeta('room');
  @override
  late final GeneratedColumn<String> room = GeneratedColumn<String>(
    'room',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    title,
    date,
    start,
    room,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_examinations';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicExamination> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('start')) {
      context.handle(
        _startMeta,
        start.isAcceptableOrUnknown(data['start']!, _startMeta),
      );
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('room')) {
      context.handle(
        _roomMeta,
        room.isAcceptableOrUnknown(data['room']!, _roomMeta),
      );
    } else if (isInserting) {
      context.missing(_roomMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicExamination map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicExamination(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      start: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start'],
      )!,
      room: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $AcademicExaminationsTable createAlias(String alias) {
    return $AcademicExaminationsTable(attachedDatabase, alias);
  }
}

class AcademicExamination extends DataClass
    implements Insertable<AcademicExamination> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String subjectId;
  final String title;
  final String date;
  final String start;
  final String room;
  final String notes;
  const AcademicExamination({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.subjectId,
    required this.title,
    required this.date,
    required this.start,
    required this.room,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['subject_id'] = Variable<String>(subjectId);
    map['title'] = Variable<String>(title);
    map['date'] = Variable<String>(date);
    map['start'] = Variable<String>(start);
    map['room'] = Variable<String>(room);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  AcademicExaminationsCompanion toCompanion(bool nullToAbsent) {
    return AcademicExaminationsCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      subjectId: Value(subjectId),
      title: Value(title),
      date: Value(date),
      start: Value(start),
      room: Value(room),
      notes: Value(notes),
    );
  }

  factory AcademicExamination.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicExamination(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      subjectId: serializer.fromJson<String>(json['subjectId']),
      title: serializer.fromJson<String>(json['title']),
      date: serializer.fromJson<String>(json['date']),
      start: serializer.fromJson<String>(json['start']),
      room: serializer.fromJson<String>(json['room']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'subjectId': serializer.toJson<String>(subjectId),
      'title': serializer.toJson<String>(title),
      'date': serializer.toJson<String>(date),
      'start': serializer.toJson<String>(start),
      'room': serializer.toJson<String>(room),
      'notes': serializer.toJson<String>(notes),
    };
  }

  AcademicExamination copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? subjectId,
    String? title,
    String? date,
    String? start,
    String? room,
    String? notes,
  }) => AcademicExamination(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    subjectId: subjectId ?? this.subjectId,
    title: title ?? this.title,
    date: date ?? this.date,
    start: start ?? this.start,
    room: room ?? this.room,
    notes: notes ?? this.notes,
  );
  AcademicExamination copyWithCompanion(AcademicExaminationsCompanion data) {
    return AcademicExamination(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      title: data.title.present ? data.title.value : this.title,
      date: data.date.present ? data.date.value : this.date,
      start: data.start.present ? data.start.value : this.start,
      room: data.room.present ? data.room.value : this.room,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicExamination(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('date: $date, ')
          ..write('start: $start, ')
          ..write('room: $room, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    title,
    date,
    start,
    room,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicExamination &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.subjectId == this.subjectId &&
          other.title == this.title &&
          other.date == this.date &&
          other.start == this.start &&
          other.room == this.room &&
          other.notes == this.notes);
}

class AcademicExaminationsCompanion
    extends UpdateCompanion<AcademicExamination> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> subjectId;
  final Value<String> title;
  final Value<String> date;
  final Value<String> start;
  final Value<String> room;
  final Value<String> notes;
  final Value<int> rowid;
  const AcademicExaminationsCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.title = const Value.absent(),
    this.date = const Value.absent(),
    this.start = const Value.absent(),
    this.room = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicExaminationsCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String subjectId,
    required String title,
    required String date,
    required String start,
    required String room,
    required String notes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       subjectId = Value(subjectId),
       title = Value(title),
       date = Value(date),
       start = Value(start),
       room = Value(room),
       notes = Value(notes);
  static Insertable<AcademicExamination> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? subjectId,
    Expression<String>? title,
    Expression<String>? date,
    Expression<String>? start,
    Expression<String>? room,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (subjectId != null) 'subject_id': subjectId,
      if (title != null) 'title': title,
      if (date != null) 'date': date,
      if (start != null) 'start': start,
      if (room != null) 'room': room,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicExaminationsCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? subjectId,
    Value<String>? title,
    Value<String>? date,
    Value<String>? start,
    Value<String>? room,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return AcademicExaminationsCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      subjectId: subjectId ?? this.subjectId,
      title: title ?? this.title,
      date: date ?? this.date,
      start: start ?? this.start,
      room: room ?? this.room,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (start.present) {
      map['start'] = Variable<String>(start.value);
    }
    if (room.present) {
      map['room'] = Variable<String>(room.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicExaminationsCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('date: $date, ')
          ..write('start: $start, ')
          ..write('room: $room, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicSyllabusTopicsTable extends AcademicSyllabusTopics
    with TableInfo<$AcademicSyllabusTopicsTable, AcademicSyllabusTopic> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicSyllabusTopicsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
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
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    title,
    status,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_syllabus_topics';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicSyllabusTopic> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicSyllabusTopic map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicSyllabusTopic(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $AcademicSyllabusTopicsTable createAlias(String alias) {
    return $AcademicSyllabusTopicsTable(attachedDatabase, alias);
  }
}

class AcademicSyllabusTopic extends DataClass
    implements Insertable<AcademicSyllabusTopic> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String subjectId;
  final String title;
  final String status;
  final String notes;
  const AcademicSyllabusTopic({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.subjectId,
    required this.title,
    required this.status,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['subject_id'] = Variable<String>(subjectId);
    map['title'] = Variable<String>(title);
    map['status'] = Variable<String>(status);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  AcademicSyllabusTopicsCompanion toCompanion(bool nullToAbsent) {
    return AcademicSyllabusTopicsCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      subjectId: Value(subjectId),
      title: Value(title),
      status: Value(status),
      notes: Value(notes),
    );
  }

  factory AcademicSyllabusTopic.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicSyllabusTopic(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      subjectId: serializer.fromJson<String>(json['subjectId']),
      title: serializer.fromJson<String>(json['title']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'subjectId': serializer.toJson<String>(subjectId),
      'title': serializer.toJson<String>(title),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String>(notes),
    };
  }

  AcademicSyllabusTopic copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? subjectId,
    String? title,
    String? status,
    String? notes,
  }) => AcademicSyllabusTopic(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    subjectId: subjectId ?? this.subjectId,
    title: title ?? this.title,
    status: status ?? this.status,
    notes: notes ?? this.notes,
  );
  AcademicSyllabusTopic copyWithCompanion(
    AcademicSyllabusTopicsCompanion data,
  ) {
    return AcademicSyllabusTopic(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      title: data.title.present ? data.title.value : this.title,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicSyllabusTopic(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('status: $status, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    title,
    status,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicSyllabusTopic &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.subjectId == this.subjectId &&
          other.title == this.title &&
          other.status == this.status &&
          other.notes == this.notes);
}

class AcademicSyllabusTopicsCompanion
    extends UpdateCompanion<AcademicSyllabusTopic> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> subjectId;
  final Value<String> title;
  final Value<String> status;
  final Value<String> notes;
  final Value<int> rowid;
  const AcademicSyllabusTopicsCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.title = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicSyllabusTopicsCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String subjectId,
    required String title,
    required String status,
    required String notes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       subjectId = Value(subjectId),
       title = Value(title),
       status = Value(status),
       notes = Value(notes);
  static Insertable<AcademicSyllabusTopic> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? subjectId,
    Expression<String>? title,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (subjectId != null) 'subject_id': subjectId,
      if (title != null) 'title': title,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicSyllabusTopicsCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? subjectId,
    Value<String>? title,
    Value<String>? status,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return AcademicSyllabusTopicsCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      subjectId: subjectId ?? this.subjectId,
      title: title ?? this.title,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicSyllabusTopicsCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicGradesTable extends AcademicGrades
    with TableInfo<$AcademicGradesTable, AcademicGrade> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicGradesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _earnedMeta = const VerificationMeta('earned');
  @override
  late final GeneratedColumn<double> earned = GeneratedColumn<double>(
    'earned',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maximumMeta = const VerificationMeta(
    'maximum',
  );
  @override
  late final GeneratedColumn<double> maximum = GeneratedColumn<double>(
    'maximum',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradePointMeta = const VerificationMeta(
    'gradePoint',
  );
  @override
  late final GeneratedColumn<double> gradePoint = GeneratedColumn<double>(
    'grade_point',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    title,
    earned,
    maximum,
    gradePoint,
    kind,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_grades';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicGrade> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('earned')) {
      context.handle(
        _earnedMeta,
        earned.isAcceptableOrUnknown(data['earned']!, _earnedMeta),
      );
    } else if (isInserting) {
      context.missing(_earnedMeta);
    }
    if (data.containsKey('maximum')) {
      context.handle(
        _maximumMeta,
        maximum.isAcceptableOrUnknown(data['maximum']!, _maximumMeta),
      );
    } else if (isInserting) {
      context.missing(_maximumMeta);
    }
    if (data.containsKey('grade_point')) {
      context.handle(
        _gradePointMeta,
        gradePoint.isAcceptableOrUnknown(data['grade_point']!, _gradePointMeta),
      );
    } else if (isInserting) {
      context.missing(_gradePointMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicGrade map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicGrade(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      earned: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}earned'],
      )!,
      maximum: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}maximum'],
      )!,
      gradePoint: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grade_point'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
    );
  }

  @override
  $AcademicGradesTable createAlias(String alias) {
    return $AcademicGradesTable(attachedDatabase, alias);
  }
}

class AcademicGrade extends DataClass implements Insertable<AcademicGrade> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String subjectId;
  final String title;
  final double earned;
  final double maximum;
  final double gradePoint;
  final String kind;
  const AcademicGrade({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.subjectId,
    required this.title,
    required this.earned,
    required this.maximum,
    required this.gradePoint,
    required this.kind,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['subject_id'] = Variable<String>(subjectId);
    map['title'] = Variable<String>(title);
    map['earned'] = Variable<double>(earned);
    map['maximum'] = Variable<double>(maximum);
    map['grade_point'] = Variable<double>(gradePoint);
    map['kind'] = Variable<String>(kind);
    return map;
  }

  AcademicGradesCompanion toCompanion(bool nullToAbsent) {
    return AcademicGradesCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      subjectId: Value(subjectId),
      title: Value(title),
      earned: Value(earned),
      maximum: Value(maximum),
      gradePoint: Value(gradePoint),
      kind: Value(kind),
    );
  }

  factory AcademicGrade.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicGrade(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      subjectId: serializer.fromJson<String>(json['subjectId']),
      title: serializer.fromJson<String>(json['title']),
      earned: serializer.fromJson<double>(json['earned']),
      maximum: serializer.fromJson<double>(json['maximum']),
      gradePoint: serializer.fromJson<double>(json['gradePoint']),
      kind: serializer.fromJson<String>(json['kind']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'subjectId': serializer.toJson<String>(subjectId),
      'title': serializer.toJson<String>(title),
      'earned': serializer.toJson<double>(earned),
      'maximum': serializer.toJson<double>(maximum),
      'gradePoint': serializer.toJson<double>(gradePoint),
      'kind': serializer.toJson<String>(kind),
    };
  }

  AcademicGrade copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? subjectId,
    String? title,
    double? earned,
    double? maximum,
    double? gradePoint,
    String? kind,
  }) => AcademicGrade(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    subjectId: subjectId ?? this.subjectId,
    title: title ?? this.title,
    earned: earned ?? this.earned,
    maximum: maximum ?? this.maximum,
    gradePoint: gradePoint ?? this.gradePoint,
    kind: kind ?? this.kind,
  );
  AcademicGrade copyWithCompanion(AcademicGradesCompanion data) {
    return AcademicGrade(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      title: data.title.present ? data.title.value : this.title,
      earned: data.earned.present ? data.earned.value : this.earned,
      maximum: data.maximum.present ? data.maximum.value : this.maximum,
      gradePoint: data.gradePoint.present
          ? data.gradePoint.value
          : this.gradePoint,
      kind: data.kind.present ? data.kind.value : this.kind,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicGrade(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('earned: $earned, ')
          ..write('maximum: $maximum, ')
          ..write('gradePoint: $gradePoint, ')
          ..write('kind: $kind')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    title,
    earned,
    maximum,
    gradePoint,
    kind,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicGrade &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.subjectId == this.subjectId &&
          other.title == this.title &&
          other.earned == this.earned &&
          other.maximum == this.maximum &&
          other.gradePoint == this.gradePoint &&
          other.kind == this.kind);
}

class AcademicGradesCompanion extends UpdateCompanion<AcademicGrade> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> subjectId;
  final Value<String> title;
  final Value<double> earned;
  final Value<double> maximum;
  final Value<double> gradePoint;
  final Value<String> kind;
  final Value<int> rowid;
  const AcademicGradesCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.title = const Value.absent(),
    this.earned = const Value.absent(),
    this.maximum = const Value.absent(),
    this.gradePoint = const Value.absent(),
    this.kind = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicGradesCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String subjectId,
    required String title,
    required double earned,
    required double maximum,
    required double gradePoint,
    required String kind,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       subjectId = Value(subjectId),
       title = Value(title),
       earned = Value(earned),
       maximum = Value(maximum),
       gradePoint = Value(gradePoint),
       kind = Value(kind);
  static Insertable<AcademicGrade> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? subjectId,
    Expression<String>? title,
    Expression<double>? earned,
    Expression<double>? maximum,
    Expression<double>? gradePoint,
    Expression<String>? kind,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (subjectId != null) 'subject_id': subjectId,
      if (title != null) 'title': title,
      if (earned != null) 'earned': earned,
      if (maximum != null) 'maximum': maximum,
      if (gradePoint != null) 'grade_point': gradePoint,
      if (kind != null) 'kind': kind,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicGradesCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? subjectId,
    Value<String>? title,
    Value<double>? earned,
    Value<double>? maximum,
    Value<double>? gradePoint,
    Value<String>? kind,
    Value<int>? rowid,
  }) {
    return AcademicGradesCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      subjectId: subjectId ?? this.subjectId,
      title: title ?? this.title,
      earned: earned ?? this.earned,
      maximum: maximum ?? this.maximum,
      gradePoint: gradePoint ?? this.gradePoint,
      kind: kind ?? this.kind,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (earned.present) {
      map['earned'] = Variable<double>(earned.value);
    }
    if (maximum.present) {
      map['maximum'] = Variable<double>(maximum.value);
    }
    if (gradePoint.present) {
      map['grade_point'] = Variable<double>(gradePoint.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicGradesCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('earned: $earned, ')
          ..write('maximum: $maximum, ')
          ..write('gradePoint: $gradePoint, ')
          ..write('kind: $kind, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicStudySessionsTable extends AcademicStudySessions
    with TableInfo<$AcademicStudySessionsTable, AcademicStudySession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicStudySessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minutesMeta = const VerificationMeta(
    'minutes',
  );
  @override
  late final GeneratedColumn<int> minutes = GeneratedColumn<int>(
    'minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    date,
    minutes,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_study_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicStudySession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('minutes')) {
      context.handle(
        _minutesMeta,
        minutes.isAcceptableOrUnknown(data['minutes']!, _minutesMeta),
      );
    } else if (isInserting) {
      context.missing(_minutesMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicStudySession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicStudySession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      minutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $AcademicStudySessionsTable createAlias(String alias) {
    return $AcademicStudySessionsTable(attachedDatabase, alias);
  }
}

class AcademicStudySession extends DataClass
    implements Insertable<AcademicStudySession> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String subjectId;
  final String date;
  final int minutes;
  final String notes;
  const AcademicStudySession({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.subjectId,
    required this.date,
    required this.minutes,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['subject_id'] = Variable<String>(subjectId);
    map['date'] = Variable<String>(date);
    map['minutes'] = Variable<int>(minutes);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  AcademicStudySessionsCompanion toCompanion(bool nullToAbsent) {
    return AcademicStudySessionsCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      subjectId: Value(subjectId),
      date: Value(date),
      minutes: Value(minutes),
      notes: Value(notes),
    );
  }

  factory AcademicStudySession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicStudySession(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      subjectId: serializer.fromJson<String>(json['subjectId']),
      date: serializer.fromJson<String>(json['date']),
      minutes: serializer.fromJson<int>(json['minutes']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'subjectId': serializer.toJson<String>(subjectId),
      'date': serializer.toJson<String>(date),
      'minutes': serializer.toJson<int>(minutes),
      'notes': serializer.toJson<String>(notes),
    };
  }

  AcademicStudySession copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? subjectId,
    String? date,
    int? minutes,
    String? notes,
  }) => AcademicStudySession(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    subjectId: subjectId ?? this.subjectId,
    date: date ?? this.date,
    minutes: minutes ?? this.minutes,
    notes: notes ?? this.notes,
  );
  AcademicStudySession copyWithCompanion(AcademicStudySessionsCompanion data) {
    return AcademicStudySession(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      date: data.date.present ? data.date.value : this.date,
      minutes: data.minutes.present ? data.minutes.value : this.minutes,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicStudySession(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('date: $date, ')
          ..write('minutes: $minutes, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    date,
    minutes,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicStudySession &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.subjectId == this.subjectId &&
          other.date == this.date &&
          other.minutes == this.minutes &&
          other.notes == this.notes);
}

class AcademicStudySessionsCompanion
    extends UpdateCompanion<AcademicStudySession> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> subjectId;
  final Value<String> date;
  final Value<int> minutes;
  final Value<String> notes;
  final Value<int> rowid;
  const AcademicStudySessionsCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.date = const Value.absent(),
    this.minutes = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicStudySessionsCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String subjectId,
    required String date,
    required int minutes,
    required String notes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       subjectId = Value(subjectId),
       date = Value(date),
       minutes = Value(minutes),
       notes = Value(notes);
  static Insertable<AcademicStudySession> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? subjectId,
    Expression<String>? date,
    Expression<int>? minutes,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (subjectId != null) 'subject_id': subjectId,
      if (date != null) 'date': date,
      if (minutes != null) 'minutes': minutes,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicStudySessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? subjectId,
    Value<String>? date,
    Value<int>? minutes,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return AcademicStudySessionsCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      subjectId: subjectId ?? this.subjectId,
      date: date ?? this.date,
      minutes: minutes ?? this.minutes,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (minutes.present) {
      map['minutes'] = Variable<int>(minutes.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicStudySessionsCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('date: $date, ')
          ..write('minutes: $minutes, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AcademicResourcesTable extends AcademicResources
    with TableInfo<$AcademicResourcesTable, AcademicResource> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AcademicResourcesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _subjectIdMeta = const VerificationMeta(
    'subjectId',
  );
  @override
  late final GeneratedColumn<String> subjectId = GeneratedColumn<String>(
    'subject_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _linkMeta = const VerificationMeta('link');
  @override
  late final GeneratedColumn<String> link = GeneratedColumn<String>(
    'link',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    title,
    link,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'academic_resources';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcademicResource> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('subject_id')) {
      context.handle(
        _subjectIdMeta,
        subjectId.isAcceptableOrUnknown(data['subject_id']!, _subjectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_subjectIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('link')) {
      context.handle(
        _linkMeta,
        link.isAcceptableOrUnknown(data['link']!, _linkMeta),
      );
    } else if (isInserting) {
      context.missing(_linkMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AcademicResource map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcademicResource(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      subjectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}subject_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      link: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}link'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
    );
  }

  @override
  $AcademicResourcesTable createAlias(String alias) {
    return $AcademicResourcesTable(attachedDatabase, alias);
  }
}

class AcademicResource extends DataClass
    implements Insertable<AcademicResource> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String subjectId;
  final String title;
  final String link;
  final String notes;
  const AcademicResource({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.subjectId,
    required this.title,
    required this.link,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['subject_id'] = Variable<String>(subjectId);
    map['title'] = Variable<String>(title);
    map['link'] = Variable<String>(link);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  AcademicResourcesCompanion toCompanion(bool nullToAbsent) {
    return AcademicResourcesCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      subjectId: Value(subjectId),
      title: Value(title),
      link: Value(link),
      notes: Value(notes),
    );
  }

  factory AcademicResource.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcademicResource(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      subjectId: serializer.fromJson<String>(json['subjectId']),
      title: serializer.fromJson<String>(json['title']),
      link: serializer.fromJson<String>(json['link']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'subjectId': serializer.toJson<String>(subjectId),
      'title': serializer.toJson<String>(title),
      'link': serializer.toJson<String>(link),
      'notes': serializer.toJson<String>(notes),
    };
  }

  AcademicResource copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? subjectId,
    String? title,
    String? link,
    String? notes,
  }) => AcademicResource(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    subjectId: subjectId ?? this.subjectId,
    title: title ?? this.title,
    link: link ?? this.link,
    notes: notes ?? this.notes,
  );
  AcademicResource copyWithCompanion(AcademicResourcesCompanion data) {
    return AcademicResource(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      subjectId: data.subjectId.present ? data.subjectId.value : this.subjectId,
      title: data.title.present ? data.title.value : this.title,
      link: data.link.present ? data.link.value : this.link,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcademicResource(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('link: $link, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    subjectId,
    title,
    link,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcademicResource &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.subjectId == this.subjectId &&
          other.title == this.title &&
          other.link == this.link &&
          other.notes == this.notes);
}

class AcademicResourcesCompanion extends UpdateCompanion<AcademicResource> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> subjectId;
  final Value<String> title;
  final Value<String> link;
  final Value<String> notes;
  final Value<int> rowid;
  const AcademicResourcesCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.subjectId = const Value.absent(),
    this.title = const Value.absent(),
    this.link = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcademicResourcesCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String subjectId,
    required String title,
    required String link,
    required String notes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       subjectId = Value(subjectId),
       title = Value(title),
       link = Value(link),
       notes = Value(notes);
  static Insertable<AcademicResource> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? subjectId,
    Expression<String>? title,
    Expression<String>? link,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (subjectId != null) 'subject_id': subjectId,
      if (title != null) 'title': title,
      if (link != null) 'link': link,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcademicResourcesCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? subjectId,
    Value<String>? title,
    Value<String>? link,
    Value<String>? notes,
    Value<int>? rowid,
  }) {
    return AcademicResourcesCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      subjectId: subjectId ?? this.subjectId,
      title: title ?? this.title,
      link: link ?? this.link,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (subjectId.present) {
      map['subject_id'] = Variable<String>(subjectId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (link.present) {
      map['link'] = Variable<String>(link.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcademicResourcesCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('subjectId: $subjectId, ')
          ..write('title: $title, ')
          ..write('link: $link, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfessionalEntriesTable extends ProfessionalEntries
    with TableInfo<$ProfessionalEntriesTable, ProfessionalEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfessionalEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revisionIdMeta = const VerificationMeta(
    'revisionId',
  );
  @override
  late final GeneratedColumn<String> revisionId = GeneratedColumn<String>(
    'revision_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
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
  static const VerificationMeta _updatedAtUtcMeta = const VerificationMeta(
    'updatedAtUtc',
  );
  @override
  late final GeneratedColumn<int> updatedAtUtc = GeneratedColumn<int>(
    'updated_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _moduleMeta = const VerificationMeta('module');
  @override
  late final GeneratedColumn<String> module = GeneratedColumn<String>(
    'module',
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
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
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _linkMeta = const VerificationMeta('link');
  @override
  late final GeneratedColumn<String> link = GeneratedColumn<String>(
    'link',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minutesMeta = const VerificationMeta(
    'minutes',
  );
  @override
  late final GeneratedColumn<int> minutes = GeneratedColumn<int>(
    'minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    module,
    kind,
    title,
    status,
    date,
    category,
    link,
    notes,
    minutes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'professional_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfessionalEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('revision_id')) {
      context.handle(
        _revisionIdMeta,
        revisionId.isAcceptableOrUnknown(data['revision_id']!, _revisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_revisionIdMeta);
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
    if (data.containsKey('updated_at_utc')) {
      context.handle(
        _updatedAtUtcMeta,
        updatedAtUtc.isAcceptableOrUnknown(
          data['updated_at_utc']!,
          _updatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_updatedAtUtcMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('module')) {
      context.handle(
        _moduleMeta,
        module.isAcceptableOrUnknown(data['module']!, _moduleMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('link')) {
      context.handle(
        _linkMeta,
        link.isAcceptableOrUnknown(data['link']!, _linkMeta),
      );
    } else if (isInserting) {
      context.missing(_linkMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    } else if (isInserting) {
      context.missing(_notesMeta);
    }
    if (data.containsKey('minutes')) {
      context.handle(
        _minutesMeta,
        minutes.isAcceptableOrUnknown(data['minutes']!, _minutesMeta),
      );
    } else if (isInserting) {
      context.missing(_minutesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProfessionalEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfessionalEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      revisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revision_id'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at_utc'],
      )!,
      updatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at_utc'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      module: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      link: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}link'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      minutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes'],
      )!,
    );
  }

  @override
  $ProfessionalEntriesTable createAlias(String alias) {
    return $ProfessionalEntriesTable(attachedDatabase, alias);
  }
}

class ProfessionalEntry extends DataClass
    implements Insertable<ProfessionalEntry> {
  final String id;
  final String revisionId;
  final int createdAtUtc;
  final int updatedAtUtc;
  final bool deleted;
  final String module;
  final String kind;
  final String title;
  final String status;
  final String date;
  final String category;
  final String link;
  final String notes;
  final int minutes;
  const ProfessionalEntry({
    required this.id,
    required this.revisionId,
    required this.createdAtUtc,
    required this.updatedAtUtc,
    required this.deleted,
    required this.module,
    required this.kind,
    required this.title,
    required this.status,
    required this.date,
    required this.category,
    required this.link,
    required this.notes,
    required this.minutes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['revision_id'] = Variable<String>(revisionId);
    map['created_at_utc'] = Variable<int>(createdAtUtc);
    map['updated_at_utc'] = Variable<int>(updatedAtUtc);
    map['deleted'] = Variable<bool>(deleted);
    map['module'] = Variable<String>(module);
    map['kind'] = Variable<String>(kind);
    map['title'] = Variable<String>(title);
    map['status'] = Variable<String>(status);
    map['date'] = Variable<String>(date);
    map['category'] = Variable<String>(category);
    map['link'] = Variable<String>(link);
    map['notes'] = Variable<String>(notes);
    map['minutes'] = Variable<int>(minutes);
    return map;
  }

  ProfessionalEntriesCompanion toCompanion(bool nullToAbsent) {
    return ProfessionalEntriesCompanion(
      id: Value(id),
      revisionId: Value(revisionId),
      createdAtUtc: Value(createdAtUtc),
      updatedAtUtc: Value(updatedAtUtc),
      deleted: Value(deleted),
      module: Value(module),
      kind: Value(kind),
      title: Value(title),
      status: Value(status),
      date: Value(date),
      category: Value(category),
      link: Value(link),
      notes: Value(notes),
      minutes: Value(minutes),
    );
  }

  factory ProfessionalEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfessionalEntry(
      id: serializer.fromJson<String>(json['id']),
      revisionId: serializer.fromJson<String>(json['revisionId']),
      createdAtUtc: serializer.fromJson<int>(json['createdAtUtc']),
      updatedAtUtc: serializer.fromJson<int>(json['updatedAtUtc']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      module: serializer.fromJson<String>(json['module']),
      kind: serializer.fromJson<String>(json['kind']),
      title: serializer.fromJson<String>(json['title']),
      status: serializer.fromJson<String>(json['status']),
      date: serializer.fromJson<String>(json['date']),
      category: serializer.fromJson<String>(json['category']),
      link: serializer.fromJson<String>(json['link']),
      notes: serializer.fromJson<String>(json['notes']),
      minutes: serializer.fromJson<int>(json['minutes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'revisionId': serializer.toJson<String>(revisionId),
      'createdAtUtc': serializer.toJson<int>(createdAtUtc),
      'updatedAtUtc': serializer.toJson<int>(updatedAtUtc),
      'deleted': serializer.toJson<bool>(deleted),
      'module': serializer.toJson<String>(module),
      'kind': serializer.toJson<String>(kind),
      'title': serializer.toJson<String>(title),
      'status': serializer.toJson<String>(status),
      'date': serializer.toJson<String>(date),
      'category': serializer.toJson<String>(category),
      'link': serializer.toJson<String>(link),
      'notes': serializer.toJson<String>(notes),
      'minutes': serializer.toJson<int>(minutes),
    };
  }

  ProfessionalEntry copyWith({
    String? id,
    String? revisionId,
    int? createdAtUtc,
    int? updatedAtUtc,
    bool? deleted,
    String? module,
    String? kind,
    String? title,
    String? status,
    String? date,
    String? category,
    String? link,
    String? notes,
    int? minutes,
  }) => ProfessionalEntry(
    id: id ?? this.id,
    revisionId: revisionId ?? this.revisionId,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
    deleted: deleted ?? this.deleted,
    module: module ?? this.module,
    kind: kind ?? this.kind,
    title: title ?? this.title,
    status: status ?? this.status,
    date: date ?? this.date,
    category: category ?? this.category,
    link: link ?? this.link,
    notes: notes ?? this.notes,
    minutes: minutes ?? this.minutes,
  );
  ProfessionalEntry copyWithCompanion(ProfessionalEntriesCompanion data) {
    return ProfessionalEntry(
      id: data.id.present ? data.id.value : this.id,
      revisionId: data.revisionId.present
          ? data.revisionId.value
          : this.revisionId,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
      updatedAtUtc: data.updatedAtUtc.present
          ? data.updatedAtUtc.value
          : this.updatedAtUtc,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      module: data.module.present ? data.module.value : this.module,
      kind: data.kind.present ? data.kind.value : this.kind,
      title: data.title.present ? data.title.value : this.title,
      status: data.status.present ? data.status.value : this.status,
      date: data.date.present ? data.date.value : this.date,
      category: data.category.present ? data.category.value : this.category,
      link: data.link.present ? data.link.value : this.link,
      notes: data.notes.present ? data.notes.value : this.notes,
      minutes: data.minutes.present ? data.minutes.value : this.minutes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfessionalEntry(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('module: $module, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('status: $status, ')
          ..write('date: $date, ')
          ..write('category: $category, ')
          ..write('link: $link, ')
          ..write('notes: $notes, ')
          ..write('minutes: $minutes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    revisionId,
    createdAtUtc,
    updatedAtUtc,
    deleted,
    module,
    kind,
    title,
    status,
    date,
    category,
    link,
    notes,
    minutes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfessionalEntry &&
          other.id == this.id &&
          other.revisionId == this.revisionId &&
          other.createdAtUtc == this.createdAtUtc &&
          other.updatedAtUtc == this.updatedAtUtc &&
          other.deleted == this.deleted &&
          other.module == this.module &&
          other.kind == this.kind &&
          other.title == this.title &&
          other.status == this.status &&
          other.date == this.date &&
          other.category == this.category &&
          other.link == this.link &&
          other.notes == this.notes &&
          other.minutes == this.minutes);
}

class ProfessionalEntriesCompanion extends UpdateCompanion<ProfessionalEntry> {
  final Value<String> id;
  final Value<String> revisionId;
  final Value<int> createdAtUtc;
  final Value<int> updatedAtUtc;
  final Value<bool> deleted;
  final Value<String> module;
  final Value<String> kind;
  final Value<String> title;
  final Value<String> status;
  final Value<String> date;
  final Value<String> category;
  final Value<String> link;
  final Value<String> notes;
  final Value<int> minutes;
  final Value<int> rowid;
  const ProfessionalEntriesCompanion({
    this.id = const Value.absent(),
    this.revisionId = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.updatedAtUtc = const Value.absent(),
    this.deleted = const Value.absent(),
    this.module = const Value.absent(),
    this.kind = const Value.absent(),
    this.title = const Value.absent(),
    this.status = const Value.absent(),
    this.date = const Value.absent(),
    this.category = const Value.absent(),
    this.link = const Value.absent(),
    this.notes = const Value.absent(),
    this.minutes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfessionalEntriesCompanion.insert({
    required String id,
    required String revisionId,
    required int createdAtUtc,
    required int updatedAtUtc,
    this.deleted = const Value.absent(),
    required String module,
    required String kind,
    required String title,
    required String status,
    required String date,
    required String category,
    required String link,
    required String notes,
    required int minutes,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       revisionId = Value(revisionId),
       createdAtUtc = Value(createdAtUtc),
       updatedAtUtc = Value(updatedAtUtc),
       module = Value(module),
       kind = Value(kind),
       title = Value(title),
       status = Value(status),
       date = Value(date),
       category = Value(category),
       link = Value(link),
       notes = Value(notes),
       minutes = Value(minutes);
  static Insertable<ProfessionalEntry> custom({
    Expression<String>? id,
    Expression<String>? revisionId,
    Expression<int>? createdAtUtc,
    Expression<int>? updatedAtUtc,
    Expression<bool>? deleted,
    Expression<String>? module,
    Expression<String>? kind,
    Expression<String>? title,
    Expression<String>? status,
    Expression<String>? date,
    Expression<String>? category,
    Expression<String>? link,
    Expression<String>? notes,
    Expression<int>? minutes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (revisionId != null) 'revision_id': revisionId,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (updatedAtUtc != null) 'updated_at_utc': updatedAtUtc,
      if (deleted != null) 'deleted': deleted,
      if (module != null) 'module': module,
      if (kind != null) 'kind': kind,
      if (title != null) 'title': title,
      if (status != null) 'status': status,
      if (date != null) 'date': date,
      if (category != null) 'category': category,
      if (link != null) 'link': link,
      if (notes != null) 'notes': notes,
      if (minutes != null) 'minutes': minutes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfessionalEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? revisionId,
    Value<int>? createdAtUtc,
    Value<int>? updatedAtUtc,
    Value<bool>? deleted,
    Value<String>? module,
    Value<String>? kind,
    Value<String>? title,
    Value<String>? status,
    Value<String>? date,
    Value<String>? category,
    Value<String>? link,
    Value<String>? notes,
    Value<int>? minutes,
    Value<int>? rowid,
  }) {
    return ProfessionalEntriesCompanion(
      id: id ?? this.id,
      revisionId: revisionId ?? this.revisionId,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      updatedAtUtc: updatedAtUtc ?? this.updatedAtUtc,
      deleted: deleted ?? this.deleted,
      module: module ?? this.module,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      status: status ?? this.status,
      date: date ?? this.date,
      category: category ?? this.category,
      link: link ?? this.link,
      notes: notes ?? this.notes,
      minutes: minutes ?? this.minutes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (revisionId.present) {
      map['revision_id'] = Variable<String>(revisionId.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<int>(createdAtUtc.value);
    }
    if (updatedAtUtc.present) {
      map['updated_at_utc'] = Variable<int>(updatedAtUtc.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (module.present) {
      map['module'] = Variable<String>(module.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (link.present) {
      map['link'] = Variable<String>(link.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (minutes.present) {
      map['minutes'] = Variable<int>(minutes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfessionalEntriesCompanion(')
          ..write('id: $id, ')
          ..write('revisionId: $revisionId, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('updatedAtUtc: $updatedAtUtc, ')
          ..write('deleted: $deleted, ')
          ..write('module: $module, ')
          ..write('kind: $kind, ')
          ..write('title: $title, ')
          ..write('status: $status, ')
          ..write('date: $date, ')
          ..write('category: $category, ')
          ..write('link: $link, ')
          ..write('notes: $notes, ')
          ..write('minutes: $minutes, ')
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
  late final $PlannerTasksTable plannerTasks = $PlannerTasksTable(this);
  late final $PersonalCalendarsTable personalCalendars =
      $PersonalCalendarsTable(this);
  late final $CalendarEventsTable calendarEvents = $CalendarEventsTable(this);
  late final $HabitDefinitionsTable habitDefinitions = $HabitDefinitionsTable(
    this,
  );
  late final $HabitLogsTable habitLogs = $HabitLogsTable(this);
  late final $GoalDefinitionsTable goalDefinitions = $GoalDefinitionsTable(
    this,
  );
  late final $GoalMilestonesTable goalMilestones = $GoalMilestonesTable(this);
  late final $GoalProgressEntriesTable goalProgressEntries =
      $GoalProgressEntriesTable(this);
  late final $FocusSessionsTable focusSessions = $FocusSessionsTable(this);
  late final $FocusTargetsTable focusTargets = $FocusTargetsTable(this);
  late final $AcademicProfilesTable academicProfiles = $AcademicProfilesTable(
    this,
  );
  late final $AcademicSemestersTable academicSemesters =
      $AcademicSemestersTable(this);
  late final $AcademicSubjectsTable academicSubjects = $AcademicSubjectsTable(
    this,
  );
  late final $AcademicAttendanceTable academicAttendance =
      $AcademicAttendanceTable(this);
  late final $AcademicAttendanceBaselinesTable academicAttendanceBaselines =
      $AcademicAttendanceBaselinesTable(this);
  late final $AcademicTimetableTable academicTimetable =
      $AcademicTimetableTable(this);
  late final $AcademicAssignmentsTable academicAssignments =
      $AcademicAssignmentsTable(this);
  late final $AcademicExaminationsTable academicExaminations =
      $AcademicExaminationsTable(this);
  late final $AcademicSyllabusTopicsTable academicSyllabusTopics =
      $AcademicSyllabusTopicsTable(this);
  late final $AcademicGradesTable academicGrades = $AcademicGradesTable(this);
  late final $AcademicStudySessionsTable academicStudySessions =
      $AcademicStudySessionsTable(this);
  late final $AcademicResourcesTable academicResources =
      $AcademicResourcesTable(this);
  late final $ProfessionalEntriesTable professionalEntries =
      $ProfessionalEntriesTable(this);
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
    plannerTasks,
    personalCalendars,
    calendarEvents,
    habitDefinitions,
    habitLogs,
    goalDefinitions,
    goalMilestones,
    goalProgressEntries,
    focusSessions,
    focusTargets,
    academicProfiles,
    academicSemesters,
    academicSubjects,
    academicAttendance,
    academicAttendanceBaselines,
    academicTimetable,
    academicAssignments,
    academicExaminations,
    academicSyllabusTopics,
    academicGrades,
    academicStudySessions,
    academicResources,
    professionalEntries,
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
typedef $$PlannerTasksTableCreateCompanionBuilder =
    PlannerTasksCompanion Function({
      required String id,
      required String title,
      Value<String> notes,
      Value<String> category,
      Value<String> priority,
      Value<String> status,
      Value<String?> dueDate,
      Value<String?> scheduledDate,
      Value<int> estimatedMinutes,
      Value<int> actualMinutes,
      Value<String> checklistJson,
      Value<String> tagsJson,
      Value<String> recurrence,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<int?> completedAtUtc,
      required String revisionId,
      Value<bool> deleted,
      Value<int> rowid,
    });
typedef $$PlannerTasksTableUpdateCompanionBuilder =
    PlannerTasksCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> notes,
      Value<String> category,
      Value<String> priority,
      Value<String> status,
      Value<String?> dueDate,
      Value<String?> scheduledDate,
      Value<int> estimatedMinutes,
      Value<int> actualMinutes,
      Value<String> checklistJson,
      Value<String> tagsJson,
      Value<String> recurrence,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<int?> completedAtUtc,
      Value<String> revisionId,
      Value<bool> deleted,
      Value<int> rowid,
    });

class $$PlannerTasksTableFilterComposer
    extends Composer<_$AwakenDatabase, $PlannerTasksTable> {
  $$PlannerTasksTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduledDate => $composableBuilder(
    column: $table.scheduledDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimatedMinutes => $composableBuilder(
    column: $table.estimatedMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get actualMinutes => $composableBuilder(
    column: $table.actualMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checklistJson => $composableBuilder(
    column: $table.checklistJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedAtUtc => $composableBuilder(
    column: $table.completedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlannerTasksTableOrderingComposer
    extends Composer<_$AwakenDatabase, $PlannerTasksTable> {
  $$PlannerTasksTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priority => $composableBuilder(
    column: $table.priority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduledDate => $composableBuilder(
    column: $table.scheduledDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimatedMinutes => $composableBuilder(
    column: $table.estimatedMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get actualMinutes => $composableBuilder(
    column: $table.actualMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checklistJson => $composableBuilder(
    column: $table.checklistJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tagsJson => $composableBuilder(
    column: $table.tagsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedAtUtc => $composableBuilder(
    column: $table.completedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlannerTasksTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $PlannerTasksTable> {
  $$PlannerTasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get priority =>
      $composableBuilder(column: $table.priority, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get scheduledDate => $composableBuilder(
    column: $table.scheduledDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimatedMinutes => $composableBuilder(
    column: $table.estimatedMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get actualMinutes => $composableBuilder(
    column: $table.actualMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get checklistJson => $composableBuilder(
    column: $table.checklistJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tagsJson =>
      $composableBuilder(column: $table.tagsJson, builder: (column) => column);

  GeneratedColumn<String> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get completedAtUtc => $composableBuilder(
    column: $table.completedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);
}

class $$PlannerTasksTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $PlannerTasksTable,
          PlannerTask,
          $$PlannerTasksTableFilterComposer,
          $$PlannerTasksTableOrderingComposer,
          $$PlannerTasksTableAnnotationComposer,
          $$PlannerTasksTableCreateCompanionBuilder,
          $$PlannerTasksTableUpdateCompanionBuilder,
          (
            PlannerTask,
            BaseReferences<_$AwakenDatabase, $PlannerTasksTable, PlannerTask>,
          ),
          PlannerTask,
          PrefetchHooks Function()
        > {
  $$PlannerTasksTableTableManager(_$AwakenDatabase db, $PlannerTasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlannerTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlannerTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlannerTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> dueDate = const Value.absent(),
                Value<String?> scheduledDate = const Value.absent(),
                Value<int> estimatedMinutes = const Value.absent(),
                Value<int> actualMinutes = const Value.absent(),
                Value<String> checklistJson = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String> recurrence = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<int?> completedAtUtc = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlannerTasksCompanion(
                id: id,
                title: title,
                notes: notes,
                category: category,
                priority: priority,
                status: status,
                dueDate: dueDate,
                scheduledDate: scheduledDate,
                estimatedMinutes: estimatedMinutes,
                actualMinutes: actualMinutes,
                checklistJson: checklistJson,
                tagsJson: tagsJson,
                recurrence: recurrence,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                completedAtUtc: completedAtUtc,
                revisionId: revisionId,
                deleted: deleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                Value<String> notes = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> priority = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> dueDate = const Value.absent(),
                Value<String?> scheduledDate = const Value.absent(),
                Value<int> estimatedMinutes = const Value.absent(),
                Value<int> actualMinutes = const Value.absent(),
                Value<String> checklistJson = const Value.absent(),
                Value<String> tagsJson = const Value.absent(),
                Value<String> recurrence = const Value.absent(),
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<int?> completedAtUtc = const Value.absent(),
                required String revisionId,
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlannerTasksCompanion.insert(
                id: id,
                title: title,
                notes: notes,
                category: category,
                priority: priority,
                status: status,
                dueDate: dueDate,
                scheduledDate: scheduledDate,
                estimatedMinutes: estimatedMinutes,
                actualMinutes: actualMinutes,
                checklistJson: checklistJson,
                tagsJson: tagsJson,
                recurrence: recurrence,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                completedAtUtc: completedAtUtc,
                revisionId: revisionId,
                deleted: deleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlannerTasksTable, PlannerTask>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $PlannerTasksTable,
                    PlannerTask
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlannerTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $PlannerTasksTable,
      PlannerTask,
      $$PlannerTasksTableFilterComposer,
      $$PlannerTasksTableOrderingComposer,
      $$PlannerTasksTableAnnotationComposer,
      $$PlannerTasksTableCreateCompanionBuilder,
      $$PlannerTasksTableUpdateCompanionBuilder,
      (
        PlannerTask,
        BaseReferences<_$AwakenDatabase, $PlannerTasksTable, PlannerTask>,
      ),
      PlannerTask,
      PrefetchHooks Function()
    >;
typedef $$PersonalCalendarsTableCreateCompanionBuilder =
    PersonalCalendarsCompanion Function({
      required String id,
      required String name,
      required int color,
      required String revisionId,
      Value<bool> deleted,
      Value<int> rowid,
    });
typedef $$PersonalCalendarsTableUpdateCompanionBuilder =
    PersonalCalendarsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> color,
      Value<String> revisionId,
      Value<bool> deleted,
      Value<int> rowid,
    });

final class $$PersonalCalendarsTableReferences
    extends
        BaseReferences<
          _$AwakenDatabase,
          $PersonalCalendarsTable,
          PersonalCalendar
        > {
  $$PersonalCalendarsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$CalendarEventsTable, List<CalendarEvent>>
  _calendarEventsRefsTable(_$AwakenDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.calendarEvents,
        aliasName: 'personal_calendars__id__calendar_events__calendar_id',
      );

  $$CalendarEventsTableProcessedTableManager get calendarEventsRefs {
    final manager = $$CalendarEventsTableTableManager(
      $_db,
      $_db.calendarEvents,
    ).filter((f) => f.calendarId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_calendarEventsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PersonalCalendarsTableFilterComposer
    extends Composer<_$AwakenDatabase, $PersonalCalendarsTable> {
  $$PersonalCalendarsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> calendarEventsRefs(
    Expression<bool> Function($$CalendarEventsTableFilterComposer f) f,
  ) {
    final $$CalendarEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.calendarEvents,
      getReferencedColumn: (t) => t.calendarId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CalendarEventsTableFilterComposer(
            $db: $db,
            $table: $db.calendarEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PersonalCalendarsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $PersonalCalendarsTable> {
  $$PersonalCalendarsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PersonalCalendarsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $PersonalCalendarsTable> {
  $$PersonalCalendarsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  Expression<T> calendarEventsRefs<T extends Object>(
    Expression<T> Function($$CalendarEventsTableAnnotationComposer a) f,
  ) {
    final $$CalendarEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.calendarEvents,
      getReferencedColumn: (t) => t.calendarId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CalendarEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.calendarEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PersonalCalendarsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $PersonalCalendarsTable,
          PersonalCalendar,
          $$PersonalCalendarsTableFilterComposer,
          $$PersonalCalendarsTableOrderingComposer,
          $$PersonalCalendarsTableAnnotationComposer,
          $$PersonalCalendarsTableCreateCompanionBuilder,
          $$PersonalCalendarsTableUpdateCompanionBuilder,
          (PersonalCalendar, $$PersonalCalendarsTableReferences),
          PersonalCalendar,
          PrefetchHooks Function({bool calendarEventsRefs})
        > {
  $$PersonalCalendarsTableTableManager(
    _$AwakenDatabase db,
    $PersonalCalendarsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PersonalCalendarsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PersonalCalendarsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PersonalCalendarsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonalCalendarsCompanion(
                id: id,
                name: name,
                color: color,
                revisionId: revisionId,
                deleted: deleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int color,
                required String revisionId,
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonalCalendarsCompanion.insert(
                id: id,
                name: name,
                color: color,
                revisionId: revisionId,
                deleted: deleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PersonalCalendarsTable, PersonalCalendar>(table),
                  $$PersonalCalendarsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({calendarEventsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (calendarEventsRefs) db.calendarEvents,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (calendarEventsRefs)
                    await $_getPrefetchedDataByColumns<
                      PersonalCalendar,
                      $PersonalCalendarsTable,
                      CalendarEvent,
                      $CalendarEventsTable
                    >(
                      currentTable: table,
                      referencedTable: $$PersonalCalendarsTableReferences
                          ._calendarEventsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PersonalCalendarsTableReferences(
                            db,
                            table,
                            p0,
                          ).calendarEventsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'calendar_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PersonalCalendarsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $PersonalCalendarsTable,
      PersonalCalendar,
      $$PersonalCalendarsTableFilterComposer,
      $$PersonalCalendarsTableOrderingComposer,
      $$PersonalCalendarsTableAnnotationComposer,
      $$PersonalCalendarsTableCreateCompanionBuilder,
      $$PersonalCalendarsTableUpdateCompanionBuilder,
      (PersonalCalendar, $$PersonalCalendarsTableReferences),
      PersonalCalendar,
      PrefetchHooks Function({bool calendarEventsRefs})
    >;
typedef $$CalendarEventsTableCreateCompanionBuilder =
    CalendarEventsCompanion Function({
      required String id,
      required String calendarId,
      required String title,
      Value<String> description,
      Value<String> location,
      Value<bool> allDay,
      required int startUtc,
      required int endUtc,
      Value<String?> startDate,
      Value<String?> endDate,
      Value<String> recurrence,
      required int createdAtUtc,
      required int updatedAtUtc,
      required String revisionId,
      Value<bool> deleted,
      Value<int> rowid,
    });
typedef $$CalendarEventsTableUpdateCompanionBuilder =
    CalendarEventsCompanion Function({
      Value<String> id,
      Value<String> calendarId,
      Value<String> title,
      Value<String> description,
      Value<String> location,
      Value<bool> allDay,
      Value<int> startUtc,
      Value<int> endUtc,
      Value<String?> startDate,
      Value<String?> endDate,
      Value<String> recurrence,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<String> revisionId,
      Value<bool> deleted,
      Value<int> rowid,
    });

final class $$CalendarEventsTableReferences
    extends
        BaseReferences<_$AwakenDatabase, $CalendarEventsTable, CalendarEvent> {
  $$CalendarEventsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PersonalCalendarsTable _calendarIdTable(_$AwakenDatabase db) => db
      .personalCalendars
      .createAlias('calendar_events__calendar_id__personal_calendars__id');

  $$PersonalCalendarsTableProcessedTableManager get calendarId {
    final $_column = $_itemColumn<String>('calendar_id')!;

    final manager = $$PersonalCalendarsTableTableManager(
      $_db,
      $_db.personalCalendars,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_calendarIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CalendarEventsTableFilterComposer
    extends Composer<_$AwakenDatabase, $CalendarEventsTable> {
  $$CalendarEventsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allDay => $composableBuilder(
    column: $table.allDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startUtc => $composableBuilder(
    column: $table.startUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endUtc => $composableBuilder(
    column: $table.endUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  $$PersonalCalendarsTableFilterComposer get calendarId {
    final $$PersonalCalendarsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.calendarId,
      referencedTable: $db.personalCalendars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonalCalendarsTableFilterComposer(
            $db: $db,
            $table: $db.personalCalendars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalendarEventsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $CalendarEventsTable> {
  $$CalendarEventsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allDay => $composableBuilder(
    column: $table.allDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startUtc => $composableBuilder(
    column: $table.startUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endUtc => $composableBuilder(
    column: $table.endUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  $$PersonalCalendarsTableOrderingComposer get calendarId {
    final $$PersonalCalendarsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.calendarId,
      referencedTable: $db.personalCalendars,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PersonalCalendarsTableOrderingComposer(
            $db: $db,
            $table: $db.personalCalendars,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalendarEventsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $CalendarEventsTable> {
  $$CalendarEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<bool> get allDay =>
      $composableBuilder(column: $table.allDay, builder: (column) => column);

  GeneratedColumn<int> get startUtc =>
      $composableBuilder(column: $table.startUtc, builder: (column) => column);

  GeneratedColumn<int> get endUtc =>
      $composableBuilder(column: $table.endUtc, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get recurrence => $composableBuilder(
    column: $table.recurrence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  $$PersonalCalendarsTableAnnotationComposer get calendarId {
    final $$PersonalCalendarsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.calendarId,
          referencedTable: $db.personalCalendars,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PersonalCalendarsTableAnnotationComposer(
                $db: $db,
                $table: $db.personalCalendars,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$CalendarEventsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $CalendarEventsTable,
          CalendarEvent,
          $$CalendarEventsTableFilterComposer,
          $$CalendarEventsTableOrderingComposer,
          $$CalendarEventsTableAnnotationComposer,
          $$CalendarEventsTableCreateCompanionBuilder,
          $$CalendarEventsTableUpdateCompanionBuilder,
          (CalendarEvent, $$CalendarEventsTableReferences),
          CalendarEvent,
          PrefetchHooks Function({bool calendarId})
        > {
  $$CalendarEventsTableTableManager(
    _$AwakenDatabase db,
    $CalendarEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CalendarEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CalendarEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CalendarEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> calendarId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<bool> allDay = const Value.absent(),
                Value<int> startUtc = const Value.absent(),
                Value<int> endUtc = const Value.absent(),
                Value<String?> startDate = const Value.absent(),
                Value<String?> endDate = const Value.absent(),
                Value<String> recurrence = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CalendarEventsCompanion(
                id: id,
                calendarId: calendarId,
                title: title,
                description: description,
                location: location,
                allDay: allDay,
                startUtc: startUtc,
                endUtc: endUtc,
                startDate: startDate,
                endDate: endDate,
                recurrence: recurrence,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                revisionId: revisionId,
                deleted: deleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String calendarId,
                required String title,
                Value<String> description = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<bool> allDay = const Value.absent(),
                required int startUtc,
                required int endUtc,
                Value<String?> startDate = const Value.absent(),
                Value<String?> endDate = const Value.absent(),
                Value<String> recurrence = const Value.absent(),
                required int createdAtUtc,
                required int updatedAtUtc,
                required String revisionId,
                Value<bool> deleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CalendarEventsCompanion.insert(
                id: id,
                calendarId: calendarId,
                title: title,
                description: description,
                location: location,
                allDay: allDay,
                startUtc: startUtc,
                endUtc: endUtc,
                startDate: startDate,
                endDate: endDate,
                recurrence: recurrence,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                revisionId: revisionId,
                deleted: deleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CalendarEventsTable, CalendarEvent>(table),
                  $$CalendarEventsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({calendarId = false}) {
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
                    if (calendarId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.calendarId,
                                referencedTable: $$CalendarEventsTableReferences
                                    ._calendarIdTable(db),
                                referencedColumn:
                                    $$CalendarEventsTableReferences
                                        ._calendarIdTable(db)
                                        .id,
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

typedef $$CalendarEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $CalendarEventsTable,
      CalendarEvent,
      $$CalendarEventsTableFilterComposer,
      $$CalendarEventsTableOrderingComposer,
      $$CalendarEventsTableAnnotationComposer,
      $$CalendarEventsTableCreateCompanionBuilder,
      $$CalendarEventsTableUpdateCompanionBuilder,
      (CalendarEvent, $$CalendarEventsTableReferences),
      CalendarEvent,
      PrefetchHooks Function({bool calendarId})
    >;
typedef $$HabitDefinitionsTableCreateCompanionBuilder =
    HabitDefinitionsCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String title,
      required String category,
      required String trackingType,
      required String unit,
      required double target,
      required String frequency,
      required String weekdaysJson,
      required int weeklyTarget,
      required String startDate,
      required String routine,
      required int color,
      Value<String?> goalId,
      required bool archived,
      Value<int> rowid,
    });
typedef $$HabitDefinitionsTableUpdateCompanionBuilder =
    HabitDefinitionsCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> title,
      Value<String> category,
      Value<String> trackingType,
      Value<String> unit,
      Value<double> target,
      Value<String> frequency,
      Value<String> weekdaysJson,
      Value<int> weeklyTarget,
      Value<String> startDate,
      Value<String> routine,
      Value<int> color,
      Value<String?> goalId,
      Value<bool> archived,
      Value<int> rowid,
    });

class $$HabitDefinitionsTableFilterComposer
    extends Composer<_$AwakenDatabase, $HabitDefinitionsTable> {
  $$HabitDefinitionsTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trackingType => $composableBuilder(
    column: $table.trackingType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weekdaysJson => $composableBuilder(
    column: $table.weekdaysJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyTarget => $composableBuilder(
    column: $table.weeklyTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get routine => $composableBuilder(
    column: $table.routine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goalId => $composableBuilder(
    column: $table.goalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HabitDefinitionsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $HabitDefinitionsTable> {
  $$HabitDefinitionsTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackingType => $composableBuilder(
    column: $table.trackingType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weekdaysJson => $composableBuilder(
    column: $table.weekdaysJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyTarget => $composableBuilder(
    column: $table.weeklyTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get routine => $composableBuilder(
    column: $table.routine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalId => $composableBuilder(
    column: $table.goalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HabitDefinitionsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $HabitDefinitionsTable> {
  $$HabitDefinitionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get trackingType => $composableBuilder(
    column: $table.trackingType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<String> get weekdaysJson => $composableBuilder(
    column: $table.weekdaysJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weeklyTarget => $composableBuilder(
    column: $table.weeklyTarget,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get routine =>
      $composableBuilder(column: $table.routine, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get goalId =>
      $composableBuilder(column: $table.goalId, builder: (column) => column);

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);
}

class $$HabitDefinitionsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $HabitDefinitionsTable,
          HabitDefinition,
          $$HabitDefinitionsTableFilterComposer,
          $$HabitDefinitionsTableOrderingComposer,
          $$HabitDefinitionsTableAnnotationComposer,
          $$HabitDefinitionsTableCreateCompanionBuilder,
          $$HabitDefinitionsTableUpdateCompanionBuilder,
          (
            HabitDefinition,
            BaseReferences<
              _$AwakenDatabase,
              $HabitDefinitionsTable,
              HabitDefinition
            >,
          ),
          HabitDefinition,
          PrefetchHooks Function()
        > {
  $$HabitDefinitionsTableTableManager(
    _$AwakenDatabase db,
    $HabitDefinitionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HabitDefinitionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HabitDefinitionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HabitDefinitionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> trackingType = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double> target = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<String> weekdaysJson = const Value.absent(),
                Value<int> weeklyTarget = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> routine = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<String?> goalId = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HabitDefinitionsCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                category: category,
                trackingType: trackingType,
                unit: unit,
                target: target,
                frequency: frequency,
                weekdaysJson: weekdaysJson,
                weeklyTarget: weeklyTarget,
                startDate: startDate,
                routine: routine,
                color: color,
                goalId: goalId,
                archived: archived,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String title,
                required String category,
                required String trackingType,
                required String unit,
                required double target,
                required String frequency,
                required String weekdaysJson,
                required int weeklyTarget,
                required String startDate,
                required String routine,
                required int color,
                Value<String?> goalId = const Value.absent(),
                required bool archived,
                Value<int> rowid = const Value.absent(),
              }) => HabitDefinitionsCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                category: category,
                trackingType: trackingType,
                unit: unit,
                target: target,
                frequency: frequency,
                weekdaysJson: weekdaysJson,
                weeklyTarget: weeklyTarget,
                startDate: startDate,
                routine: routine,
                color: color,
                goalId: goalId,
                archived: archived,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HabitDefinitionsTable, HabitDefinition>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $HabitDefinitionsTable,
                    HabitDefinition
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HabitDefinitionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $HabitDefinitionsTable,
      HabitDefinition,
      $$HabitDefinitionsTableFilterComposer,
      $$HabitDefinitionsTableOrderingComposer,
      $$HabitDefinitionsTableAnnotationComposer,
      $$HabitDefinitionsTableCreateCompanionBuilder,
      $$HabitDefinitionsTableUpdateCompanionBuilder,
      (
        HabitDefinition,
        BaseReferences<
          _$AwakenDatabase,
          $HabitDefinitionsTable,
          HabitDefinition
        >,
      ),
      HabitDefinition,
      PrefetchHooks Function()
    >;
typedef $$HabitLogsTableCreateCompanionBuilder =
    HabitLogsCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String habitId,
      required String date,
      required double amount,
      required String status,
      required String notes,
      Value<int> rowid,
    });
typedef $$HabitLogsTableUpdateCompanionBuilder =
    HabitLogsCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> habitId,
      Value<String> date,
      Value<double> amount,
      Value<String> status,
      Value<String> notes,
      Value<int> rowid,
    });

class $$HabitLogsTableFilterComposer
    extends Composer<_$AwakenDatabase, $HabitLogsTable> {
  $$HabitLogsTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get habitId => $composableBuilder(
    column: $table.habitId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HabitLogsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $HabitLogsTable> {
  $$HabitLogsTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get habitId => $composableBuilder(
    column: $table.habitId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HabitLogsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $HabitLogsTable> {
  $$HabitLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get habitId =>
      $composableBuilder(column: $table.habitId, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$HabitLogsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $HabitLogsTable,
          HabitLog,
          $$HabitLogsTableFilterComposer,
          $$HabitLogsTableOrderingComposer,
          $$HabitLogsTableAnnotationComposer,
          $$HabitLogsTableCreateCompanionBuilder,
          $$HabitLogsTableUpdateCompanionBuilder,
          (
            HabitLog,
            BaseReferences<_$AwakenDatabase, $HabitLogsTable, HabitLog>,
          ),
          HabitLog,
          PrefetchHooks Function()
        > {
  $$HabitLogsTableTableManager(_$AwakenDatabase db, $HabitLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HabitLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HabitLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HabitLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> habitId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HabitLogsCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                habitId: habitId,
                date: date,
                amount: amount,
                status: status,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String habitId,
                required String date,
                required double amount,
                required String status,
                required String notes,
                Value<int> rowid = const Value.absent(),
              }) => HabitLogsCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                habitId: habitId,
                date: date,
                amount: amount,
                status: status,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HabitLogsTable, HabitLog>(table),
                  BaseReferences<_$AwakenDatabase, $HabitLogsTable, HabitLog>(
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

typedef $$HabitLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $HabitLogsTable,
      HabitLog,
      $$HabitLogsTableFilterComposer,
      $$HabitLogsTableOrderingComposer,
      $$HabitLogsTableAnnotationComposer,
      $$HabitLogsTableCreateCompanionBuilder,
      $$HabitLogsTableUpdateCompanionBuilder,
      (HabitLog, BaseReferences<_$AwakenDatabase, $HabitLogsTable, HabitLog>),
      HabitLog,
      PrefetchHooks Function()
    >;
typedef $$GoalDefinitionsTableCreateCompanionBuilder =
    GoalDefinitionsCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String title,
      required String description,
      required String category,
      required String period,
      required String trackingType,
      required String unit,
      required double target,
      required String startDate,
      Value<String?> endDate,
      required String status,
      Value<String?> linkedTaskId,
      Value<String?> previousGoalId,
      Value<int> rowid,
    });
typedef $$GoalDefinitionsTableUpdateCompanionBuilder =
    GoalDefinitionsCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> title,
      Value<String> description,
      Value<String> category,
      Value<String> period,
      Value<String> trackingType,
      Value<String> unit,
      Value<double> target,
      Value<String> startDate,
      Value<String?> endDate,
      Value<String> status,
      Value<String?> linkedTaskId,
      Value<String?> previousGoalId,
      Value<int> rowid,
    });

class $$GoalDefinitionsTableFilterComposer
    extends Composer<_$AwakenDatabase, $GoalDefinitionsTable> {
  $$GoalDefinitionsTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get trackingType => $composableBuilder(
    column: $table.trackingType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get linkedTaskId => $composableBuilder(
    column: $table.linkedTaskId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get previousGoalId => $composableBuilder(
    column: $table.previousGoalId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GoalDefinitionsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $GoalDefinitionsTable> {
  $$GoalDefinitionsTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get trackingType => $composableBuilder(
    column: $table.trackingType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get linkedTaskId => $composableBuilder(
    column: $table.linkedTaskId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get previousGoalId => $composableBuilder(
    column: $table.previousGoalId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GoalDefinitionsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $GoalDefinitionsTable> {
  $$GoalDefinitionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get period =>
      $composableBuilder(column: $table.period, builder: (column) => column);

  GeneratedColumn<String> get trackingType => $composableBuilder(
    column: $table.trackingType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get linkedTaskId => $composableBuilder(
    column: $table.linkedTaskId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get previousGoalId => $composableBuilder(
    column: $table.previousGoalId,
    builder: (column) => column,
  );
}

class $$GoalDefinitionsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $GoalDefinitionsTable,
          GoalDefinition,
          $$GoalDefinitionsTableFilterComposer,
          $$GoalDefinitionsTableOrderingComposer,
          $$GoalDefinitionsTableAnnotationComposer,
          $$GoalDefinitionsTableCreateCompanionBuilder,
          $$GoalDefinitionsTableUpdateCompanionBuilder,
          (
            GoalDefinition,
            BaseReferences<
              _$AwakenDatabase,
              $GoalDefinitionsTable,
              GoalDefinition
            >,
          ),
          GoalDefinition,
          PrefetchHooks Function()
        > {
  $$GoalDefinitionsTableTableManager(
    _$AwakenDatabase db,
    $GoalDefinitionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalDefinitionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GoalDefinitionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GoalDefinitionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> period = const Value.absent(),
                Value<String> trackingType = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double> target = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String?> endDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> linkedTaskId = const Value.absent(),
                Value<String?> previousGoalId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GoalDefinitionsCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                description: description,
                category: category,
                period: period,
                trackingType: trackingType,
                unit: unit,
                target: target,
                startDate: startDate,
                endDate: endDate,
                status: status,
                linkedTaskId: linkedTaskId,
                previousGoalId: previousGoalId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String title,
                required String description,
                required String category,
                required String period,
                required String trackingType,
                required String unit,
                required double target,
                required String startDate,
                Value<String?> endDate = const Value.absent(),
                required String status,
                Value<String?> linkedTaskId = const Value.absent(),
                Value<String?> previousGoalId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GoalDefinitionsCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                description: description,
                category: category,
                period: period,
                trackingType: trackingType,
                unit: unit,
                target: target,
                startDate: startDate,
                endDate: endDate,
                status: status,
                linkedTaskId: linkedTaskId,
                previousGoalId: previousGoalId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GoalDefinitionsTable, GoalDefinition>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $GoalDefinitionsTable,
                    GoalDefinition
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GoalDefinitionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $GoalDefinitionsTable,
      GoalDefinition,
      $$GoalDefinitionsTableFilterComposer,
      $$GoalDefinitionsTableOrderingComposer,
      $$GoalDefinitionsTableAnnotationComposer,
      $$GoalDefinitionsTableCreateCompanionBuilder,
      $$GoalDefinitionsTableUpdateCompanionBuilder,
      (
        GoalDefinition,
        BaseReferences<_$AwakenDatabase, $GoalDefinitionsTable, GoalDefinition>,
      ),
      GoalDefinition,
      PrefetchHooks Function()
    >;
typedef $$GoalMilestonesTableCreateCompanionBuilder =
    GoalMilestonesCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String goalId,
      required String title,
      Value<String?> dueDate,
      required bool completed,
      Value<int> rowid,
    });
typedef $$GoalMilestonesTableUpdateCompanionBuilder =
    GoalMilestonesCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> goalId,
      Value<String> title,
      Value<String?> dueDate,
      Value<bool> completed,
      Value<int> rowid,
    });

class $$GoalMilestonesTableFilterComposer
    extends Composer<_$AwakenDatabase, $GoalMilestonesTable> {
  $$GoalMilestonesTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goalId => $composableBuilder(
    column: $table.goalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GoalMilestonesTableOrderingComposer
    extends Composer<_$AwakenDatabase, $GoalMilestonesTable> {
  $$GoalMilestonesTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalId => $composableBuilder(
    column: $table.goalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get completed => $composableBuilder(
    column: $table.completed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GoalMilestonesTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $GoalMilestonesTable> {
  $$GoalMilestonesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get goalId =>
      $composableBuilder(column: $table.goalId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<bool> get completed =>
      $composableBuilder(column: $table.completed, builder: (column) => column);
}

class $$GoalMilestonesTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $GoalMilestonesTable,
          GoalMilestone,
          $$GoalMilestonesTableFilterComposer,
          $$GoalMilestonesTableOrderingComposer,
          $$GoalMilestonesTableAnnotationComposer,
          $$GoalMilestonesTableCreateCompanionBuilder,
          $$GoalMilestonesTableUpdateCompanionBuilder,
          (
            GoalMilestone,
            BaseReferences<
              _$AwakenDatabase,
              $GoalMilestonesTable,
              GoalMilestone
            >,
          ),
          GoalMilestone,
          PrefetchHooks Function()
        > {
  $$GoalMilestonesTableTableManager(
    _$AwakenDatabase db,
    $GoalMilestonesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalMilestonesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GoalMilestonesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GoalMilestonesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> goalId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> dueDate = const Value.absent(),
                Value<bool> completed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GoalMilestonesCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                goalId: goalId,
                title: title,
                dueDate: dueDate,
                completed: completed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String goalId,
                required String title,
                Value<String?> dueDate = const Value.absent(),
                required bool completed,
                Value<int> rowid = const Value.absent(),
              }) => GoalMilestonesCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                goalId: goalId,
                title: title,
                dueDate: dueDate,
                completed: completed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GoalMilestonesTable, GoalMilestone>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $GoalMilestonesTable,
                    GoalMilestone
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GoalMilestonesTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $GoalMilestonesTable,
      GoalMilestone,
      $$GoalMilestonesTableFilterComposer,
      $$GoalMilestonesTableOrderingComposer,
      $$GoalMilestonesTableAnnotationComposer,
      $$GoalMilestonesTableCreateCompanionBuilder,
      $$GoalMilestonesTableUpdateCompanionBuilder,
      (
        GoalMilestone,
        BaseReferences<_$AwakenDatabase, $GoalMilestonesTable, GoalMilestone>,
      ),
      GoalMilestone,
      PrefetchHooks Function()
    >;
typedef $$GoalProgressEntriesTableCreateCompanionBuilder =
    GoalProgressEntriesCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String goalId,
      required String date,
      required double amount,
      required String entryType,
      required String notes,
      Value<int> rowid,
    });
typedef $$GoalProgressEntriesTableUpdateCompanionBuilder =
    GoalProgressEntriesCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> goalId,
      Value<String> date,
      Value<double> amount,
      Value<String> entryType,
      Value<String> notes,
      Value<int> rowid,
    });

class $$GoalProgressEntriesTableFilterComposer
    extends Composer<_$AwakenDatabase, $GoalProgressEntriesTable> {
  $$GoalProgressEntriesTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goalId => $composableBuilder(
    column: $table.goalId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GoalProgressEntriesTableOrderingComposer
    extends Composer<_$AwakenDatabase, $GoalProgressEntriesTable> {
  $$GoalProgressEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goalId => $composableBuilder(
    column: $table.goalId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryType => $composableBuilder(
    column: $table.entryType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GoalProgressEntriesTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $GoalProgressEntriesTable> {
  $$GoalProgressEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get goalId =>
      $composableBuilder(column: $table.goalId, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get entryType =>
      $composableBuilder(column: $table.entryType, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$GoalProgressEntriesTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $GoalProgressEntriesTable,
          GoalProgressEntry,
          $$GoalProgressEntriesTableFilterComposer,
          $$GoalProgressEntriesTableOrderingComposer,
          $$GoalProgressEntriesTableAnnotationComposer,
          $$GoalProgressEntriesTableCreateCompanionBuilder,
          $$GoalProgressEntriesTableUpdateCompanionBuilder,
          (
            GoalProgressEntry,
            BaseReferences<
              _$AwakenDatabase,
              $GoalProgressEntriesTable,
              GoalProgressEntry
            >,
          ),
          GoalProgressEntry,
          PrefetchHooks Function()
        > {
  $$GoalProgressEntriesTableTableManager(
    _$AwakenDatabase db,
    $GoalProgressEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GoalProgressEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GoalProgressEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$GoalProgressEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> goalId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> entryType = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => GoalProgressEntriesCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                goalId: goalId,
                date: date,
                amount: amount,
                entryType: entryType,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String goalId,
                required String date,
                required double amount,
                required String entryType,
                required String notes,
                Value<int> rowid = const Value.absent(),
              }) => GoalProgressEntriesCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                goalId: goalId,
                date: date,
                amount: amount,
                entryType: entryType,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GoalProgressEntriesTable, GoalProgressEntry>(
                    table,
                  ),
                  BaseReferences<
                    _$AwakenDatabase,
                    $GoalProgressEntriesTable,
                    GoalProgressEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GoalProgressEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $GoalProgressEntriesTable,
      GoalProgressEntry,
      $$GoalProgressEntriesTableFilterComposer,
      $$GoalProgressEntriesTableOrderingComposer,
      $$GoalProgressEntriesTableAnnotationComposer,
      $$GoalProgressEntriesTableCreateCompanionBuilder,
      $$GoalProgressEntriesTableUpdateCompanionBuilder,
      (
        GoalProgressEntry,
        BaseReferences<
          _$AwakenDatabase,
          $GoalProgressEntriesTable,
          GoalProgressEntry
        >,
      ),
      GoalProgressEntry,
      PrefetchHooks Function()
    >;
typedef $$FocusSessionsTableCreateCompanionBuilder =
    FocusSessionsCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String title,
      required String category,
      required String mode,
      required String status,
      required int plannedSeconds,
      required int accumulatedSeconds,
      required int startedAtUtc,
      Value<int?> runningSinceUtc,
      Value<int?> endedAtUtc,
      Value<String?> taskId,
      required String distractionsJson,
      Value<int> rowid,
    });
typedef $$FocusSessionsTableUpdateCompanionBuilder =
    FocusSessionsCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> title,
      Value<String> category,
      Value<String> mode,
      Value<String> status,
      Value<int> plannedSeconds,
      Value<int> accumulatedSeconds,
      Value<int> startedAtUtc,
      Value<int?> runningSinceUtc,
      Value<int?> endedAtUtc,
      Value<String?> taskId,
      Value<String> distractionsJson,
      Value<int> rowid,
    });

class $$FocusSessionsTableFilterComposer
    extends Composer<_$AwakenDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plannedSeconds => $composableBuilder(
    column: $table.plannedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get runningSinceUtc => $composableBuilder(
    column: $table.runningSinceUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endedAtUtc => $composableBuilder(
    column: $table.endedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get distractionsJson => $composableBuilder(
    column: $table.distractionsJson,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FocusSessionsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plannedSeconds => $composableBuilder(
    column: $table.plannedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get runningSinceUtc => $composableBuilder(
    column: $table.runningSinceUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endedAtUtc => $composableBuilder(
    column: $table.endedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taskId => $composableBuilder(
    column: $table.taskId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get distractionsJson => $composableBuilder(
    column: $table.distractionsJson,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FocusSessionsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $FocusSessionsTable> {
  $$FocusSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get plannedSeconds => $composableBuilder(
    column: $table.plannedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get accumulatedSeconds => $composableBuilder(
    column: $table.accumulatedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get startedAtUtc => $composableBuilder(
    column: $table.startedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get runningSinceUtc => $composableBuilder(
    column: $table.runningSinceUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endedAtUtc => $composableBuilder(
    column: $table.endedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get taskId =>
      $composableBuilder(column: $table.taskId, builder: (column) => column);

  GeneratedColumn<String> get distractionsJson => $composableBuilder(
    column: $table.distractionsJson,
    builder: (column) => column,
  );
}

class $$FocusSessionsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $FocusSessionsTable,
          FocusSession,
          $$FocusSessionsTableFilterComposer,
          $$FocusSessionsTableOrderingComposer,
          $$FocusSessionsTableAnnotationComposer,
          $$FocusSessionsTableCreateCompanionBuilder,
          $$FocusSessionsTableUpdateCompanionBuilder,
          (
            FocusSession,
            BaseReferences<_$AwakenDatabase, $FocusSessionsTable, FocusSession>,
          ),
          FocusSession,
          PrefetchHooks Function()
        > {
  $$FocusSessionsTableTableManager(
    _$AwakenDatabase db,
    $FocusSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FocusSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FocusSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FocusSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> plannedSeconds = const Value.absent(),
                Value<int> accumulatedSeconds = const Value.absent(),
                Value<int> startedAtUtc = const Value.absent(),
                Value<int?> runningSinceUtc = const Value.absent(),
                Value<int?> endedAtUtc = const Value.absent(),
                Value<String?> taskId = const Value.absent(),
                Value<String> distractionsJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FocusSessionsCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                category: category,
                mode: mode,
                status: status,
                plannedSeconds: plannedSeconds,
                accumulatedSeconds: accumulatedSeconds,
                startedAtUtc: startedAtUtc,
                runningSinceUtc: runningSinceUtc,
                endedAtUtc: endedAtUtc,
                taskId: taskId,
                distractionsJson: distractionsJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String title,
                required String category,
                required String mode,
                required String status,
                required int plannedSeconds,
                required int accumulatedSeconds,
                required int startedAtUtc,
                Value<int?> runningSinceUtc = const Value.absent(),
                Value<int?> endedAtUtc = const Value.absent(),
                Value<String?> taskId = const Value.absent(),
                required String distractionsJson,
                Value<int> rowid = const Value.absent(),
              }) => FocusSessionsCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                category: category,
                mode: mode,
                status: status,
                plannedSeconds: plannedSeconds,
                accumulatedSeconds: accumulatedSeconds,
                startedAtUtc: startedAtUtc,
                runningSinceUtc: runningSinceUtc,
                endedAtUtc: endedAtUtc,
                taskId: taskId,
                distractionsJson: distractionsJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FocusSessionsTable, FocusSession>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $FocusSessionsTable,
                    FocusSession
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FocusSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $FocusSessionsTable,
      FocusSession,
      $$FocusSessionsTableFilterComposer,
      $$FocusSessionsTableOrderingComposer,
      $$FocusSessionsTableAnnotationComposer,
      $$FocusSessionsTableCreateCompanionBuilder,
      $$FocusSessionsTableUpdateCompanionBuilder,
      (
        FocusSession,
        BaseReferences<_$AwakenDatabase, $FocusSessionsTable, FocusSession>,
      ),
      FocusSession,
      PrefetchHooks Function()
    >;
typedef $$FocusTargetsTableCreateCompanionBuilder =
    FocusTargetsCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String period,
      required int targetMinutes,
      Value<int> rowid,
    });
typedef $$FocusTargetsTableUpdateCompanionBuilder =
    FocusTargetsCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> period,
      Value<int> targetMinutes,
      Value<int> rowid,
    });

class $$FocusTargetsTableFilterComposer
    extends Composer<_$AwakenDatabase, $FocusTargetsTable> {
  $$FocusTargetsTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FocusTargetsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $FocusTargetsTable> {
  $$FocusTargetsTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get period => $composableBuilder(
    column: $table.period,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FocusTargetsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $FocusTargetsTable> {
  $$FocusTargetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get period =>
      $composableBuilder(column: $table.period, builder: (column) => column);

  GeneratedColumn<int> get targetMinutes => $composableBuilder(
    column: $table.targetMinutes,
    builder: (column) => column,
  );
}

class $$FocusTargetsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $FocusTargetsTable,
          FocusTarget,
          $$FocusTargetsTableFilterComposer,
          $$FocusTargetsTableOrderingComposer,
          $$FocusTargetsTableAnnotationComposer,
          $$FocusTargetsTableCreateCompanionBuilder,
          $$FocusTargetsTableUpdateCompanionBuilder,
          (
            FocusTarget,
            BaseReferences<_$AwakenDatabase, $FocusTargetsTable, FocusTarget>,
          ),
          FocusTarget,
          PrefetchHooks Function()
        > {
  $$FocusTargetsTableTableManager(_$AwakenDatabase db, $FocusTargetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FocusTargetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FocusTargetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FocusTargetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> period = const Value.absent(),
                Value<int> targetMinutes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FocusTargetsCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                period: period,
                targetMinutes: targetMinutes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String period,
                required int targetMinutes,
                Value<int> rowid = const Value.absent(),
              }) => FocusTargetsCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                period: period,
                targetMinutes: targetMinutes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FocusTargetsTable, FocusTarget>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $FocusTargetsTable,
                    FocusTarget
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FocusTargetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $FocusTargetsTable,
      FocusTarget,
      $$FocusTargetsTableFilterComposer,
      $$FocusTargetsTableOrderingComposer,
      $$FocusTargetsTableAnnotationComposer,
      $$FocusTargetsTableCreateCompanionBuilder,
      $$FocusTargetsTableUpdateCompanionBuilder,
      (
        FocusTarget,
        BaseReferences<_$AwakenDatabase, $FocusTargetsTable, FocusTarget>,
      ),
      FocusTarget,
      PrefetchHooks Function()
    >;
typedef $$AcademicProfilesTableCreateCompanionBuilder =
    AcademicProfilesCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String title,
      required String program,
      required String notes,
      Value<int> rowid,
    });
typedef $$AcademicProfilesTableUpdateCompanionBuilder =
    AcademicProfilesCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> title,
      Value<String> program,
      Value<String> notes,
      Value<int> rowid,
    });

class $$AcademicProfilesTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicProfilesTable> {
  $$AcademicProfilesTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get program => $composableBuilder(
    column: $table.program,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicProfilesTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicProfilesTable> {
  $$AcademicProfilesTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get program => $composableBuilder(
    column: $table.program,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicProfilesTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicProfilesTable> {
  $$AcademicProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get program =>
      $composableBuilder(column: $table.program, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$AcademicProfilesTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicProfilesTable,
          AcademicProfile,
          $$AcademicProfilesTableFilterComposer,
          $$AcademicProfilesTableOrderingComposer,
          $$AcademicProfilesTableAnnotationComposer,
          $$AcademicProfilesTableCreateCompanionBuilder,
          $$AcademicProfilesTableUpdateCompanionBuilder,
          (
            AcademicProfile,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicProfilesTable,
              AcademicProfile
            >,
          ),
          AcademicProfile,
          PrefetchHooks Function()
        > {
  $$AcademicProfilesTableTableManager(
    _$AwakenDatabase db,
    $AcademicProfilesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademicProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> program = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicProfilesCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                program: program,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String title,
                required String program,
                required String notes,
                Value<int> rowid = const Value.absent(),
              }) => AcademicProfilesCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                program: program,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcademicProfilesTable, AcademicProfile>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicProfilesTable,
                    AcademicProfile
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicProfilesTable,
      AcademicProfile,
      $$AcademicProfilesTableFilterComposer,
      $$AcademicProfilesTableOrderingComposer,
      $$AcademicProfilesTableAnnotationComposer,
      $$AcademicProfilesTableCreateCompanionBuilder,
      $$AcademicProfilesTableUpdateCompanionBuilder,
      (
        AcademicProfile,
        BaseReferences<
          _$AwakenDatabase,
          $AcademicProfilesTable,
          AcademicProfile
        >,
      ),
      AcademicProfile,
      PrefetchHooks Function()
    >;
typedef $$AcademicSemestersTableCreateCompanionBuilder =
    AcademicSemestersCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String title,
      required String profileId,
      required String startDate,
      required String endDate,
      required String status,
      Value<int> rowid,
    });
typedef $$AcademicSemestersTableUpdateCompanionBuilder =
    AcademicSemestersCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> title,
      Value<String> profileId,
      Value<String> startDate,
      Value<String> endDate,
      Value<String> status,
      Value<int> rowid,
    });

class $$AcademicSemestersTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicSemestersTable> {
  $$AcademicSemestersTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicSemestersTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicSemestersTable> {
  $$AcademicSemestersTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileId => $composableBuilder(
    column: $table.profileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicSemestersTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicSemestersTable> {
  $$AcademicSemestersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$AcademicSemestersTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicSemestersTable,
          AcademicSemester,
          $$AcademicSemestersTableFilterComposer,
          $$AcademicSemestersTableOrderingComposer,
          $$AcademicSemestersTableAnnotationComposer,
          $$AcademicSemestersTableCreateCompanionBuilder,
          $$AcademicSemestersTableUpdateCompanionBuilder,
          (
            AcademicSemester,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicSemestersTable,
              AcademicSemester
            >,
          ),
          AcademicSemester,
          PrefetchHooks Function()
        > {
  $$AcademicSemestersTableTableManager(
    _$AwakenDatabase db,
    $AcademicSemestersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicSemestersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicSemestersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademicSemestersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> endDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicSemestersCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                profileId: profileId,
                startDate: startDate,
                endDate: endDate,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String title,
                required String profileId,
                required String startDate,
                required String endDate,
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => AcademicSemestersCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                profileId: profileId,
                startDate: startDate,
                endDate: endDate,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcademicSemestersTable, AcademicSemester>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicSemestersTable,
                    AcademicSemester
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicSemestersTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicSemestersTable,
      AcademicSemester,
      $$AcademicSemestersTableFilterComposer,
      $$AcademicSemestersTableOrderingComposer,
      $$AcademicSemestersTableAnnotationComposer,
      $$AcademicSemestersTableCreateCompanionBuilder,
      $$AcademicSemestersTableUpdateCompanionBuilder,
      (
        AcademicSemester,
        BaseReferences<
          _$AwakenDatabase,
          $AcademicSemestersTable,
          AcademicSemester
        >,
      ),
      AcademicSemester,
      PrefetchHooks Function()
    >;
typedef $$AcademicSubjectsTableCreateCompanionBuilder =
    AcademicSubjectsCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String title,
      required String semesterId,
      required String code,
      required double credits,
      required double target,
      Value<int> rowid,
    });
typedef $$AcademicSubjectsTableUpdateCompanionBuilder =
    AcademicSubjectsCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> title,
      Value<String> semesterId,
      Value<String> code,
      Value<double> credits,
      Value<double> target,
      Value<int> rowid,
    });

class $$AcademicSubjectsTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicSubjectsTable> {
  $$AcademicSubjectsTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get credits => $composableBuilder(
    column: $table.credits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicSubjectsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicSubjectsTable> {
  $$AcademicSubjectsTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get credits => $composableBuilder(
    column: $table.credits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get target => $composableBuilder(
    column: $table.target,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicSubjectsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicSubjectsTable> {
  $$AcademicSubjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get semesterId => $composableBuilder(
    column: $table.semesterId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<double> get credits =>
      $composableBuilder(column: $table.credits, builder: (column) => column);

  GeneratedColumn<double> get target =>
      $composableBuilder(column: $table.target, builder: (column) => column);
}

class $$AcademicSubjectsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicSubjectsTable,
          AcademicSubject,
          $$AcademicSubjectsTableFilterComposer,
          $$AcademicSubjectsTableOrderingComposer,
          $$AcademicSubjectsTableAnnotationComposer,
          $$AcademicSubjectsTableCreateCompanionBuilder,
          $$AcademicSubjectsTableUpdateCompanionBuilder,
          (
            AcademicSubject,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicSubjectsTable,
              AcademicSubject
            >,
          ),
          AcademicSubject,
          PrefetchHooks Function()
        > {
  $$AcademicSubjectsTableTableManager(
    _$AwakenDatabase db,
    $AcademicSubjectsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicSubjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicSubjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademicSubjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> semesterId = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<double> credits = const Value.absent(),
                Value<double> target = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicSubjectsCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                semesterId: semesterId,
                code: code,
                credits: credits,
                target: target,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String title,
                required String semesterId,
                required String code,
                required double credits,
                required double target,
                Value<int> rowid = const Value.absent(),
              }) => AcademicSubjectsCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                title: title,
                semesterId: semesterId,
                code: code,
                credits: credits,
                target: target,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcademicSubjectsTable, AcademicSubject>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicSubjectsTable,
                    AcademicSubject
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicSubjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicSubjectsTable,
      AcademicSubject,
      $$AcademicSubjectsTableFilterComposer,
      $$AcademicSubjectsTableOrderingComposer,
      $$AcademicSubjectsTableAnnotationComposer,
      $$AcademicSubjectsTableCreateCompanionBuilder,
      $$AcademicSubjectsTableUpdateCompanionBuilder,
      (
        AcademicSubject,
        BaseReferences<
          _$AwakenDatabase,
          $AcademicSubjectsTable,
          AcademicSubject
        >,
      ),
      AcademicSubject,
      PrefetchHooks Function()
    >;
typedef $$AcademicAttendanceTableCreateCompanionBuilder =
    AcademicAttendanceCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String subjectId,
      required String date,
      required int held,
      required int attended,
      Value<int> rowid,
    });
typedef $$AcademicAttendanceTableUpdateCompanionBuilder =
    AcademicAttendanceCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> subjectId,
      Value<String> date,
      Value<int> held,
      Value<int> attended,
      Value<int> rowid,
    });

class $$AcademicAttendanceTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicAttendanceTable> {
  $$AcademicAttendanceTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get held => $composableBuilder(
    column: $table.held,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attended => $composableBuilder(
    column: $table.attended,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicAttendanceTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicAttendanceTable> {
  $$AcademicAttendanceTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get held => $composableBuilder(
    column: $table.held,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attended => $composableBuilder(
    column: $table.attended,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicAttendanceTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicAttendanceTable> {
  $$AcademicAttendanceTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get held =>
      $composableBuilder(column: $table.held, builder: (column) => column);

  GeneratedColumn<int> get attended =>
      $composableBuilder(column: $table.attended, builder: (column) => column);
}

class $$AcademicAttendanceTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicAttendanceTable,
          AcademicAttendanceRecord,
          $$AcademicAttendanceTableFilterComposer,
          $$AcademicAttendanceTableOrderingComposer,
          $$AcademicAttendanceTableAnnotationComposer,
          $$AcademicAttendanceTableCreateCompanionBuilder,
          $$AcademicAttendanceTableUpdateCompanionBuilder,
          (
            AcademicAttendanceRecord,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicAttendanceTable,
              AcademicAttendanceRecord
            >,
          ),
          AcademicAttendanceRecord,
          PrefetchHooks Function()
        > {
  $$AcademicAttendanceTableTableManager(
    _$AwakenDatabase db,
    $AcademicAttendanceTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicAttendanceTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicAttendanceTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademicAttendanceTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> subjectId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<int> held = const Value.absent(),
                Value<int> attended = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicAttendanceCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                date: date,
                held: held,
                attended: attended,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String subjectId,
                required String date,
                required int held,
                required int attended,
                Value<int> rowid = const Value.absent(),
              }) => AcademicAttendanceCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                date: date,
                held: held,
                attended: attended,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AcademicAttendanceTable,
                    AcademicAttendanceRecord
                  >(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicAttendanceTable,
                    AcademicAttendanceRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicAttendanceTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicAttendanceTable,
      AcademicAttendanceRecord,
      $$AcademicAttendanceTableFilterComposer,
      $$AcademicAttendanceTableOrderingComposer,
      $$AcademicAttendanceTableAnnotationComposer,
      $$AcademicAttendanceTableCreateCompanionBuilder,
      $$AcademicAttendanceTableUpdateCompanionBuilder,
      (
        AcademicAttendanceRecord,
        BaseReferences<
          _$AwakenDatabase,
          $AcademicAttendanceTable,
          AcademicAttendanceRecord
        >,
      ),
      AcademicAttendanceRecord,
      PrefetchHooks Function()
    >;
typedef $$AcademicAttendanceBaselinesTableCreateCompanionBuilder =
    AcademicAttendanceBaselinesCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String subjectId,
      required String date,
      required int held,
      required int attended,
      Value<int> rowid,
    });
typedef $$AcademicAttendanceBaselinesTableUpdateCompanionBuilder =
    AcademicAttendanceBaselinesCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> subjectId,
      Value<String> date,
      Value<int> held,
      Value<int> attended,
      Value<int> rowid,
    });

class $$AcademicAttendanceBaselinesTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicAttendanceBaselinesTable> {
  $$AcademicAttendanceBaselinesTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get held => $composableBuilder(
    column: $table.held,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attended => $composableBuilder(
    column: $table.attended,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicAttendanceBaselinesTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicAttendanceBaselinesTable> {
  $$AcademicAttendanceBaselinesTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get held => $composableBuilder(
    column: $table.held,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attended => $composableBuilder(
    column: $table.attended,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicAttendanceBaselinesTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicAttendanceBaselinesTable> {
  $$AcademicAttendanceBaselinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get held =>
      $composableBuilder(column: $table.held, builder: (column) => column);

  GeneratedColumn<int> get attended =>
      $composableBuilder(column: $table.attended, builder: (column) => column);
}

class $$AcademicAttendanceBaselinesTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicAttendanceBaselinesTable,
          AcademicAttendanceBaseline,
          $$AcademicAttendanceBaselinesTableFilterComposer,
          $$AcademicAttendanceBaselinesTableOrderingComposer,
          $$AcademicAttendanceBaselinesTableAnnotationComposer,
          $$AcademicAttendanceBaselinesTableCreateCompanionBuilder,
          $$AcademicAttendanceBaselinesTableUpdateCompanionBuilder,
          (
            AcademicAttendanceBaseline,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicAttendanceBaselinesTable,
              AcademicAttendanceBaseline
            >,
          ),
          AcademicAttendanceBaseline,
          PrefetchHooks Function()
        > {
  $$AcademicAttendanceBaselinesTableTableManager(
    _$AwakenDatabase db,
    $AcademicAttendanceBaselinesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicAttendanceBaselinesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AcademicAttendanceBaselinesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AcademicAttendanceBaselinesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> subjectId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<int> held = const Value.absent(),
                Value<int> attended = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicAttendanceBaselinesCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                date: date,
                held: held,
                attended: attended,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String subjectId,
                required String date,
                required int held,
                required int attended,
                Value<int> rowid = const Value.absent(),
              }) => AcademicAttendanceBaselinesCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                date: date,
                held: held,
                attended: attended,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AcademicAttendanceBaselinesTable,
                    AcademicAttendanceBaseline
                  >(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicAttendanceBaselinesTable,
                    AcademicAttendanceBaseline
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicAttendanceBaselinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicAttendanceBaselinesTable,
      AcademicAttendanceBaseline,
      $$AcademicAttendanceBaselinesTableFilterComposer,
      $$AcademicAttendanceBaselinesTableOrderingComposer,
      $$AcademicAttendanceBaselinesTableAnnotationComposer,
      $$AcademicAttendanceBaselinesTableCreateCompanionBuilder,
      $$AcademicAttendanceBaselinesTableUpdateCompanionBuilder,
      (
        AcademicAttendanceBaseline,
        BaseReferences<
          _$AwakenDatabase,
          $AcademicAttendanceBaselinesTable,
          AcademicAttendanceBaseline
        >,
      ),
      AcademicAttendanceBaseline,
      PrefetchHooks Function()
    >;
typedef $$AcademicTimetableTableCreateCompanionBuilder =
    AcademicTimetableCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String subjectId,
      required int weekday,
      required String start,
      required String end,
      required String room,
      Value<int> rowid,
    });
typedef $$AcademicTimetableTableUpdateCompanionBuilder =
    AcademicTimetableCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> subjectId,
      Value<int> weekday,
      Value<String> start,
      Value<String> end,
      Value<String> room,
      Value<int> rowid,
    });

class $$AcademicTimetableTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicTimetableTable> {
  $$AcademicTimetableTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get end => $composableBuilder(
    column: $table.end,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicTimetableTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicTimetableTable> {
  $$AcademicTimetableTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get end => $composableBuilder(
    column: $table.end,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicTimetableTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicTimetableTable> {
  $$AcademicTimetableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumn<String> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<String> get end =>
      $composableBuilder(column: $table.end, builder: (column) => column);

  GeneratedColumn<String> get room =>
      $composableBuilder(column: $table.room, builder: (column) => column);
}

class $$AcademicTimetableTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicTimetableTable,
          AcademicTimetableRecord,
          $$AcademicTimetableTableFilterComposer,
          $$AcademicTimetableTableOrderingComposer,
          $$AcademicTimetableTableAnnotationComposer,
          $$AcademicTimetableTableCreateCompanionBuilder,
          $$AcademicTimetableTableUpdateCompanionBuilder,
          (
            AcademicTimetableRecord,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicTimetableTable,
              AcademicTimetableRecord
            >,
          ),
          AcademicTimetableRecord,
          PrefetchHooks Function()
        > {
  $$AcademicTimetableTableTableManager(
    _$AwakenDatabase db,
    $AcademicTimetableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicTimetableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicTimetableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademicTimetableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> subjectId = const Value.absent(),
                Value<int> weekday = const Value.absent(),
                Value<String> start = const Value.absent(),
                Value<String> end = const Value.absent(),
                Value<String> room = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicTimetableCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                weekday: weekday,
                start: start,
                end: end,
                room: room,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String subjectId,
                required int weekday,
                required String start,
                required String end,
                required String room,
                Value<int> rowid = const Value.absent(),
              }) => AcademicTimetableCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                weekday: weekday,
                start: start,
                end: end,
                room: room,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcademicTimetableTable, AcademicTimetableRecord>(
                    table,
                  ),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicTimetableTable,
                    AcademicTimetableRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicTimetableTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicTimetableTable,
      AcademicTimetableRecord,
      $$AcademicTimetableTableFilterComposer,
      $$AcademicTimetableTableOrderingComposer,
      $$AcademicTimetableTableAnnotationComposer,
      $$AcademicTimetableTableCreateCompanionBuilder,
      $$AcademicTimetableTableUpdateCompanionBuilder,
      (
        AcademicTimetableRecord,
        BaseReferences<
          _$AwakenDatabase,
          $AcademicTimetableTable,
          AcademicTimetableRecord
        >,
      ),
      AcademicTimetableRecord,
      PrefetchHooks Function()
    >;
typedef $$AcademicAssignmentsTableCreateCompanionBuilder =
    AcademicAssignmentsCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String subjectId,
      required String title,
      required String date,
      required String status,
      required String notes,
      Value<int> rowid,
    });
typedef $$AcademicAssignmentsTableUpdateCompanionBuilder =
    AcademicAssignmentsCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> subjectId,
      Value<String> title,
      Value<String> date,
      Value<String> status,
      Value<String> notes,
      Value<int> rowid,
    });

class $$AcademicAssignmentsTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicAssignmentsTable> {
  $$AcademicAssignmentsTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicAssignmentsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicAssignmentsTable> {
  $$AcademicAssignmentsTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicAssignmentsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicAssignmentsTable> {
  $$AcademicAssignmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$AcademicAssignmentsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicAssignmentsTable,
          AcademicAssignment,
          $$AcademicAssignmentsTableFilterComposer,
          $$AcademicAssignmentsTableOrderingComposer,
          $$AcademicAssignmentsTableAnnotationComposer,
          $$AcademicAssignmentsTableCreateCompanionBuilder,
          $$AcademicAssignmentsTableUpdateCompanionBuilder,
          (
            AcademicAssignment,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicAssignmentsTable,
              AcademicAssignment
            >,
          ),
          AcademicAssignment,
          PrefetchHooks Function()
        > {
  $$AcademicAssignmentsTableTableManager(
    _$AwakenDatabase db,
    $AcademicAssignmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicAssignmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicAssignmentsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AcademicAssignmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> subjectId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicAssignmentsCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                title: title,
                date: date,
                status: status,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String subjectId,
                required String title,
                required String date,
                required String status,
                required String notes,
                Value<int> rowid = const Value.absent(),
              }) => AcademicAssignmentsCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                title: title,
                date: date,
                status: status,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcademicAssignmentsTable, AcademicAssignment>(
                    table,
                  ),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicAssignmentsTable,
                    AcademicAssignment
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicAssignmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicAssignmentsTable,
      AcademicAssignment,
      $$AcademicAssignmentsTableFilterComposer,
      $$AcademicAssignmentsTableOrderingComposer,
      $$AcademicAssignmentsTableAnnotationComposer,
      $$AcademicAssignmentsTableCreateCompanionBuilder,
      $$AcademicAssignmentsTableUpdateCompanionBuilder,
      (
        AcademicAssignment,
        BaseReferences<
          _$AwakenDatabase,
          $AcademicAssignmentsTable,
          AcademicAssignment
        >,
      ),
      AcademicAssignment,
      PrefetchHooks Function()
    >;
typedef $$AcademicExaminationsTableCreateCompanionBuilder =
    AcademicExaminationsCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String subjectId,
      required String title,
      required String date,
      required String start,
      required String room,
      required String notes,
      Value<int> rowid,
    });
typedef $$AcademicExaminationsTableUpdateCompanionBuilder =
    AcademicExaminationsCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> subjectId,
      Value<String> title,
      Value<String> date,
      Value<String> start,
      Value<String> room,
      Value<String> notes,
      Value<int> rowid,
    });

class $$AcademicExaminationsTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicExaminationsTable> {
  $$AcademicExaminationsTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicExaminationsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicExaminationsTable> {
  $$AcademicExaminationsTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get room => $composableBuilder(
    column: $table.room,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicExaminationsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicExaminationsTable> {
  $$AcademicExaminationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<String> get room =>
      $composableBuilder(column: $table.room, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$AcademicExaminationsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicExaminationsTable,
          AcademicExamination,
          $$AcademicExaminationsTableFilterComposer,
          $$AcademicExaminationsTableOrderingComposer,
          $$AcademicExaminationsTableAnnotationComposer,
          $$AcademicExaminationsTableCreateCompanionBuilder,
          $$AcademicExaminationsTableUpdateCompanionBuilder,
          (
            AcademicExamination,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicExaminationsTable,
              AcademicExamination
            >,
          ),
          AcademicExamination,
          PrefetchHooks Function()
        > {
  $$AcademicExaminationsTableTableManager(
    _$AwakenDatabase db,
    $AcademicExaminationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicExaminationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicExaminationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AcademicExaminationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> subjectId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> start = const Value.absent(),
                Value<String> room = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicExaminationsCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                title: title,
                date: date,
                start: start,
                room: room,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String subjectId,
                required String title,
                required String date,
                required String start,
                required String room,
                required String notes,
                Value<int> rowid = const Value.absent(),
              }) => AcademicExaminationsCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                title: title,
                date: date,
                start: start,
                room: room,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcademicExaminationsTable, AcademicExamination>(
                    table,
                  ),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicExaminationsTable,
                    AcademicExamination
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicExaminationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicExaminationsTable,
      AcademicExamination,
      $$AcademicExaminationsTableFilterComposer,
      $$AcademicExaminationsTableOrderingComposer,
      $$AcademicExaminationsTableAnnotationComposer,
      $$AcademicExaminationsTableCreateCompanionBuilder,
      $$AcademicExaminationsTableUpdateCompanionBuilder,
      (
        AcademicExamination,
        BaseReferences<
          _$AwakenDatabase,
          $AcademicExaminationsTable,
          AcademicExamination
        >,
      ),
      AcademicExamination,
      PrefetchHooks Function()
    >;
typedef $$AcademicSyllabusTopicsTableCreateCompanionBuilder =
    AcademicSyllabusTopicsCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String subjectId,
      required String title,
      required String status,
      required String notes,
      Value<int> rowid,
    });
typedef $$AcademicSyllabusTopicsTableUpdateCompanionBuilder =
    AcademicSyllabusTopicsCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> subjectId,
      Value<String> title,
      Value<String> status,
      Value<String> notes,
      Value<int> rowid,
    });

class $$AcademicSyllabusTopicsTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicSyllabusTopicsTable> {
  $$AcademicSyllabusTopicsTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicSyllabusTopicsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicSyllabusTopicsTable> {
  $$AcademicSyllabusTopicsTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicSyllabusTopicsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicSyllabusTopicsTable> {
  $$AcademicSyllabusTopicsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$AcademicSyllabusTopicsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicSyllabusTopicsTable,
          AcademicSyllabusTopic,
          $$AcademicSyllabusTopicsTableFilterComposer,
          $$AcademicSyllabusTopicsTableOrderingComposer,
          $$AcademicSyllabusTopicsTableAnnotationComposer,
          $$AcademicSyllabusTopicsTableCreateCompanionBuilder,
          $$AcademicSyllabusTopicsTableUpdateCompanionBuilder,
          (
            AcademicSyllabusTopic,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicSyllabusTopicsTable,
              AcademicSyllabusTopic
            >,
          ),
          AcademicSyllabusTopic,
          PrefetchHooks Function()
        > {
  $$AcademicSyllabusTopicsTableTableManager(
    _$AwakenDatabase db,
    $AcademicSyllabusTopicsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicSyllabusTopicsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AcademicSyllabusTopicsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AcademicSyllabusTopicsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> subjectId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicSyllabusTopicsCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                title: title,
                status: status,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String subjectId,
                required String title,
                required String status,
                required String notes,
                Value<int> rowid = const Value.absent(),
              }) => AcademicSyllabusTopicsCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                title: title,
                status: status,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AcademicSyllabusTopicsTable,
                    AcademicSyllabusTopic
                  >(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicSyllabusTopicsTable,
                    AcademicSyllabusTopic
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicSyllabusTopicsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicSyllabusTopicsTable,
      AcademicSyllabusTopic,
      $$AcademicSyllabusTopicsTableFilterComposer,
      $$AcademicSyllabusTopicsTableOrderingComposer,
      $$AcademicSyllabusTopicsTableAnnotationComposer,
      $$AcademicSyllabusTopicsTableCreateCompanionBuilder,
      $$AcademicSyllabusTopicsTableUpdateCompanionBuilder,
      (
        AcademicSyllabusTopic,
        BaseReferences<
          _$AwakenDatabase,
          $AcademicSyllabusTopicsTable,
          AcademicSyllabusTopic
        >,
      ),
      AcademicSyllabusTopic,
      PrefetchHooks Function()
    >;
typedef $$AcademicGradesTableCreateCompanionBuilder =
    AcademicGradesCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String subjectId,
      required String title,
      required double earned,
      required double maximum,
      required double gradePoint,
      required String kind,
      Value<int> rowid,
    });
typedef $$AcademicGradesTableUpdateCompanionBuilder =
    AcademicGradesCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> subjectId,
      Value<String> title,
      Value<double> earned,
      Value<double> maximum,
      Value<double> gradePoint,
      Value<String> kind,
      Value<int> rowid,
    });

class $$AcademicGradesTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicGradesTable> {
  $$AcademicGradesTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get earned => $composableBuilder(
    column: $table.earned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get maximum => $composableBuilder(
    column: $table.maximum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get gradePoint => $composableBuilder(
    column: $table.gradePoint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicGradesTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicGradesTable> {
  $$AcademicGradesTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get earned => $composableBuilder(
    column: $table.earned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get maximum => $composableBuilder(
    column: $table.maximum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get gradePoint => $composableBuilder(
    column: $table.gradePoint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicGradesTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicGradesTable> {
  $$AcademicGradesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<double> get earned =>
      $composableBuilder(column: $table.earned, builder: (column) => column);

  GeneratedColumn<double> get maximum =>
      $composableBuilder(column: $table.maximum, builder: (column) => column);

  GeneratedColumn<double> get gradePoint => $composableBuilder(
    column: $table.gradePoint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);
}

class $$AcademicGradesTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicGradesTable,
          AcademicGrade,
          $$AcademicGradesTableFilterComposer,
          $$AcademicGradesTableOrderingComposer,
          $$AcademicGradesTableAnnotationComposer,
          $$AcademicGradesTableCreateCompanionBuilder,
          $$AcademicGradesTableUpdateCompanionBuilder,
          (
            AcademicGrade,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicGradesTable,
              AcademicGrade
            >,
          ),
          AcademicGrade,
          PrefetchHooks Function()
        > {
  $$AcademicGradesTableTableManager(
    _$AwakenDatabase db,
    $AcademicGradesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicGradesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicGradesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademicGradesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> subjectId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<double> earned = const Value.absent(),
                Value<double> maximum = const Value.absent(),
                Value<double> gradePoint = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicGradesCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                title: title,
                earned: earned,
                maximum: maximum,
                gradePoint: gradePoint,
                kind: kind,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String subjectId,
                required String title,
                required double earned,
                required double maximum,
                required double gradePoint,
                required String kind,
                Value<int> rowid = const Value.absent(),
              }) => AcademicGradesCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                title: title,
                earned: earned,
                maximum: maximum,
                gradePoint: gradePoint,
                kind: kind,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcademicGradesTable, AcademicGrade>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicGradesTable,
                    AcademicGrade
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicGradesTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicGradesTable,
      AcademicGrade,
      $$AcademicGradesTableFilterComposer,
      $$AcademicGradesTableOrderingComposer,
      $$AcademicGradesTableAnnotationComposer,
      $$AcademicGradesTableCreateCompanionBuilder,
      $$AcademicGradesTableUpdateCompanionBuilder,
      (
        AcademicGrade,
        BaseReferences<_$AwakenDatabase, $AcademicGradesTable, AcademicGrade>,
      ),
      AcademicGrade,
      PrefetchHooks Function()
    >;
typedef $$AcademicStudySessionsTableCreateCompanionBuilder =
    AcademicStudySessionsCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String subjectId,
      required String date,
      required int minutes,
      required String notes,
      Value<int> rowid,
    });
typedef $$AcademicStudySessionsTableUpdateCompanionBuilder =
    AcademicStudySessionsCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> subjectId,
      Value<String> date,
      Value<int> minutes,
      Value<String> notes,
      Value<int> rowid,
    });

class $$AcademicStudySessionsTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicStudySessionsTable> {
  $$AcademicStudySessionsTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicStudySessionsTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicStudySessionsTable> {
  $$AcademicStudySessionsTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicStudySessionsTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicStudySessionsTable> {
  $$AcademicStudySessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get minutes =>
      $composableBuilder(column: $table.minutes, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$AcademicStudySessionsTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicStudySessionsTable,
          AcademicStudySession,
          $$AcademicStudySessionsTableFilterComposer,
          $$AcademicStudySessionsTableOrderingComposer,
          $$AcademicStudySessionsTableAnnotationComposer,
          $$AcademicStudySessionsTableCreateCompanionBuilder,
          $$AcademicStudySessionsTableUpdateCompanionBuilder,
          (
            AcademicStudySession,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicStudySessionsTable,
              AcademicStudySession
            >,
          ),
          AcademicStudySession,
          PrefetchHooks Function()
        > {
  $$AcademicStudySessionsTableTableManager(
    _$AwakenDatabase db,
    $AcademicStudySessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicStudySessionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AcademicStudySessionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AcademicStudySessionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> subjectId = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<int> minutes = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicStudySessionsCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                date: date,
                minutes: minutes,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String subjectId,
                required String date,
                required int minutes,
                required String notes,
                Value<int> rowid = const Value.absent(),
              }) => AcademicStudySessionsCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                date: date,
                minutes: minutes,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AcademicStudySessionsTable,
                    AcademicStudySession
                  >(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicStudySessionsTable,
                    AcademicStudySession
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicStudySessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicStudySessionsTable,
      AcademicStudySession,
      $$AcademicStudySessionsTableFilterComposer,
      $$AcademicStudySessionsTableOrderingComposer,
      $$AcademicStudySessionsTableAnnotationComposer,
      $$AcademicStudySessionsTableCreateCompanionBuilder,
      $$AcademicStudySessionsTableUpdateCompanionBuilder,
      (
        AcademicStudySession,
        BaseReferences<
          _$AwakenDatabase,
          $AcademicStudySessionsTable,
          AcademicStudySession
        >,
      ),
      AcademicStudySession,
      PrefetchHooks Function()
    >;
typedef $$AcademicResourcesTableCreateCompanionBuilder =
    AcademicResourcesCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String subjectId,
      required String title,
      required String link,
      required String notes,
      Value<int> rowid,
    });
typedef $$AcademicResourcesTableUpdateCompanionBuilder =
    AcademicResourcesCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> subjectId,
      Value<String> title,
      Value<String> link,
      Value<String> notes,
      Value<int> rowid,
    });

class $$AcademicResourcesTableFilterComposer
    extends Composer<_$AwakenDatabase, $AcademicResourcesTable> {
  $$AcademicResourcesTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get link => $composableBuilder(
    column: $table.link,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AcademicResourcesTableOrderingComposer
    extends Composer<_$AwakenDatabase, $AcademicResourcesTable> {
  $$AcademicResourcesTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get subjectId => $composableBuilder(
    column: $table.subjectId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get link => $composableBuilder(
    column: $table.link,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AcademicResourcesTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $AcademicResourcesTable> {
  $$AcademicResourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get subjectId =>
      $composableBuilder(column: $table.subjectId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get link =>
      $composableBuilder(column: $table.link, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$AcademicResourcesTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $AcademicResourcesTable,
          AcademicResource,
          $$AcademicResourcesTableFilterComposer,
          $$AcademicResourcesTableOrderingComposer,
          $$AcademicResourcesTableAnnotationComposer,
          $$AcademicResourcesTableCreateCompanionBuilder,
          $$AcademicResourcesTableUpdateCompanionBuilder,
          (
            AcademicResource,
            BaseReferences<
              _$AwakenDatabase,
              $AcademicResourcesTable,
              AcademicResource
            >,
          ),
          AcademicResource,
          PrefetchHooks Function()
        > {
  $$AcademicResourcesTableTableManager(
    _$AwakenDatabase db,
    $AcademicResourcesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AcademicResourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AcademicResourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AcademicResourcesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> subjectId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> link = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcademicResourcesCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                title: title,
                link: link,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String subjectId,
                required String title,
                required String link,
                required String notes,
                Value<int> rowid = const Value.absent(),
              }) => AcademicResourcesCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                subjectId: subjectId,
                title: title,
                link: link,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AcademicResourcesTable, AcademicResource>(table),
                  BaseReferences<
                    _$AwakenDatabase,
                    $AcademicResourcesTable,
                    AcademicResource
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AcademicResourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $AcademicResourcesTable,
      AcademicResource,
      $$AcademicResourcesTableFilterComposer,
      $$AcademicResourcesTableOrderingComposer,
      $$AcademicResourcesTableAnnotationComposer,
      $$AcademicResourcesTableCreateCompanionBuilder,
      $$AcademicResourcesTableUpdateCompanionBuilder,
      (
        AcademicResource,
        BaseReferences<
          _$AwakenDatabase,
          $AcademicResourcesTable,
          AcademicResource
        >,
      ),
      AcademicResource,
      PrefetchHooks Function()
    >;
typedef $$ProfessionalEntriesTableCreateCompanionBuilder =
    ProfessionalEntriesCompanion Function({
      required String id,
      required String revisionId,
      required int createdAtUtc,
      required int updatedAtUtc,
      Value<bool> deleted,
      required String module,
      required String kind,
      required String title,
      required String status,
      required String date,
      required String category,
      required String link,
      required String notes,
      required int minutes,
      Value<int> rowid,
    });
typedef $$ProfessionalEntriesTableUpdateCompanionBuilder =
    ProfessionalEntriesCompanion Function({
      Value<String> id,
      Value<String> revisionId,
      Value<int> createdAtUtc,
      Value<int> updatedAtUtc,
      Value<bool> deleted,
      Value<String> module,
      Value<String> kind,
      Value<String> title,
      Value<String> status,
      Value<String> date,
      Value<String> category,
      Value<String> link,
      Value<String> notes,
      Value<int> minutes,
      Value<int> rowid,
    });

class $$ProfessionalEntriesTableFilterComposer
    extends Composer<_$AwakenDatabase, $ProfessionalEntriesTable> {
  $$ProfessionalEntriesTableFilterComposer({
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

  ColumnFilters<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get module => $composableBuilder(
    column: $table.module,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get link => $composableBuilder(
    column: $table.link,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfessionalEntriesTableOrderingComposer
    extends Composer<_$AwakenDatabase, $ProfessionalEntriesTable> {
  $$ProfessionalEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get module => $composableBuilder(
    column: $table.module,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get link => $composableBuilder(
    column: $table.link,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfessionalEntriesTableAnnotationComposer
    extends Composer<_$AwakenDatabase, $ProfessionalEntriesTable> {
  $$ProfessionalEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get revisionId => $composableBuilder(
    column: $table.revisionId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAtUtc => $composableBuilder(
    column: $table.updatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<String> get module =>
      $composableBuilder(column: $table.module, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get link =>
      $composableBuilder(column: $table.link, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get minutes =>
      $composableBuilder(column: $table.minutes, builder: (column) => column);
}

class $$ProfessionalEntriesTableTableManager
    extends
        RootTableManager<
          _$AwakenDatabase,
          $ProfessionalEntriesTable,
          ProfessionalEntry,
          $$ProfessionalEntriesTableFilterComposer,
          $$ProfessionalEntriesTableOrderingComposer,
          $$ProfessionalEntriesTableAnnotationComposer,
          $$ProfessionalEntriesTableCreateCompanionBuilder,
          $$ProfessionalEntriesTableUpdateCompanionBuilder,
          (
            ProfessionalEntry,
            BaseReferences<
              _$AwakenDatabase,
              $ProfessionalEntriesTable,
              ProfessionalEntry
            >,
          ),
          ProfessionalEntry,
          PrefetchHooks Function()
        > {
  $$ProfessionalEntriesTableTableManager(
    _$AwakenDatabase db,
    $ProfessionalEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfessionalEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfessionalEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProfessionalEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> revisionId = const Value.absent(),
                Value<int> createdAtUtc = const Value.absent(),
                Value<int> updatedAtUtc = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<String> module = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> link = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<int> minutes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfessionalEntriesCompanion(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                module: module,
                kind: kind,
                title: title,
                status: status,
                date: date,
                category: category,
                link: link,
                notes: notes,
                minutes: minutes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String revisionId,
                required int createdAtUtc,
                required int updatedAtUtc,
                Value<bool> deleted = const Value.absent(),
                required String module,
                required String kind,
                required String title,
                required String status,
                required String date,
                required String category,
                required String link,
                required String notes,
                required int minutes,
                Value<int> rowid = const Value.absent(),
              }) => ProfessionalEntriesCompanion.insert(
                id: id,
                revisionId: revisionId,
                createdAtUtc: createdAtUtc,
                updatedAtUtc: updatedAtUtc,
                deleted: deleted,
                module: module,
                kind: kind,
                title: title,
                status: status,
                date: date,
                category: category,
                link: link,
                notes: notes,
                minutes: minutes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfessionalEntriesTable, ProfessionalEntry>(
                    table,
                  ),
                  BaseReferences<
                    _$AwakenDatabase,
                    $ProfessionalEntriesTable,
                    ProfessionalEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfessionalEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AwakenDatabase,
      $ProfessionalEntriesTable,
      ProfessionalEntry,
      $$ProfessionalEntriesTableFilterComposer,
      $$ProfessionalEntriesTableOrderingComposer,
      $$ProfessionalEntriesTableAnnotationComposer,
      $$ProfessionalEntriesTableCreateCompanionBuilder,
      $$ProfessionalEntriesTableUpdateCompanionBuilder,
      (
        ProfessionalEntry,
        BaseReferences<
          _$AwakenDatabase,
          $ProfessionalEntriesTable,
          ProfessionalEntry
        >,
      ),
      ProfessionalEntry,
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
  $$PlannerTasksTableTableManager get plannerTasks =>
      $$PlannerTasksTableTableManager(_db, _db.plannerTasks);
  $$PersonalCalendarsTableTableManager get personalCalendars =>
      $$PersonalCalendarsTableTableManager(_db, _db.personalCalendars);
  $$CalendarEventsTableTableManager get calendarEvents =>
      $$CalendarEventsTableTableManager(_db, _db.calendarEvents);
  $$HabitDefinitionsTableTableManager get habitDefinitions =>
      $$HabitDefinitionsTableTableManager(_db, _db.habitDefinitions);
  $$HabitLogsTableTableManager get habitLogs =>
      $$HabitLogsTableTableManager(_db, _db.habitLogs);
  $$GoalDefinitionsTableTableManager get goalDefinitions =>
      $$GoalDefinitionsTableTableManager(_db, _db.goalDefinitions);
  $$GoalMilestonesTableTableManager get goalMilestones =>
      $$GoalMilestonesTableTableManager(_db, _db.goalMilestones);
  $$GoalProgressEntriesTableTableManager get goalProgressEntries =>
      $$GoalProgressEntriesTableTableManager(_db, _db.goalProgressEntries);
  $$FocusSessionsTableTableManager get focusSessions =>
      $$FocusSessionsTableTableManager(_db, _db.focusSessions);
  $$FocusTargetsTableTableManager get focusTargets =>
      $$FocusTargetsTableTableManager(_db, _db.focusTargets);
  $$AcademicProfilesTableTableManager get academicProfiles =>
      $$AcademicProfilesTableTableManager(_db, _db.academicProfiles);
  $$AcademicSemestersTableTableManager get academicSemesters =>
      $$AcademicSemestersTableTableManager(_db, _db.academicSemesters);
  $$AcademicSubjectsTableTableManager get academicSubjects =>
      $$AcademicSubjectsTableTableManager(_db, _db.academicSubjects);
  $$AcademicAttendanceTableTableManager get academicAttendance =>
      $$AcademicAttendanceTableTableManager(_db, _db.academicAttendance);
  $$AcademicAttendanceBaselinesTableTableManager
  get academicAttendanceBaselines =>
      $$AcademicAttendanceBaselinesTableTableManager(
        _db,
        _db.academicAttendanceBaselines,
      );
  $$AcademicTimetableTableTableManager get academicTimetable =>
      $$AcademicTimetableTableTableManager(_db, _db.academicTimetable);
  $$AcademicAssignmentsTableTableManager get academicAssignments =>
      $$AcademicAssignmentsTableTableManager(_db, _db.academicAssignments);
  $$AcademicExaminationsTableTableManager get academicExaminations =>
      $$AcademicExaminationsTableTableManager(_db, _db.academicExaminations);
  $$AcademicSyllabusTopicsTableTableManager get academicSyllabusTopics =>
      $$AcademicSyllabusTopicsTableTableManager(
        _db,
        _db.academicSyllabusTopics,
      );
  $$AcademicGradesTableTableManager get academicGrades =>
      $$AcademicGradesTableTableManager(_db, _db.academicGrades);
  $$AcademicStudySessionsTableTableManager get academicStudySessions =>
      $$AcademicStudySessionsTableTableManager(_db, _db.academicStudySessions);
  $$AcademicResourcesTableTableManager get academicResources =>
      $$AcademicResourcesTableTableManager(_db, _db.academicResources);
  $$ProfessionalEntriesTableTableManager get professionalEntries =>
      $$ProfessionalEntriesTableTableManager(_db, _db.professionalEntries);
}
