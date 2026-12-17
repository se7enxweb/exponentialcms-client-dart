//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsState {
  /// Returns a new [ObjectsState] instance.
  ObjectsState({
    required this.group,
    required this.state,
    required this.name,
  });

  String group;

  String state;

  String name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsState &&
          other.group == group &&
          other.state == state &&
          other.name == name;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (group.hashCode) + (state.hashCode) + (name.hashCode);

  @override
  String toString() => 'ObjectsState[group=$group, state=$state, name=$name]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'group'] = this.group;
    json[r'state'] = this.state;
    json[r'name'] = this.name;
    return json;
  }

  /// Returns a new [ObjectsState] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ObjectsState? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ObjectsState[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ObjectsState[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ObjectsState(
        group: mapValueOfType<String>(json, r'group')!,
        state: mapValueOfType<String>(json, r'state')!,
        name: mapValueOfType<String>(json, r'name')!,
      );
    }
    return null;
  }

  static List<ObjectsState> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsState>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsState.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ObjectsState> mapFromJson(dynamic json) {
    final map = <String, ObjectsState>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ObjectsState.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ObjectsState-objects as value to a dart map
  static Map<String, List<ObjectsState>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ObjectsState>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ObjectsState.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'group',
    'state',
    'name',
  };
}
