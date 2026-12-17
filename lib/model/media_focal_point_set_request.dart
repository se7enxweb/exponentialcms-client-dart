//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaFocalPointSetRequest {
  /// Returns a new [MediaFocalPointSetRequest] instance.
  MediaFocalPointSetRequest({
    required this.version,
    this.language,
    required this.focalPoint,
    this.crop,
  });

  /// A draft (editorialDraftsCreate); publishing it publishes the focal point.
  ///
  /// Minimum value: 1
  int version;

  /// Default: the draft's initial language.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? language;

  MediaFocalPoint? focalPoint;

  MediaCrop? crop;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediaFocalPointSetRequest &&
          other.version == version &&
          other.language == language &&
          other.focalPoint == focalPoint &&
          other.crop == crop;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (version.hashCode) +
      (language == null ? 0 : language!.hashCode) +
      (focalPoint == null ? 0 : focalPoint!.hashCode) +
      (crop == null ? 0 : crop!.hashCode);

  @override
  String toString() =>
      'MediaFocalPointSetRequest[version=$version, language=$language, focalPoint=$focalPoint, crop=$crop]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'version'] = this.version;
    if (this.language != null) {
      json[r'language'] = this.language;
    } else {
      json[r'language'] = null;
    }
    if (this.focalPoint != null) {
      json[r'focalPoint'] = this.focalPoint;
    } else {
      json[r'focalPoint'] = null;
    }
    if (this.crop != null) {
      json[r'crop'] = this.crop;
    } else {
      json[r'crop'] = null;
    }
    return json;
  }

  /// Returns a new [MediaFocalPointSetRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MediaFocalPointSetRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MediaFocalPointSetRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MediaFocalPointSetRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MediaFocalPointSetRequest(
        version: mapValueOfType<int>(json, r'version')!,
        language: mapValueOfType<String>(json, r'language'),
        focalPoint: MediaFocalPoint.fromJson(json[r'focalPoint']),
        crop: MediaCrop.fromJson(json[r'crop']),
      );
    }
    return null;
  }

  static List<MediaFocalPointSetRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaFocalPointSetRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaFocalPointSetRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MediaFocalPointSetRequest> mapFromJson(dynamic json) {
    final map = <String, MediaFocalPointSetRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MediaFocalPointSetRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MediaFocalPointSetRequest-objects as value to a dart map
  static Map<String, List<MediaFocalPointSetRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MediaFocalPointSetRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MediaFocalPointSetRequest.listFromJson(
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
    'focalPoint',
  };
}
