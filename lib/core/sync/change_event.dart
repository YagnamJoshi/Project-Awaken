import 'dart:convert';

import '../database/awaken_database.dart';

class ChangeEvent {
  ChangeEvent({
    required this.eventId,
    required this.deviceId,
    required this.moduleId,
    required this.entityType,
    required this.recordId,
    required List<String> parents,
    required this.payloadJson,
    required this.deleted,
    required this.payloadVersion,
    required this.createdAtUtc,
  }) : parents = List.unmodifiable(parents);

  final String eventId;
  final String deviceId;
  final String moduleId;
  final String entityType;
  final String recordId;
  final List<String> parents;
  final String payloadJson;
  final bool deleted;
  final int payloadVersion;
  final int createdAtUtc;

  static final _uuidPattern = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-'
    r'[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-'
    r'[0-9a-fA-F]{12}$',
  );

  static final _identifierPattern = RegExp(r'^[a-z][a-z0-9_]{0,63}$');

  String get parentsJson => jsonEncode(parents);

  Map<String, dynamic> get payload =>
      jsonDecode(payloadJson) as Map<String, dynamic>;

  void validate() {
    if (!_uuidPattern.hasMatch(eventId) ||
        !_uuidPattern.hasMatch(deviceId) ||
        !_uuidPattern.hasMatch(recordId)) {
      throw const FormatException('Invalid record or event identifier');
    }

    if (!_identifierPattern.hasMatch(moduleId) ||
        !_identifierPattern.hasMatch(entityType)) {
      throw const FormatException('Invalid module or entity type');
    }

    if (parents.length > 128 ||
        parents.toSet().length != parents.length ||
        parents.contains(eventId) ||
        parents.any((id) => !_uuidPattern.hasMatch(id))) {
      throw const FormatException('Invalid parent revisions');
    }

    if (payloadVersion != 1) {
      throw const FormatException('Unsupported payload version');
    }

    if (createdAtUtc < 0) {
      throw const FormatException('Invalid timestamp');
    }

    if (utf8.encode(payloadJson).length > 1024 * 1024) {
      throw const FormatException('Record payload is too large');
    }

    if (jsonDecode(payloadJson) is! Map<String, dynamic>) {
      throw const FormatException('Payload must be a JSON object');
    }
  }

  bool belongsTo(ChangeEvent other) {
    return moduleId == other.moduleId &&
        entityType == other.entityType &&
        recordId == other.recordId;
  }

  Map<String, dynamic> toJson() => {
    'eventId': eventId,
    'deviceId': deviceId,
    'moduleId': moduleId,
    'entityType': entityType,
    'recordId': recordId,
    'parents': parents,
    'payloadJson': payloadJson,
    'deleted': deleted,
    'payloadVersion': payloadVersion,
    'createdAtUtc': createdAtUtc,
  };

  factory ChangeEvent.fromJson(Map<String, dynamic> json) {
    final event = ChangeEvent(
      eventId: json['eventId'] as String,
      deviceId: json['deviceId'] as String,
      moduleId: json['moduleId'] as String,
      entityType: json['entityType'] as String,
      recordId: json['recordId'] as String,
      parents: List<String>.from(json['parents'] as List),
      payloadJson: json['payloadJson'] as String,
      deleted: json['deleted'] as bool,
      payloadVersion: json['payloadVersion'] as int,
      createdAtUtc: json['createdAtUtc'] as int,
    );

    event.validate();

    return event;
  }

  factory ChangeEvent.fromRow(ChangeEntry row) {
    return ChangeEvent(
      eventId: row.eventId,
      deviceId: row.deviceId,
      moduleId: row.moduleId,
      entityType: row.entityType,
      recordId: row.recordId,
      parents: List<String>.from(jsonDecode(row.parentsJson) as List),
      payloadJson: row.payloadJson,
      deleted: row.deleted,
      payloadVersion: row.payloadVersion,
      createdAtUtc: row.createdAtUtc,
    );
  }
}
