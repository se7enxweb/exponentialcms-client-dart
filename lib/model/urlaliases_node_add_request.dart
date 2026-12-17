//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UrlaliasesNodeAddRequest {
  /// Returns a new [UrlaliasesNodeAddRequest] instance.
  UrlaliasesNodeAddRequest({
    required this.alias,
    required this.language,
    this.atRoot = false,
    this.redirects = false,
  });

  String alias;

  /// A locale, e.g. eng-US.
  String language;

  /// Place the alias at the top instead of below the node's parent.
  bool atRoot;

  bool redirects;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UrlaliasesNodeAddRequest &&
          other.alias == alias &&
          other.language == language &&
          other.atRoot == atRoot &&
          other.redirects == redirects;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (alias.hashCode) +
      (language.hashCode) +
      (atRoot.hashCode) +
      (redirects.hashCode);

  @override
  String toString() =>
      'UrlaliasesNodeAddRequest[alias=$alias, language=$language, atRoot=$atRoot, redirects=$redirects]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'alias'] = this.alias;
    json[r'language'] = this.language;
    json[r'atRoot'] = this.atRoot;
    json[r'redirects'] = this.redirects;
    return json;
  }

  /// Returns a new [UrlaliasesNodeAddRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UrlaliasesNodeAddRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UrlaliasesNodeAddRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UrlaliasesNodeAddRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UrlaliasesNodeAddRequest(
        alias: mapValueOfType<String>(json, r'alias')!,
        language: mapValueOfType<String>(json, r'language')!,
        atRoot: mapValueOfType<bool>(json, r'atRoot') ?? false,
        redirects: mapValueOfType<bool>(json, r'redirects') ?? false,
      );
    }
    return null;
  }

  static List<UrlaliasesNodeAddRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UrlaliasesNodeAddRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UrlaliasesNodeAddRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UrlaliasesNodeAddRequest> mapFromJson(dynamic json) {
    final map = <String, UrlaliasesNodeAddRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UrlaliasesNodeAddRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UrlaliasesNodeAddRequest-objects as value to a dart map
  static Map<String, List<UrlaliasesNodeAddRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UrlaliasesNodeAddRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UrlaliasesNodeAddRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'alias',
    'language',
  };
}
