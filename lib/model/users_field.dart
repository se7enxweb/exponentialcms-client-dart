//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UsersField {
  /// Returns a new [UsersField] instance.
  UsersField({
    required this.identifier,
    required this.name,
    required this.datatype,
    required this.value,
  });

  String identifier;

  String name;

  String datatype;

  String? value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UsersField &&
          other.identifier == identifier &&
          other.name == name &&
          other.datatype == datatype &&
          other.value == value;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (identifier.hashCode) +
      (name.hashCode) +
      (datatype.hashCode) +
      (value == null ? 0 : value!.hashCode);

  @override
  String toString() =>
      'UsersField[identifier=$identifier, name=$name, datatype=$datatype, value=$value]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'identifier'] = this.identifier;
    json[r'name'] = this.name;
    json[r'datatype'] = this.datatype;
    if (this.value != null) {
      json[r'value'] = this.value;
    } else {
      json[r'value'] = null;
    }
    return json;
  }

  /// Returns a new [UsersField] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UsersField? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UsersField[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UsersField[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UsersField(
        identifier: mapValueOfType<String>(json, r'identifier')!,
        name: mapValueOfType<String>(json, r'name')!,
        datatype: mapValueOfType<String>(json, r'datatype')!,
        value: mapValueOfType<String>(json, r'value'),
      );
    }
    return null;
  }

  static List<UsersField> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UsersField>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersField.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UsersField> mapFromJson(dynamic json) {
    final map = <String, UsersField>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UsersField.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UsersField-objects as value to a dart map
  static Map<String, List<UsersField>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UsersField>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UsersField.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'identifier',
    'name',
    'datatype',
    'value',
  };
}
