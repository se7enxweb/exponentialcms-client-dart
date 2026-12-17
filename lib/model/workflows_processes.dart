//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WorkflowsProcesses {
  /// Returns a new [WorkflowsProcesses] instance.
  WorkflowsProcesses({
    required this.status,
    required this.total,
    required this.offset,
    required this.limit,
    required this.summary,
    this.items = const [],
  });

  String status;

  int total;

  int offset;

  int limit;

  WorkflowsSummary summary;

  List<WorkflowsProcess> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkflowsProcesses &&
          other.status == status &&
          other.total == total &&
          other.offset == offset &&
          other.limit == limit &&
          other.summary == summary &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (status.hashCode) +
      (total.hashCode) +
      (offset.hashCode) +
      (limit.hashCode) +
      (summary.hashCode) +
      (items.hashCode);

  @override
  String toString() =>
      'WorkflowsProcesses[status=$status, total=$total, offset=$offset, limit=$limit, summary=$summary, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'status'] = this.status;
    json[r'total'] = this.total;
    json[r'offset'] = this.offset;
    json[r'limit'] = this.limit;
    json[r'summary'] = this.summary;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [WorkflowsProcesses] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowsProcesses? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WorkflowsProcesses[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WorkflowsProcesses[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WorkflowsProcesses(
        status: mapValueOfType<String>(json, r'status')!,
        total: mapValueOfType<int>(json, r'total')!,
        offset: mapValueOfType<int>(json, r'offset')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        summary: WorkflowsSummary.fromJson(json[r'summary'])!,
        items: WorkflowsProcess.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<WorkflowsProcesses> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WorkflowsProcesses>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowsProcesses.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowsProcesses> mapFromJson(dynamic json) {
    final map = <String, WorkflowsProcesses>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowsProcesses.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowsProcesses-objects as value to a dart map
  static Map<String, List<WorkflowsProcesses>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WorkflowsProcesses>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowsProcesses.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'status',
    'total',
    'offset',
    'limit',
    'summary',
    'items',
  };
}
