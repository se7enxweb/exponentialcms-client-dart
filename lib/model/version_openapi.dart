//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class VersionOpenapi {
  /// Returns a new [VersionOpenapi] instance.
  VersionOpenapi({
    required this.version,
    required this.url,
    required this.hash,
  });

  String version;

  String url;

  String hash;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is VersionOpenapi &&
          other.version == version &&
          other.url == url &&
          other.hash == hash;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (version.hashCode) + (url.hashCode) + (hash.hashCode);

  @override
  String toString() => 'VersionOpenapi[version=$version, url=$url, hash=$hash]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'version'] = this.version;
    json[r'url'] = this.url;
    json[r'hash'] = this.hash;
    return json;
  }

  /// Returns a new [VersionOpenapi] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static VersionOpenapi? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "VersionOpenapi[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "VersionOpenapi[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return VersionOpenapi(
        version: mapValueOfType<String>(json, r'version')!,
        url: mapValueOfType<String>(json, r'url')!,
        hash: mapValueOfType<String>(json, r'hash')!,
      );
    }
    return null;
  }

  static List<VersionOpenapi> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <VersionOpenapi>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = VersionOpenapi.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, VersionOpenapi> mapFromJson(dynamic json) {
    final map = <String, VersionOpenapi>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = VersionOpenapi.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of VersionOpenapi-objects as value to a dart map
  static Map<String, List<VersionOpenapi>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<VersionOpenapi>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = VersionOpenapi.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'version',
    'url',
    'hash',
  };
}
