//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaImage {
  /// Returns a new [MediaImage] instance.
  MediaImage({
    required this.contentId,
    required this.attribute,
    required this.alternativeText,
    required this.original,
    this.variations = const [],
    required this.srcset,
    required this.focalPoint,
    required this.crop,
    this.formats = const [],
  });

  int contentId;

  String attribute;

  String alternativeText;

  MediaVariation? original;

  List<MediaVariation> variations;

  /// The variations as an HTML srcset with width descriptors, narrowest first.
  String srcset;

  MediaFocalPoint? focalPoint;

  MediaCrop? crop;

  /// Formats negotiated on these addresses (Accept).
  List<String> formats;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediaImage &&
          other.contentId == contentId &&
          other.attribute == attribute &&
          other.alternativeText == alternativeText &&
          other.original == original &&
          _deepEquality.equals(other.variations, variations) &&
          other.srcset == srcset &&
          other.focalPoint == focalPoint &&
          other.crop == crop &&
          _deepEquality.equals(other.formats, formats);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (contentId.hashCode) +
      (attribute.hashCode) +
      (alternativeText.hashCode) +
      (original == null ? 0 : original!.hashCode) +
      (variations.hashCode) +
      (srcset.hashCode) +
      (focalPoint == null ? 0 : focalPoint!.hashCode) +
      (crop == null ? 0 : crop!.hashCode) +
      (formats.hashCode);

  @override
  String toString() =>
      'MediaImage[contentId=$contentId, attribute=$attribute, alternativeText=$alternativeText, original=$original, variations=$variations, srcset=$srcset, focalPoint=$focalPoint, crop=$crop, formats=$formats]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'contentId'] = this.contentId;
    json[r'attribute'] = this.attribute;
    json[r'alternativeText'] = this.alternativeText;
    if (this.original != null) {
      json[r'original'] = this.original;
    } else {
      json[r'original'] = null;
    }
    json[r'variations'] = this.variations;
    json[r'srcset'] = this.srcset;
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
    json[r'formats'] = this.formats;
    return json;
  }

  /// Returns a new [MediaImage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MediaImage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MediaImage[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MediaImage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MediaImage(
        contentId: mapValueOfType<int>(json, r'contentId')!,
        attribute: mapValueOfType<String>(json, r'attribute')!,
        alternativeText: mapValueOfType<String>(json, r'alternativeText')!,
        original: MediaVariation.fromJson(json[r'original']),
        variations: MediaVariation.listFromJson(json[r'variations']),
        srcset: mapValueOfType<String>(json, r'srcset')!,
        focalPoint: MediaFocalPoint.fromJson(json[r'focalPoint']),
        crop: MediaCrop.fromJson(json[r'crop']),
        formats: json[r'formats'] is Iterable
            ? (json[r'formats'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<MediaImage> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaImage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaImage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MediaImage> mapFromJson(dynamic json) {
    final map = <String, MediaImage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MediaImage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MediaImage-objects as value to a dart map
  static Map<String, List<MediaImage>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MediaImage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MediaImage.listFromJson(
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
    'alternativeText',
    'original',
    'variations',
    'srcset',
    'focalPoint',
    'crop',
    'formats',
  };
}
