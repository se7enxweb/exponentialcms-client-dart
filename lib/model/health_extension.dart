//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class HealthExtension {
  /// Returns a new [HealthExtension] instance.
  HealthExtension({
    required this.name,
    required this.version,
  });

  String name;

  String? version;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthExtension &&
          other.name == name &&
          other.version == version;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) + (version == null ? 0 : version!.hashCode);

  @override
  String toString() => 'HealthExtension[name=$name, version=$version]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    if (this.version != null) {
      json[r'version'] = this.version;
    } else {
      json[r'version'] = null;
    }
    return json;
  }

  /// Returns a new [HealthExtension] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static HealthExtension? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "HealthExtension[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "HealthExtension[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return HealthExtension(
        name: mapValueOfType<String>(json, r'name')!,
        version: mapValueOfType<String>(json, r'version'),
      );
    }
    return null;
  }

  static List<HealthExtension> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthExtension>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthExtension.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, HealthExtension> mapFromJson(dynamic json) {
    final map = <String, HealthExtension>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = HealthExtension.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of HealthExtension-objects as value to a dart map
  static Map<String, List<HealthExtension>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<HealthExtension>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = HealthExtension.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'version',
  };
}
