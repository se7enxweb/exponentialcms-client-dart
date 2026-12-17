//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class OperationsSet {
  /// Returns a new [OperationsSet] instance.
  OperationsSet({
    required this.set_,
    required this.description,
    required this.version,
    required this.operations,
  });

  String set_;

  String description;

  String version;

  /// How many of its operations this request may call.
  int operations;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OperationsSet &&
          other.set_ == set_ &&
          other.description == description &&
          other.version == version &&
          other.operations == operations;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (set_.hashCode) +
      (description.hashCode) +
      (version.hashCode) +
      (operations.hashCode);

  @override
  String toString() =>
      'OperationsSet[set_=$set_, description=$description, version=$version, operations=$operations]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'set'] = this.set_;
    json[r'description'] = this.description;
    json[r'version'] = this.version;
    json[r'operations'] = this.operations;
    return json;
  }

  /// Returns a new [OperationsSet] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static OperationsSet? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "OperationsSet[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "OperationsSet[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return OperationsSet(
        set_: mapValueOfType<String>(json, r'set')!,
        description: mapValueOfType<String>(json, r'description')!,
        version: mapValueOfType<String>(json, r'version')!,
        operations: mapValueOfType<int>(json, r'operations')!,
      );
    }
    return null;
  }

  static List<OperationsSet> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <OperationsSet>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OperationsSet.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, OperationsSet> mapFromJson(dynamic json) {
    final map = <String, OperationsSet>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = OperationsSet.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of OperationsSet-objects as value to a dart map
  static Map<String, List<OperationsSet>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<OperationsSet>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = OperationsSet.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'set',
    'description',
    'version',
    'operations',
  };
}
