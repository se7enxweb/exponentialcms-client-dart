//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class HealthWebhook {
  /// Returns a new [HealthWebhook] instance.
  HealthWebhook({
    required this.endpoint,
    required this.waiting,
    required this.failed,
    this.lastResult,
    this.lastTime,
  });

  String endpoint;

  int waiting;

  int failed;

  String? lastResult;

  int? lastTime;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthWebhook &&
          other.endpoint == endpoint &&
          other.waiting == waiting &&
          other.failed == failed &&
          other.lastResult == lastResult &&
          other.lastTime == lastTime;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (endpoint.hashCode) +
      (waiting.hashCode) +
      (failed.hashCode) +
      (lastResult == null ? 0 : lastResult!.hashCode) +
      (lastTime == null ? 0 : lastTime!.hashCode);

  @override
  String toString() =>
      'HealthWebhook[endpoint=$endpoint, waiting=$waiting, failed=$failed, lastResult=$lastResult, lastTime=$lastTime]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'endpoint'] = this.endpoint;
    json[r'waiting'] = this.waiting;
    json[r'failed'] = this.failed;
    if (this.lastResult != null) {
      json[r'lastResult'] = this.lastResult;
    } else {
      json[r'lastResult'] = null;
    }
    if (this.lastTime != null) {
      json[r'lastTime'] = this.lastTime;
    } else {
      json[r'lastTime'] = null;
    }
    return json;
  }

  /// Returns a new [HealthWebhook] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static HealthWebhook? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "HealthWebhook[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "HealthWebhook[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return HealthWebhook(
        endpoint: mapValueOfType<String>(json, r'endpoint')!,
        waiting: mapValueOfType<int>(json, r'waiting')!,
        failed: mapValueOfType<int>(json, r'failed')!,
        lastResult: mapValueOfType<String>(json, r'lastResult'),
        lastTime: mapValueOfType<int>(json, r'lastTime'),
      );
    }
    return null;
  }

  static List<HealthWebhook> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthWebhook>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthWebhook.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, HealthWebhook> mapFromJson(dynamic json) {
    final map = <String, HealthWebhook>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = HealthWebhook.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of HealthWebhook-objects as value to a dart map
  static Map<String, List<HealthWebhook>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<HealthWebhook>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = HealthWebhook.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'endpoint',
    'waiting',
    'failed',
  };
}
