//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class RolesRole {
  /// Returns a new [RolesRole] instance.
  RolesRole({
    required this.id,
    required this.name,
    required this.policyCount,
    required this.assignmentCount,
  });

  int id;

  String name;

  int policyCount;

  int assignmentCount;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RolesRole &&
          other.id == id &&
          other.name == name &&
          other.policyCount == policyCount &&
          other.assignmentCount == assignmentCount;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (name.hashCode) +
      (policyCount.hashCode) +
      (assignmentCount.hashCode);

  @override
  String toString() =>
      'RolesRole[id=$id, name=$name, policyCount=$policyCount, assignmentCount=$assignmentCount]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'name'] = this.name;
    json[r'policyCount'] = this.policyCount;
    json[r'assignmentCount'] = this.assignmentCount;
    return json;
  }

  /// Returns a new [RolesRole] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RolesRole? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "RolesRole[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "RolesRole[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RolesRole(
        id: mapValueOfType<int>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        policyCount: mapValueOfType<int>(json, r'policyCount')!,
        assignmentCount: mapValueOfType<int>(json, r'assignmentCount')!,
      );
    }
    return null;
  }

  static List<RolesRole> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <RolesRole>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RolesRole.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RolesRole> mapFromJson(dynamic json) {
    final map = <String, RolesRole>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RolesRole.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RolesRole-objects as value to a dart map
  static Map<String, List<RolesRole>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<RolesRole>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RolesRole.listFromJson(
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
    'policyCount',
    'assignmentCount',
  };
}
