//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class HealthStatusSearch {
  /// Returns a new [HealthStatusSearch] instance.
  HealthStatusSearch({
    required this.engine,
  });

  String engine;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthStatusSearch && other.engine == engine;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (engine.hashCode);

  @override
  String toString() => 'HealthStatusSearch[engine=$engine]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'engine'] = this.engine;
    return json;
  }

  /// Returns a new [HealthStatusSearch] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static HealthStatusSearch? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "HealthStatusSearch[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "HealthStatusSearch[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return HealthStatusSearch(
        engine: mapValueOfType<String>(json, r'engine')!,
      );
    }
    return null;
  }

  static List<HealthStatusSearch> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthStatusSearch>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthStatusSearch.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, HealthStatusSearch> mapFromJson(dynamic json) {
    final map = <String, HealthStatusSearch>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = HealthStatusSearch.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of HealthStatusSearch-objects as value to a dart map
  static Map<String, List<HealthStatusSearch>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<HealthStatusSearch>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = HealthStatusSearch.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'engine',
  };
}
