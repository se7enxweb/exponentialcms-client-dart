//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UsersLimitation {
  /// Returns a new [UsersLimitation] instance.
  UsersLimitation({
    required this.identifier,
    required this.value,
  });

  /// Subtree or Section.
  String identifier;

  String value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UsersLimitation &&
          other.identifier == identifier &&
          other.value == value;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (identifier.hashCode) + (value.hashCode);

  @override
  String toString() => 'UsersLimitation[identifier=$identifier, value=$value]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'identifier'] = this.identifier;
    json[r'value'] = this.value;
    return json;
  }

  /// Returns a new [UsersLimitation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UsersLimitation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UsersLimitation[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UsersLimitation[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UsersLimitation(
        identifier: mapValueOfType<String>(json, r'identifier')!,
        value: mapValueOfType<String>(json, r'value')!,
      );
    }
    return null;
  }

  static List<UsersLimitation> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UsersLimitation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersLimitation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UsersLimitation> mapFromJson(dynamic json) {
    final map = <String, UsersLimitation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UsersLimitation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UsersLimitation-objects as value to a dart map
  static Map<String, List<UsersLimitation>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UsersLimitation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UsersLimitation.listFromJson(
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
    'value',
  };
}
