//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsStates {
  /// Returns a new [ObjectsStates] instance.
  ObjectsStates({
    required this.objectId,
    this.items = const [],
  });

  int objectId;

  List<ObjectsState> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsStates &&
          other.objectId == objectId &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) + (items.hashCode);

  @override
  String toString() => 'ObjectsStates[objectId=$objectId, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [ObjectsStates] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ObjectsStates? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ObjectsStates[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ObjectsStates[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ObjectsStates(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        items: ObjectsState.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<ObjectsStates> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsStates>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsStates.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ObjectsStates> mapFromJson(dynamic json) {
    final map = <String, ObjectsStates>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ObjectsStates.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ObjectsStates-objects as value to a dart map
  static Map<String, List<ObjectsStates>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ObjectsStates>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ObjectsStates.listFromJson(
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
    'items',
  };
}
