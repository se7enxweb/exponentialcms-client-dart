//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaFocalPointResult {
  /// Returns a new [MediaFocalPointResult] instance.
  MediaFocalPointResult({
    required this.contentId,
    required this.attribute,
    required this.version,
    required this.focalPoint,
    required this.crop,
  });

  int contentId;

  String attribute;

  int version;

  MediaFocalPoint? focalPoint;

  MediaCrop? crop;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediaFocalPointResult &&
          other.contentId == contentId &&
          other.attribute == attribute &&
          other.version == version &&
          other.focalPoint == focalPoint &&
          other.crop == crop;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (contentId.hashCode) +
      (attribute.hashCode) +
      (version.hashCode) +
      (focalPoint == null ? 0 : focalPoint!.hashCode) +
      (crop == null ? 0 : crop!.hashCode);

  @override
  String toString() =>
      'MediaFocalPointResult[contentId=$contentId, attribute=$attribute, version=$version, focalPoint=$focalPoint, crop=$crop]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'contentId'] = this.contentId;
    json[r'attribute'] = this.attribute;
    json[r'version'] = this.version;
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

  /// Returns a new [MediaFocalPointResult] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MediaFocalPointResult? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MediaFocalPointResult[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MediaFocalPointResult[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MediaFocalPointResult(
        contentId: mapValueOfType<int>(json, r'contentId')!,
        attribute: mapValueOfType<String>(json, r'attribute')!,
        version: mapValueOfType<int>(json, r'version')!,
        focalPoint: MediaFocalPoint.fromJson(json[r'focalPoint']),
        crop: MediaCrop.fromJson(json[r'crop']),
      );
    }
    return null;
  }

  static List<MediaFocalPointResult> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaFocalPointResult>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaFocalPointResult.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MediaFocalPointResult> mapFromJson(dynamic json) {
    final map = <String, MediaFocalPointResult>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MediaFocalPointResult.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MediaFocalPointResult-objects as value to a dart map
  static Map<String, List<MediaFocalPointResult>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MediaFocalPointResult>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MediaFocalPointResult.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'contentId',
    'attribute',
    'version',
    'focalPoint',
    'crop',
  };
}
