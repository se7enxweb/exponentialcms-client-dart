//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialDraftsCreateRequest {
  /// Returns a new [EditorialDraftsCreateRequest] instance.
  EditorialDraftsCreateRequest({
    this.fromVersion,
    this.language,
  });

  /// Minimum value: 1
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? fromVersion;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? language;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialDraftsCreateRequest &&
          other.fromVersion == fromVersion &&
          other.language == language;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (fromVersion == null ? 0 : fromVersion!.hashCode) +
      (language == null ? 0 : language!.hashCode);

  @override
  String toString() =>
      'EditorialDraftsCreateRequest[fromVersion=$fromVersion, language=$language]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.fromVersion != null) {
      json[r'fromVersion'] = this.fromVersion;
    } else {
      json[r'fromVersion'] = null;
    }
    if (this.language != null) {
      json[r'language'] = this.language;
    } else {
      json[r'language'] = null;
    }
    return json;
  }

  /// Returns a new [EditorialDraftsCreateRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialDraftsCreateRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialDraftsCreateRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialDraftsCreateRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialDraftsCreateRequest(
        fromVersion: mapValueOfType<int>(json, r'fromVersion'),
        language: mapValueOfType<String>(json, r'language'),
      );
    }
    return null;
  }

  static List<EditorialDraftsCreateRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialDraftsCreateRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialDraftsCreateRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialDraftsCreateRequest> mapFromJson(dynamic json) {
    final map = <String, EditorialDraftsCreateRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialDraftsCreateRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialDraftsCreateRequest-objects as value to a dart map
  static Map<String, List<EditorialDraftsCreateRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialDraftsCreateRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialDraftsCreateRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{};
}
