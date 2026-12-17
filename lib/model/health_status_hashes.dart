//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class HealthStatusHashes {
  /// Returns a new [HealthStatusHashes] instance.
  HealthStatusHashes({
    required this.openapi,
    required this.graphql,
    required this.operations,
  });

  String? openapi;

  String? graphql;

  String operations;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthStatusHashes &&
          other.openapi == openapi &&
          other.graphql == graphql &&
          other.operations == operations;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (openapi == null ? 0 : openapi!.hashCode) +
      (graphql == null ? 0 : graphql!.hashCode) +
      (operations.hashCode);

  @override
  String toString() =>
      'HealthStatusHashes[openapi=$openapi, graphql=$graphql, operations=$operations]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.openapi != null) {
      json[r'openapi'] = this.openapi;
    } else {
      json[r'openapi'] = null;
    }
    if (this.graphql != null) {
      json[r'graphql'] = this.graphql;
    } else {
      json[r'graphql'] = null;
    }
    json[r'operations'] = this.operations;
    return json;
  }

  /// Returns a new [HealthStatusHashes] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static HealthStatusHashes? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "HealthStatusHashes[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "HealthStatusHashes[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return HealthStatusHashes(
        openapi: mapValueOfType<String>(json, r'openapi'),
        graphql: mapValueOfType<String>(json, r'graphql'),
        operations: mapValueOfType<String>(json, r'operations')!,
      );
    }
    return null;
  }

  static List<HealthStatusHashes> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthStatusHashes>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthStatusHashes.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, HealthStatusHashes> mapFromJson(dynamic json) {
    final map = <String, HealthStatusHashes>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = HealthStatusHashes.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of HealthStatusHashes-objects as value to a dart map
  static Map<String, List<HealthStatusHashes>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<HealthStatusHashes>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = HealthStatusHashes.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'openapi',
    'graphql',
    'operations',
  };
}
