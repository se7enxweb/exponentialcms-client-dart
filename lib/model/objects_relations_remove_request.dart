//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsRelationsRemoveRequest {
  /// Returns a new [ObjectsRelationsRemoveRequest] instance.
  ObjectsRelationsRemoveRequest({
    this.objectIds = const {},
  });

  Set<int> objectIds;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsRelationsRemoveRequest &&
          _deepEquality.equals(other.objectIds, objectIds);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectIds.hashCode);

  @override
  String toString() => 'ObjectsRelationsRemoveRequest[objectIds=$objectIds]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectIds'] = this.objectIds.toList(growable: false);
    return json;
  }

  /// Returns a new [ObjectsRelationsRemoveRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ObjectsRelationsRemoveRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ObjectsRelationsRemoveRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ObjectsRelationsRemoveRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ObjectsRelationsRemoveRequest(
        objectIds: json[r'objectIds'] is Iterable
            ? (json[r'objectIds'] as Iterable).cast<int>().toSet()
            : const {},
      );
    }
    return null;
  }

  static List<ObjectsRelationsRemoveRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsRelationsRemoveRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsRelationsRemoveRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ObjectsRelationsRemoveRequest> mapFromJson(dynamic json) {
    final map = <String, ObjectsRelationsRemoveRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ObjectsRelationsRemoveRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ObjectsRelationsRemoveRequest-objects as value to a dart map
  static Map<String, List<ObjectsRelationsRemoveRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ObjectsRelationsRemoveRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ObjectsRelationsRemoveRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'objectIds',
  };
}
