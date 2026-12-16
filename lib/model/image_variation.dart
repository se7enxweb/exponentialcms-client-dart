//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ImageVariation {
  /// Returns a new [ImageVariation] instance.
  ImageVariation({
    required this.alias,
    required this.url,
    required this.width,
    required this.height,
    required this.mimeType,
  });

  String alias;

  String? url;

  int? width;

  int? height;

  String? mimeType;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ImageVariation &&
          other.alias == alias &&
          other.url == url &&
          other.width == width &&
          other.height == height &&
          other.mimeType == mimeType;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (alias.hashCode) +
      (url == null ? 0 : url!.hashCode) +
      (width == null ? 0 : width!.hashCode) +
      (height == null ? 0 : height!.hashCode) +
      (mimeType == null ? 0 : mimeType!.hashCode);

  @override
  String toString() =>
      'ImageVariation[alias=$alias, url=$url, width=$width, height=$height, mimeType=$mimeType]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'alias'] = this.alias;
    if (this.url != null) {
      json[r'url'] = this.url;
    } else {
      json[r'url'] = null;
    }
    if (this.width != null) {
      json[r'width'] = this.width;
    } else {
      json[r'width'] = null;
    }
    if (this.height != null) {
      json[r'height'] = this.height;
    } else {
      json[r'height'] = null;
    }
    if (this.mimeType != null) {
      json[r'mimeType'] = this.mimeType;
    } else {
      json[r'mimeType'] = null;
    }
    return json;
  }

  /// Returns a new [ImageVariation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ImageVariation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ImageVariation[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ImageVariation[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ImageVariation(
        alias: mapValueOfType<String>(json, r'alias')!,
        url: mapValueOfType<String>(json, r'url'),
        width: mapValueOfType<int>(json, r'width'),
        height: mapValueOfType<int>(json, r'height'),
        mimeType: mapValueOfType<String>(json, r'mimeType'),
      );
    }
    return null;
  }

  static List<ImageVariation> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ImageVariation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ImageVariation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ImageVariation> mapFromJson(dynamic json) {
    final map = <String, ImageVariation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ImageVariation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ImageVariation-objects as value to a dart map
  static Map<String, List<ImageVariation>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ImageVariation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ImageVariation.listFromJson(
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
    'url',
    'width',
    'height',
    'mimeType',
  };
}
