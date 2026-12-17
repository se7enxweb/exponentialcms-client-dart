//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialPreviewToken {
  /// Returns a new [EditorialPreviewToken] instance.
  EditorialPreviewToken({
    required this.token,
    required this.expires,
    required this.contentId,
    required this.version,
    required this.language,
  });

  String token;

  /// ISO 8601.
  String expires;

  int contentId;

  int version;

  String language;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialPreviewToken &&
          other.token == token &&
          other.expires == expires &&
          other.contentId == contentId &&
          other.version == version &&
          other.language == language;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (token.hashCode) +
      (expires.hashCode) +
      (contentId.hashCode) +
      (version.hashCode) +
      (language.hashCode);

  @override
  String toString() =>
      'EditorialPreviewToken[token=$token, expires=$expires, contentId=$contentId, version=$version, language=$language]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'token'] = this.token;
    json[r'expires'] = this.expires;
    json[r'contentId'] = this.contentId;
    json[r'version'] = this.version;
    json[r'language'] = this.language;
    return json;
  }

  /// Returns a new [EditorialPreviewToken] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialPreviewToken? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialPreviewToken[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialPreviewToken[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialPreviewToken(
        token: mapValueOfType<String>(json, r'token')!,
        expires: mapValueOfType<String>(json, r'expires')!,
        contentId: mapValueOfType<int>(json, r'contentId')!,
        version: mapValueOfType<int>(json, r'version')!,
        language: mapValueOfType<String>(json, r'language')!,
      );
    }
    return null;
  }

  static List<EditorialPreviewToken> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialPreviewToken>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialPreviewToken.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialPreviewToken> mapFromJson(dynamic json) {
    final map = <String, EditorialPreviewToken>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialPreviewToken.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialPreviewToken-objects as value to a dart map
  static Map<String, List<EditorialPreviewToken>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialPreviewToken>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialPreviewToken.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'token',
    'expires',
    'contentId',
    'version',
    'language',
  };
}
