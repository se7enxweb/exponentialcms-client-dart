//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UrlaliasesAlias {
  /// Returns a new [UrlaliasesAlias] instance.
  UrlaliasesAlias({
    required this.key,
    required this.path,
    required this.language,
    required this.redirects,
  });

  /// What urlaliases.node.remove takes.
  String key;

  String path;

  String language;

  /// The alias redirects to the node's address instead of showing it.
  bool redirects;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UrlaliasesAlias &&
          other.key == key &&
          other.path == path &&
          other.language == language &&
          other.redirects == redirects;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (key.hashCode) +
      (path.hashCode) +
      (language.hashCode) +
      (redirects.hashCode);

  @override
  String toString() =>
      'UrlaliasesAlias[key=$key, path=$path, language=$language, redirects=$redirects]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'key'] = this.key;
    json[r'path'] = this.path;
    json[r'language'] = this.language;
    json[r'redirects'] = this.redirects;
    return json;
  }

  /// Returns a new [UrlaliasesAlias] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UrlaliasesAlias? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UrlaliasesAlias[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UrlaliasesAlias[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UrlaliasesAlias(
        key: mapValueOfType<String>(json, r'key')!,
        path: mapValueOfType<String>(json, r'path')!,
        language: mapValueOfType<String>(json, r'language')!,
        redirects: mapValueOfType<bool>(json, r'redirects')!,
      );
    }
    return null;
  }

  static List<UrlaliasesAlias> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UrlaliasesAlias>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UrlaliasesAlias.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UrlaliasesAlias> mapFromJson(dynamic json) {
    final map = <String, UrlaliasesAlias>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UrlaliasesAlias.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UrlaliasesAlias-objects as value to a dart map
  static Map<String, List<UrlaliasesAlias>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UrlaliasesAlias>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UrlaliasesAlias.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'key',
    'path',
    'language',
    'redirects',
  };
}
