//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialSchedule {
  /// Returns a new [EditorialSchedule] instance.
  EditorialSchedule({
    required this.objectId,
    required this.publish,
    required this.takeDown,
  });

  int objectId;

  EditorialSchedulePublish publish;

  EditorialScheduleTakeDown takeDown;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialSchedule &&
          other.objectId == objectId &&
          other.publish == publish &&
          other.takeDown == takeDown;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) + (publish.hashCode) + (takeDown.hashCode);

  @override
  String toString() =>
      'EditorialSchedule[objectId=$objectId, publish=$publish, takeDown=$takeDown]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    json[r'publish'] = this.publish;
    json[r'takeDown'] = this.takeDown;
    return json;
  }

  /// Returns a new [EditorialSchedule] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialSchedule? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialSchedule[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialSchedule[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialSchedule(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        publish: EditorialSchedulePublish.fromJson(json[r'publish'])!,
        takeDown: EditorialScheduleTakeDown.fromJson(json[r'takeDown'])!,
      );
    }
    return null;
  }

  static List<EditorialSchedule> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialSchedule>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialSchedule.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialSchedule> mapFromJson(dynamic json) {
    final map = <String, EditorialSchedule>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialSchedule.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialSchedule-objects as value to a dart map
  static Map<String, List<EditorialSchedule>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialSchedule>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialSchedule.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'objectId',
    'publish',
    'takeDown',
  };
}
