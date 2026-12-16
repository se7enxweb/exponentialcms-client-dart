//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class Image {
  /// Returns a new [Image] instance.
  Image({
    required this.alt,
    required this.url,
    required this.width,
    required this.height,
    required this.mimeType,
    required this.focalPoint,
    this.variations = const [],
  });

  String? alt;

  String? url;

  int? width;

  int? height;

  String? mimeType;

  ImageFocalPoint? focalPoint;

  List<ImageVariation> variations;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Image &&
          other.alt == alt &&
          other.url == url &&
          other.width == width &&
          other.height == height &&
          other.mimeType == mimeType &&
          other.focalPoint == focalPoint &&
          _deepEquality.equals(other.variations, variations);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (alt == null ? 0 : alt!.hashCode) +
      (url == null ? 0 : url!.hashCode) +
      (width == null ? 0 : width!.hashCode) +
      (height == null ? 0 : height!.hashCode) +
      (mimeType == null ? 0 : mimeType!.hashCode) +
      (focalPoint == null ? 0 : focalPoint!.hashCode) +
      (variations.hashCode);

  @override
  String toString() =>
      'Image[alt=$alt, url=$url, width=$width, height=$height, mimeType=$mimeType, focalPoint=$focalPoint, variations=$variations]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.alt != null) {
      json[r'alt'] = this.alt;
    } else {
      json[r'alt'] = null;
    }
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
    if (this.focalPoint != null) {
      json[r'focalPoint'] = this.focalPoint;
    } else {
      json[r'focalPoint'] = null;
    }
    json[r'variations'] = this.variations;
    return json;
  }

  /// Returns a new [Image] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Image? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "Image[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "Image[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Image(
        alt: mapValueOfType<String>(json, r'alt'),
        url: mapValueOfType<String>(json, r'url'),
        width: mapValueOfType<int>(json, r'width'),
        height: mapValueOfType<int>(json, r'height'),
        mimeType: mapValueOfType<String>(json, r'mimeType'),
        focalPoint: ImageFocalPoint.fromJson(json[r'focalPoint']),
        variations: ImageVariation.listFromJson(json[r'variations']),
      );
    }
    return null;
  }

  static List<Image> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <Image>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Image.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Image> mapFromJson(dynamic json) {
    final map = <String, Image>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Image.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Image-objects as value to a dart map
  static Map<String, List<Image>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<Image>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Image.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'alt',
    'url',
    'width',
    'height',
    'mimeType',
    'focalPoint',
    'variations',
  };
}
