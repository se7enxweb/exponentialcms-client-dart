//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AuditEvent {
  /// Returns a new [AuditEvent] instance.
  AuditEvent({
    required this.id,
    required this.time,
    required this.name,
    required this.label,
    required this.channel,
    required this.severity,
    required this.login,
    required this.userId,
    required this.ip,
    required this.objectType,
    required this.objectId,
    required this.targetType,
    required this.targetId,
    required this.result,
    required this.reason,
    required this.request,
    required this.siteaccess,
  });

  String id;

  /// ISO 8601 UTC with milliseconds.
  String time;

  String name;

  String label;

  String channel;

  String severity;

  String login;

  int userId;

  /// As recorded under the privacy rules (often truncated).
  String ip;

  String objectType;

  String objectId;

  String targetType;

  String targetId;

  String result;

  String reason;

  String request;

  String siteaccess;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AuditEvent &&
          other.id == id &&
          other.time == time &&
          other.name == name &&
          other.label == label &&
          other.channel == channel &&
          other.severity == severity &&
          other.login == login &&
          other.userId == userId &&
          other.ip == ip &&
          other.objectType == objectType &&
          other.objectId == objectId &&
          other.targetType == targetType &&
          other.targetId == targetId &&
          other.result == result &&
          other.reason == reason &&
          other.request == request &&
          other.siteaccess == siteaccess;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (time.hashCode) +
      (name.hashCode) +
      (label.hashCode) +
      (channel.hashCode) +
      (severity.hashCode) +
      (login.hashCode) +
      (userId.hashCode) +
      (ip.hashCode) +
      (objectType.hashCode) +
      (objectId.hashCode) +
      (targetType.hashCode) +
      (targetId.hashCode) +
      (result.hashCode) +
      (reason.hashCode) +
      (request.hashCode) +
      (siteaccess.hashCode);

  @override
  String toString() =>
      'AuditEvent[id=$id, time=$time, name=$name, label=$label, channel=$channel, severity=$severity, login=$login, userId=$userId, ip=$ip, objectType=$objectType, objectId=$objectId, targetType=$targetType, targetId=$targetId, result=$result, reason=$reason, request=$request, siteaccess=$siteaccess]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'time'] = this.time;
    json[r'name'] = this.name;
    json[r'label'] = this.label;
    json[r'channel'] = this.channel;
    json[r'severity'] = this.severity;
    json[r'login'] = this.login;
    json[r'userId'] = this.userId;
    json[r'ip'] = this.ip;
    json[r'objectType'] = this.objectType;
    json[r'objectId'] = this.objectId;
    json[r'targetType'] = this.targetType;
    json[r'targetId'] = this.targetId;
    json[r'result'] = this.result;
    json[r'reason'] = this.reason;
    json[r'request'] = this.request;
    json[r'siteaccess'] = this.siteaccess;
    return json;
  }

  /// Returns a new [AuditEvent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AuditEvent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AuditEvent[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AuditEvent[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AuditEvent(
        id: mapValueOfType<String>(json, r'id')!,
        time: mapValueOfType<String>(json, r'time')!,
        name: mapValueOfType<String>(json, r'name')!,
        label: mapValueOfType<String>(json, r'label')!,
        channel: mapValueOfType<String>(json, r'channel')!,
        severity: mapValueOfType<String>(json, r'severity')!,
        login: mapValueOfType<String>(json, r'login')!,
        userId: mapValueOfType<int>(json, r'userId')!,
        ip: mapValueOfType<String>(json, r'ip')!,
        objectType: mapValueOfType<String>(json, r'objectType')!,
        objectId: mapValueOfType<String>(json, r'objectId')!,
        targetType: mapValueOfType<String>(json, r'targetType')!,
        targetId: mapValueOfType<String>(json, r'targetId')!,
        result: mapValueOfType<String>(json, r'result')!,
        reason: mapValueOfType<String>(json, r'reason')!,
        request: mapValueOfType<String>(json, r'request')!,
        siteaccess: mapValueOfType<String>(json, r'siteaccess')!,
      );
    }
    return null;
  }

  static List<AuditEvent> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AuditEvent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AuditEvent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AuditEvent> mapFromJson(dynamic json) {
    final map = <String, AuditEvent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AuditEvent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AuditEvent-objects as value to a dart map
  static Map<String, List<AuditEvent>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AuditEvent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AuditEvent.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'time',
    'name',
    'label',
    'channel',
    'severity',
    'login',
    'userId',
    'ip',
    'objectType',
    'objectId',
    'targetType',
    'targetId',
    'result',
    'reason',
    'request',
    'siteaccess',
  };
}
