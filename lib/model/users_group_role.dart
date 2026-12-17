//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UsersGroupRole {
  /// Returns a new [UsersGroupRole] instance.
  UsersGroupRole({
    required this.roleId,
    required this.name,
    required this.limitation,
  });

  int roleId;

  String name;

  UsersLimitation? limitation;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UsersGroupRole &&
          other.roleId == roleId &&
          other.name == name &&
          other.limitation == limitation;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (roleId.hashCode) +
      (name.hashCode) +
      (limitation == null ? 0 : limitation!.hashCode);

  @override
  String toString() =>
      'UsersGroupRole[roleId=$roleId, name=$name, limitation=$limitation]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'roleId'] = this.roleId;
    json[r'name'] = this.name;
    if (this.limitation != null) {
      json[r'limitation'] = this.limitation;
    } else {
      json[r'limitation'] = null;
    }
    return json;
  }

  /// Returns a new [UsersGroupRole] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UsersGroupRole? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UsersGroupRole[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UsersGroupRole[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UsersGroupRole(
        roleId: mapValueOfType<int>(json, r'roleId')!,
        name: mapValueOfType<String>(json, r'name')!,
        limitation: UsersLimitation.fromJson(json[r'limitation']),
      );
    }
    return null;
  }

  static List<UsersGroupRole> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UsersGroupRole>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersGroupRole.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UsersGroupRole> mapFromJson(dynamic json) {
    final map = <String, UsersGroupRole>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UsersGroupRole.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UsersGroupRole-objects as value to a dart map
  static Map<String, List<UsersGroupRole>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UsersGroupRole>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UsersGroupRole.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'roleId',
    'name',
    'limitation',
  };
}
