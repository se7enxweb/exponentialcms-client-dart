//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaUploadCommitRequest {
  /// Returns a new [MediaUploadCommitRequest] instance.
  MediaUploadCommitRequest({
    this.text,
  });

  /// The alternative text (image) or the file name shown (file).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? text;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediaUploadCommitRequest && other.text == text;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (text == null ? 0 : text!.hashCode);

  @override
  String toString() => 'MediaUploadCommitRequest[text=$text]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.text != null) {
      json[r'text'] = this.text;
    } else {
      json[r'text'] = null;
    }
    return json;
  }

  /// Returns a new [MediaUploadCommitRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MediaUploadCommitRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MediaUploadCommitRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MediaUploadCommitRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MediaUploadCommitRequest(
        text: mapValueOfType<String>(json, r'text'),
      );
    }
    return null;
  }

  static List<MediaUploadCommitRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaUploadCommitRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaUploadCommitRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MediaUploadCommitRequest> mapFromJson(dynamic json) {
    final map = <String, MediaUploadCommitRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MediaUploadCommitRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MediaUploadCommitRequest-objects as value to a dart map
  static Map<String, List<MediaUploadCommitRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MediaUploadCommitRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MediaUploadCommitRequest.listFromJson(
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
