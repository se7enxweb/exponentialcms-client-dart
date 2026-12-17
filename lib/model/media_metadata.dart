//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaMetadata {
  /// Returns a new [MediaMetadata] instance.
  MediaMetadata({
    required this.contentId,
    required this.attribute,
    required this.datatype,
    required this.fileName,
    required this.mimeType,
    required this.size,
    required this.width,
    required this.height,
    required this.pageCount,
    this.exif = const [],
  });

  int contentId;

  String attribute;

  String datatype;

  String? fileName;

  String? mimeType;

  /// Bytes.
  int? size;

  int? width;

  int? height;

  /// Pages of a PDF; null otherwise or when unknown.
  int? pageCount;

  /// A fixed subset of EXIF (camera, exposure, date); never a position or serial number.
  List<MediaExifEntry> exif;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediaMetadata &&
          other.contentId == contentId &&
          other.attribute == attribute &&
          other.datatype == datatype &&
          other.fileName == fileName &&
          other.mimeType == mimeType &&
          other.size == size &&
          other.width == width &&
          other.height == height &&
          other.pageCount == pageCount &&
          _deepEquality.equals(other.exif, exif);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (contentId.hashCode) +
      (attribute.hashCode) +
      (datatype.hashCode) +
      (fileName == null ? 0 : fileName!.hashCode) +
      (mimeType == null ? 0 : mimeType!.hashCode) +
      (size == null ? 0 : size!.hashCode) +
      (width == null ? 0 : width!.hashCode) +
      (height == null ? 0 : height!.hashCode) +
      (pageCount == null ? 0 : pageCount!.hashCode) +
      (exif.hashCode);

  @override
  String toString() =>
      'MediaMetadata[contentId=$contentId, attribute=$attribute, datatype=$datatype, fileName=$fileName, mimeType=$mimeType, size=$size, width=$width, height=$height, pageCount=$pageCount, exif=$exif]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'contentId'] = this.contentId;
    json[r'attribute'] = this.attribute;
    json[r'datatype'] = this.datatype;
    if (this.fileName != null) {
      json[r'fileName'] = this.fileName;
    } else {
      json[r'fileName'] = null;
    }
    if (this.mimeType != null) {
      json[r'mimeType'] = this.mimeType;
    } else {
      json[r'mimeType'] = null;
    }
    if (this.size != null) {
      json[r'size'] = this.size;
    } else {
      json[r'size'] = null;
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
    if (this.pageCount != null) {
      json[r'pageCount'] = this.pageCount;
    } else {
      json[r'pageCount'] = null;
    }
    json[r'exif'] = this.exif;
    return json;
  }

  /// Returns a new [MediaMetadata] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MediaMetadata? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MediaMetadata[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MediaMetadata[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MediaMetadata(
        contentId: mapValueOfType<int>(json, r'contentId')!,
        attribute: mapValueOfType<String>(json, r'attribute')!,
        datatype: mapValueOfType<String>(json, r'datatype')!,
        fileName: mapValueOfType<String>(json, r'fileName'),
        mimeType: mapValueOfType<String>(json, r'mimeType'),
        size: mapValueOfType<int>(json, r'size'),
        width: mapValueOfType<int>(json, r'width'),
        height: mapValueOfType<int>(json, r'height'),
        pageCount: mapValueOfType<int>(json, r'pageCount'),
        exif: MediaExifEntry.listFromJson(json[r'exif']),
      );
    }
    return null;
  }

  static List<MediaMetadata> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaMetadata>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaMetadata.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MediaMetadata> mapFromJson(dynamic json) {
    final map = <String, MediaMetadata>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MediaMetadata.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MediaMetadata-objects as value to a dart map
  static Map<String, List<MediaMetadata>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MediaMetadata>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MediaMetadata.listFromJson(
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
    'datatype',
    'fileName',
    'mimeType',
    'size',
    'width',
    'height',
    'pageCount',
    'exif',
  };
}
