//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class HealthCheck {
  /// Returns a new [HealthCheck] instance.
  HealthCheck({
    required this.name,
    required this.ok,
    this.ms,
  });

  String name;

  bool ok;

  /// How long the check took.
  num? ms;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthCheck &&
          other.name == name &&
          other.ok == ok &&
          other.ms == ms;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) + (ok.hashCode) + (ms == null ? 0 : ms!.hashCode);

  @override
  String toString() => 'HealthCheck[name=$name, ok=$ok, ms=$ms]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    json[r'ok'] = this.ok;
    if (this.ms != null) {
      json[r'ms'] = this.ms;
    } else {
      json[r'ms'] = null;
    }
    return json;
  }

  /// Returns a new [HealthCheck] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static HealthCheck? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "HealthCheck[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "HealthCheck[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return HealthCheck(
        name: mapValueOfType<String>(json, r'name')!,
        ok: mapValueOfType<bool>(json, r'ok')!,
        ms: json[r'ms'] == null ? null : num.parse('${json[r'ms']}'),
      );
    }
    return null;
  }

  static List<HealthCheck> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthCheck>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthCheck.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, HealthCheck> mapFromJson(dynamic json) {
    final map = <String, HealthCheck>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = HealthCheck.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of HealthCheck-objects as value to a dart map
  static Map<String, List<HealthCheck>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<HealthCheck>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = HealthCheck.listFromJson(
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
    'ok',
  };
}
