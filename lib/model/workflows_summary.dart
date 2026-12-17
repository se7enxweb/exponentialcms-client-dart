//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WorkflowsSummary {
  /// Returns a new [WorkflowsSummary] instance.
  WorkflowsSummary({
    required this.total,
    required this.waiting,
    required this.cron,
    required this.person,
    required this.parent,
    required this.stopped,
    required this.failed,
    required this.oldestWaiting,
    required this.stuck,
  });

  int total;

  int waiting;

  int cron;

  int person;

  int parent;

  int stopped;

  int failed;

  DateTime? oldestWaiting;

  /// The oldest waiting process waits longer than a day.
  bool stuck;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkflowsSummary &&
          other.total == total &&
          other.waiting == waiting &&
          other.cron == cron &&
          other.person == person &&
          other.parent == parent &&
          other.stopped == stopped &&
          other.failed == failed &&
          other.oldestWaiting == oldestWaiting &&
          other.stuck == stuck;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (total.hashCode) +
      (waiting.hashCode) +
      (cron.hashCode) +
      (person.hashCode) +
      (parent.hashCode) +
      (stopped.hashCode) +
      (failed.hashCode) +
      (oldestWaiting == null ? 0 : oldestWaiting!.hashCode) +
      (stuck.hashCode);

  @override
  String toString() =>
      'WorkflowsSummary[total=$total, waiting=$waiting, cron=$cron, person=$person, parent=$parent, stopped=$stopped, failed=$failed, oldestWaiting=$oldestWaiting, stuck=$stuck]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'total'] = this.total;
    json[r'waiting'] = this.waiting;
    json[r'cron'] = this.cron;
    json[r'person'] = this.person;
    json[r'parent'] = this.parent;
    json[r'stopped'] = this.stopped;
    json[r'failed'] = this.failed;
    if (this.oldestWaiting != null) {
      json[r'oldestWaiting'] = this.oldestWaiting!.toUtc().toIso8601String();
    } else {
      json[r'oldestWaiting'] = null;
    }
    json[r'stuck'] = this.stuck;
    return json;
  }

  /// Returns a new [WorkflowsSummary] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowsSummary? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WorkflowsSummary[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WorkflowsSummary[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WorkflowsSummary(
        total: mapValueOfType<int>(json, r'total')!,
        waiting: mapValueOfType<int>(json, r'waiting')!,
        cron: mapValueOfType<int>(json, r'cron')!,
        person: mapValueOfType<int>(json, r'person')!,
        parent: mapValueOfType<int>(json, r'parent')!,
        stopped: mapValueOfType<int>(json, r'stopped')!,
        failed: mapValueOfType<int>(json, r'failed')!,
        oldestWaiting: mapDateTime(json, r'oldestWaiting', r''),
        stuck: mapValueOfType<bool>(json, r'stuck')!,
      );
    }
    return null;
  }

  static List<WorkflowsSummary> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WorkflowsSummary>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowsSummary.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowsSummary> mapFromJson(dynamic json) {
    final map = <String, WorkflowsSummary>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowsSummary.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowsSummary-objects as value to a dart map
  static Map<String, List<WorkflowsSummary>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WorkflowsSummary>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowsSummary.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'total',
    'waiting',
    'cron',
    'person',
    'parent',
    'stopped',
    'failed',
    'oldestWaiting',
    'stuck',
  };
}
