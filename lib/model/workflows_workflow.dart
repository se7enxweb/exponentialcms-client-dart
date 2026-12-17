//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WorkflowsWorkflow {
  /// Returns a new [WorkflowsWorkflow] instance.
  WorkflowsWorkflow({
    required this.id,
    required this.name,
    required this.enabled,
    required this.eventCount,
    this.groups = const [],
    required this.modified,
  });

  int id;

  String name;

  bool enabled;

  int eventCount;

  List<WorkflowsGroup> groups;

  DateTime modified;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkflowsWorkflow &&
          other.id == id &&
          other.name == name &&
          other.enabled == enabled &&
          other.eventCount == eventCount &&
          _deepEquality.equals(other.groups, groups) &&
          other.modified == modified;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (name.hashCode) +
      (enabled.hashCode) +
      (eventCount.hashCode) +
      (groups.hashCode) +
      (modified.hashCode);

  @override
  String toString() =>
      'WorkflowsWorkflow[id=$id, name=$name, enabled=$enabled, eventCount=$eventCount, groups=$groups, modified=$modified]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'name'] = this.name;
    json[r'enabled'] = this.enabled;
    json[r'eventCount'] = this.eventCount;
    json[r'groups'] = this.groups;
    json[r'modified'] = this.modified.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [WorkflowsWorkflow] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowsWorkflow? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WorkflowsWorkflow[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WorkflowsWorkflow[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WorkflowsWorkflow(
        id: mapValueOfType<int>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        eventCount: mapValueOfType<int>(json, r'eventCount')!,
        groups: WorkflowsGroup.listFromJson(json[r'groups']),
        modified: mapDateTime(json, r'modified', r'')!,
      );
    }
    return null;
  }

  static List<WorkflowsWorkflow> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WorkflowsWorkflow>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowsWorkflow.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowsWorkflow> mapFromJson(dynamic json) {
    final map = <String, WorkflowsWorkflow>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowsWorkflow.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowsWorkflow-objects as value to a dart map
  static Map<String, List<WorkflowsWorkflow>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WorkflowsWorkflow>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowsWorkflow.listFromJson(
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
  };
}
