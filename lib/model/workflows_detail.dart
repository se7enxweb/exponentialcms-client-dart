//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WorkflowsDetail {
  /// Returns a new [WorkflowsDetail] instance.
  WorkflowsDetail({
    required this.id,
    required this.name,
    required this.enabled,
    required this.eventCount,
    this.groups = const [],
    required this.modified,
    this.events = const [],
    this.triggers = const [],
  });

  int id;

  String name;

  bool enabled;

  int eventCount;

  List<WorkflowsGroup> groups;

  DateTime modified;

  List<WorkflowsEvent> events;

  List<WorkflowsTrigger> triggers;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkflowsDetail &&
          other.id == id &&
          other.name == name &&
          other.enabled == enabled &&
          other.eventCount == eventCount &&
          _deepEquality.equals(other.groups, groups) &&
          other.modified == modified &&
          _deepEquality.equals(other.events, events) &&
          _deepEquality.equals(other.triggers, triggers);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (name.hashCode) +
      (enabled.hashCode) +
      (eventCount.hashCode) +
      (groups.hashCode) +
      (modified.hashCode) +
      (events.hashCode) +
      (triggers.hashCode);

  @override
  String toString() =>
      'WorkflowsDetail[id=$id, name=$name, enabled=$enabled, eventCount=$eventCount, groups=$groups, modified=$modified, events=$events, triggers=$triggers]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'name'] = this.name;
    json[r'enabled'] = this.enabled;
    json[r'eventCount'] = this.eventCount;
    json[r'groups'] = this.groups;
    json[r'modified'] = this.modified.toUtc().toIso8601String();
    json[r'events'] = this.events;
    json[r'triggers'] = this.triggers;
    return json;
  }

  /// Returns a new [WorkflowsDetail] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowsDetail? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WorkflowsDetail[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WorkflowsDetail[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WorkflowsDetail(
        id: mapValueOfType<int>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        eventCount: mapValueOfType<int>(json, r'eventCount')!,
        groups: WorkflowsGroup.listFromJson(json[r'groups']),
        modified: mapDateTime(json, r'modified', r'')!,
        events: WorkflowsEvent.listFromJson(json[r'events']),
        triggers: WorkflowsTrigger.listFromJson(json[r'triggers']),
      );
    }
    return null;
  }

  static List<WorkflowsDetail> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WorkflowsDetail>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowsDetail.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowsDetail> mapFromJson(dynamic json) {
    final map = <String, WorkflowsDetail>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowsDetail.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowsDetail-objects as value to a dart map
  static Map<String, List<WorkflowsDetail>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WorkflowsDetail>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowsDetail.listFromJson(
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
    'name',
    'enabled',
    'eventCount',
    'groups',
    'modified',
    'events',
    'triggers',
  };
}
