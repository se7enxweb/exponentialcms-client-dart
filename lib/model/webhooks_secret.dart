//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WebhooksSecret {
  /// Returns a new [WebhooksSecret] instance.
  WebhooksSecret({
    required this.name,
    required this.secret,
    required this.graceUntil,
  });

  String name;

  /// The new signing secret, shown this once and never again.
  String secret;

  /// ISO 8601: until then every delivery is signed with the old secret too (two sha256= values); null: the old secret is gone now.
  String? graceUntil;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WebhooksSecret &&
          other.name == name &&
          other.secret == secret &&
          other.graceUntil == graceUntil;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) +
      (secret.hashCode) +
      (graceUntil == null ? 0 : graceUntil!.hashCode);

  @override
  String toString() =>
      'WebhooksSecret[name=$name, secret=$secret, graceUntil=$graceUntil]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    json[r'secret'] = this.secret;
    if (this.graceUntil != null) {
      json[r'graceUntil'] = this.graceUntil;
    } else {
      json[r'graceUntil'] = null;
    }
    return json;
  }

  /// Returns a new [WebhooksSecret] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhooksSecret? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WebhooksSecret[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WebhooksSecret[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WebhooksSecret(
        name: mapValueOfType<String>(json, r'name')!,
        secret: mapValueOfType<String>(json, r'secret')!,
        graceUntil: mapValueOfType<String>(json, r'graceUntil'),
      );
    }
    return null;
  }

  static List<WebhooksSecret> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WebhooksSecret>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhooksSecret.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhooksSecret> mapFromJson(dynamic json) {
    final map = <String, WebhooksSecret>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhooksSecret.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhooksSecret-objects as value to a dart map
  static Map<String, List<WebhooksSecret>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WebhooksSecret>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhooksSecret.listFromJson(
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
    'secret',
    'graceUntil',
  };
}
