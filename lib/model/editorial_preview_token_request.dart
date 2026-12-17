//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialPreviewTokenRequest {
  /// Returns a new [EditorialPreviewTokenRequest] instance.
  EditorialPreviewTokenRequest({
    this.language,
    this.ttl,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? language;

  /// Seconds (at most MaxPreviewTokenTtl).
  ///
  /// Minimum value: 1
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? ttl;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialPreviewTokenRequest &&
          other.language == language &&
          other.ttl == ttl;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (language == null ? 0 : language!.hashCode) +
      (ttl == null ? 0 : ttl!.hashCode);

  @override
  String toString() =>
      'EditorialPreviewTokenRequest[language=$language, ttl=$ttl]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.language != null) {
      json[r'language'] = this.language;
    } else {
      json[r'language'] = null;
    }
    if (this.ttl != null) {
      json[r'ttl'] = this.ttl;
    } else {
      json[r'ttl'] = null;
    }
    return json;
  }

  /// Returns a new [EditorialPreviewTokenRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialPreviewTokenRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialPreviewTokenRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialPreviewTokenRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialPreviewTokenRequest(
        language: mapValueOfType<String>(json, r'language'),
        ttl: mapValueOfType<int>(json, r'ttl'),
      );
    }
    return null;
  }

  static List<EditorialPreviewTokenRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialPreviewTokenRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialPreviewTokenRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialPreviewTokenRequest> mapFromJson(dynamic json) {
    final map = <String, EditorialPreviewTokenRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialPreviewTokenRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialPreviewTokenRequest-objects as value to a dart map
  static Map<String, List<EditorialPreviewTokenRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialPreviewTokenRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialPreviewTokenRequest.listFromJson(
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
