//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WebhooksSaved {
  /// Returns a new [WebhooksSaved] instance.
  WebhooksSaved({
    required this.endpoint,
    required this.secret,
  });

  WebhooksEndpoint endpoint;

  /// A new signing secret, shown this once and never again; null when the stored secret stays.
  String? secret;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WebhooksSaved &&
          other.endpoint == endpoint &&
          other.secret == secret;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (endpoint.hashCode) + (secret == null ? 0 : secret!.hashCode);

  @override
  String toString() => 'WebhooksSaved[endpoint=$endpoint, secret=$secret]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'endpoint'] = this.endpoint;
    if (this.secret != null) {
      json[r'secret'] = this.secret;
    } else {
      json[r'secret'] = null;
    }
    return json;
  }

  /// Returns a new [WebhooksSaved] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhooksSaved? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WebhooksSaved[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WebhooksSaved[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebhooksSaved(
        endpoint: WebhooksEndpoint.fromJson(json[r'endpoint'])!,
        secret: mapValueOfType<String>(json, r'secret'),
      );
    }
    return null;
  }

  static List<WebhooksSaved> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksSaved>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksSaved.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhooksSaved> mapFromJson(dynamic json) {
    final map = <String, WebhooksSaved>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhooksSaved.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhooksSaved-objects as value to a dart map
  static Map<String, List<WebhooksSaved>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WebhooksSaved>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhooksSaved.listFromJson(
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
    'secret',
  };
}
