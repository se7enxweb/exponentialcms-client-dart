//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WebhooksTestResult {
  /// Returns a new [WebhooksTestResult] instance.
  WebhooksTestResult({
    required this.endpoint,
    required this.sent,
    required this.status,
    required this.ms,
    required this.error,
  });

  String endpoint;

  bool sent;

  int status;

  int ms;

  String? error;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WebhooksTestResult &&
          other.endpoint == endpoint &&
          other.sent == sent &&
          other.status == status &&
          other.ms == ms &&
          other.error == error;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (endpoint.hashCode) +
      (sent.hashCode) +
      (status.hashCode) +
      (ms.hashCode) +
      (error == null ? 0 : error!.hashCode);

  @override
  String toString() =>
      'WebhooksTestResult[endpoint=$endpoint, sent=$sent, status=$status, ms=$ms, error=$error]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'endpoint'] = this.endpoint;
    json[r'sent'] = this.sent;
    json[r'status'] = this.status;
    json[r'ms'] = this.ms;
    if (this.error != null) {
      json[r'error'] = this.error;
    } else {
      json[r'error'] = null;
    }
    return json;
  }

  /// Returns a new [WebhooksTestResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhooksTestResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WebhooksTestResult[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WebhooksTestResult[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebhooksTestResult(
        endpoint: mapValueOfType<String>(json, r'endpoint')!,
        sent: mapValueOfType<bool>(json, r'sent')!,
        status: mapValueOfType<int>(json, r'status')!,
        ms: mapValueOfType<int>(json, r'ms')!,
        error: mapValueOfType<String>(json, r'error'),
      );
    }
    return null;
  }

  static List<WebhooksTestResult> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksTestResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksTestResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhooksTestResult> mapFromJson(dynamic json) {
    final map = <String, WebhooksTestResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhooksTestResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhooksTestResult-objects as value to a dart map
  static Map<String, List<WebhooksTestResult>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WebhooksTestResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhooksTestResult.listFromJson(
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
    'sent',
    'status',
    'ms',
    'error',
  };
}
