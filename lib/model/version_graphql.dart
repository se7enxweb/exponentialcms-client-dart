//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class VersionGraphql {
  /// Returns a new [VersionGraphql] instance.
  VersionGraphql({
    required this.enabled,
    required this.url,
    required this.sdlUrl,
    required this.schemaHash,
  });

  bool enabled;

  String url;

  String sdlUrl;

  String? schemaHash;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VersionGraphql &&
          other.enabled == enabled &&
          other.url == url &&
          other.sdlUrl == sdlUrl &&
          other.schemaHash == schemaHash;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (enabled.hashCode) +
      (url.hashCode) +
      (sdlUrl.hashCode) +
      (schemaHash == null ? 0 : schemaHash!.hashCode);

  @override
  String toString() =>
      'VersionGraphql[enabled=$enabled, url=$url, sdlUrl=$sdlUrl, schemaHash=$schemaHash]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'enabled'] = this.enabled;
    json[r'url'] = this.url;
    json[r'sdlUrl'] = this.sdlUrl;
    if (this.schemaHash != null) {
      json[r'schemaHash'] = this.schemaHash;
    } else {
      json[r'schemaHash'] = null;
    }
    return json;
  }

  /// Returns a new [VersionGraphql] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static VersionGraphql? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "VersionGraphql[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "VersionGraphql[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return VersionGraphql(
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        url: mapValueOfType<String>(json, r'url')!,
        sdlUrl: mapValueOfType<String>(json, r'sdlUrl')!,
        schemaHash: mapValueOfType<String>(json, r'schemaHash'),
      );
    }
    return null;
  }

  static List<VersionGraphql> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <VersionGraphql>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = VersionGraphql.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, VersionGraphql> mapFromJson(dynamic json) {
    final map = <String, VersionGraphql>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = VersionGraphql.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of VersionGraphql-objects as value to a dart map
  static Map<String, List<VersionGraphql>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<VersionGraphql>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = VersionGraphql.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'enabled',
    'url',
    'sdlUrl',
    'schemaHash',
  };
}
