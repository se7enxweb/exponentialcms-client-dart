//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WorkflowsCancelled {
  /// Returns a new [WorkflowsCancelled] instance.
  WorkflowsCancelled({
    required this.id,
    required this.cancelled,
    required this.versionToDraft,
    required this.approvalClosed,
    required this.message,
  });

  int id;

  bool cancelled;

  /// The pending version is a draft again.
  bool versionToDraft;

  /// The collaboration item taken out of the inbox.
  int? approvalClosed;

  String message;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkflowsCancelled &&
          other.id == id &&
          other.cancelled == cancelled &&
          other.versionToDraft == versionToDraft &&
          other.approvalClosed == approvalClosed &&
          other.message == message;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (cancelled.hashCode) +
      (versionToDraft.hashCode) +
      (approvalClosed == null ? 0 : approvalClosed!.hashCode) +
      (message.hashCode);

  @override
  String toString() =>
      'WorkflowsCancelled[id=$id, cancelled=$cancelled, versionToDraft=$versionToDraft, approvalClosed=$approvalClosed, message=$message]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'cancelled'] = this.cancelled;
    json[r'versionToDraft'] = this.versionToDraft;
    if (this.approvalClosed != null) {
      json[r'approvalClosed'] = this.approvalClosed;
    } else {
      json[r'approvalClosed'] = null;
    }
    json[r'message'] = this.message;
    return json;
  }

  /// Returns a new [WorkflowsCancelled] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowsCancelled? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WorkflowsCancelled[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WorkflowsCancelled[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WorkflowsCancelled(
        id: mapValueOfType<int>(json, r'id')!,
        cancelled: mapValueOfType<bool>(json, r'cancelled')!,
        versionToDraft: mapValueOfType<bool>(json, r'versionToDraft')!,
        approvalClosed: mapValueOfType<int>(json, r'approvalClosed'),
        message: mapValueOfType<String>(json, r'message')!,
      );
    }
    return null;
  }

  static List<WorkflowsCancelled> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WorkflowsCancelled>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowsCancelled.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowsCancelled> mapFromJson(dynamic json) {
    final map = <String, WorkflowsCancelled>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowsCancelled.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowsCancelled-objects as value to a dart map
  static Map<String, List<WorkflowsCancelled>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WorkflowsCancelled>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowsCancelled.listFromJson(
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
    'cancelled',
    'versionToDraft',
    'approvalClosed',
    'message',
  };
}
