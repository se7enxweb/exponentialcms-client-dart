//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WorkflowsEvent {
  /// Returns a new [WorkflowsEvent] instance.
  WorkflowsEvent({
    required this.id,
    required this.position,
    required this.type,
    required this.typeName,
    required this.description,
  });

  int id;

  int position;

  /// The event type, e.g. event_ezapprove.
  String type;

  String typeName;

  String description;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkflowsEvent &&
          other.id == id &&
          other.position == position &&
          other.type == type &&
          other.typeName == typeName &&
          other.description == description;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (position.hashCode) +
      (type.hashCode) +
      (typeName.hashCode) +
      (description.hashCode);

  @override
  String toString() =>
      'WorkflowsEvent[id=$id, position=$position, type=$type, typeName=$typeName, description=$description]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'position'] = this.position;
    json[r'type'] = this.type;
    json[r'typeName'] = this.typeName;
    json[r'description'] = this.description;
    return json;
  }

  /// Returns a new [WorkflowsEvent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowsEvent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WorkflowsEvent[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WorkflowsEvent[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WorkflowsEvent(
        id: mapValueOfType<int>(json, r'id')!,
        position: mapValueOfType<int>(json, r'position')!,
        type: mapValueOfType<String>(json, r'type')!,
        typeName: mapValueOfType<String>(json, r'typeName')!,
        description: mapValueOfType<String>(json, r'description')!,
      );
    }
    return null;
  }

  static List<WorkflowsEvent> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WorkflowsEvent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowsEvent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowsEvent> mapFromJson(dynamic json) {
    final map = <String, WorkflowsEvent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowsEvent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowsEvent-objects as value to a dart map
  static Map<String, List<WorkflowsEvent>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WorkflowsEvent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowsEvent.listFromJson(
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
    'position',
    'type',
    'typeName',
    'description',
  };
}
