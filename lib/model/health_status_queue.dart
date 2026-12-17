//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class HealthStatusQueue {
  /// Returns a new [HealthStatusQueue] instance.
  HealthStatusQueue({
    required this.available,
    this.installed,
    this.workers,
  });

  bool available;

  bool? installed;

  int? workers;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthStatusQueue &&
          other.available == available &&
          other.installed == installed &&
          other.workers == workers;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (available.hashCode) +
      (installed == null ? 0 : installed!.hashCode) +
      (workers == null ? 0 : workers!.hashCode);

  @override
  String toString() =>
      'HealthStatusQueue[available=$available, installed=$installed, workers=$workers]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'available'] = this.available;
    if (this.installed != null) {
      json[r'installed'] = this.installed;
    } else {
      json[r'installed'] = null;
    }
    if (this.workers != null) {
      json[r'workers'] = this.workers;
    } else {
      json[r'workers'] = null;
    }
    return json;
  }

  /// Returns a new [HealthStatusQueue] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static HealthStatusQueue? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "HealthStatusQueue[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "HealthStatusQueue[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return HealthStatusQueue(
        available: mapValueOfType<bool>(json, r'available')!,
        installed: mapValueOfType<bool>(json, r'installed'),
        workers: mapValueOfType<int>(json, r'workers'),
      );
    }
    return null;
  }

  static List<HealthStatusQueue> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthStatusQueue>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthStatusQueue.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, HealthStatusQueue> mapFromJson(dynamic json) {
    final map = <String, HealthStatusQueue>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = HealthStatusQueue.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of HealthStatusQueue-objects as value to a dart map
  static Map<String, List<HealthStatusQueue>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<HealthStatusQueue>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = HealthStatusQueue.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'available',
  };
}
