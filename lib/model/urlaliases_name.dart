//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UrlaliasesName {
  /// Returns a new [UrlaliasesName] instance.
  UrlaliasesName({
    required this.path,
    required this.language,
  });

  /// Without a leading /.
  String path;

  String language;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UrlaliasesName &&
          other.path == path &&
          other.language == language;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (path.hashCode) + (language.hashCode);

  @override
  String toString() => 'UrlaliasesName[path=$path, language=$language]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'path'] = this.path;
    json[r'language'] = this.language;
    return json;
  }

  /// Returns a new [UrlaliasesName] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UrlaliasesName? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UrlaliasesName[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UrlaliasesName[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UrlaliasesName(
        path: mapValueOfType<String>(json, r'path')!,
        language: mapValueOfType<String>(json, r'language')!,
      );
    }
    return null;
  }

  static List<UrlaliasesName> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UrlaliasesName>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UrlaliasesName.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UrlaliasesName> mapFromJson(dynamic json) {
    final map = <String, UrlaliasesName>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UrlaliasesName.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UrlaliasesName-objects as value to a dart map
  static Map<String, List<UrlaliasesName>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UrlaliasesName>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UrlaliasesName.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'path',
    'language',
  };
}
