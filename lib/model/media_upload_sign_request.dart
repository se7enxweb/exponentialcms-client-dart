//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaUploadSignRequest {
  /// Returns a new [MediaUploadSignRequest] instance.
  MediaUploadSignRequest({
    required this.contentId,
    required this.version,
    required this.attribute,
    this.language,
    required this.name,
    this.type,
    required this.size,
  });

  /// Minimum value: 1
  int contentId;

  /// A draft of the requester (editorialDraftsCreate).
  ///
  /// Minimum value: 1
  int version;

  /// An image, file or media field.
  String attribute;

  /// Default: the draft's initial language.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? language;

  /// The file name (no path is kept).
  String name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? type;

  /// The size of the file in bytes: the address takes no more.
  ///
  /// Minimum value: 1
  int size;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediaUploadSignRequest &&
          other.contentId == contentId &&
          other.version == version &&
          other.attribute == attribute &&
          other.language == language &&
          other.name == name &&
          other.type == type &&
          other.size == size;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (contentId.hashCode) +
      (version.hashCode) +
      (attribute.hashCode) +
      (language == null ? 0 : language!.hashCode) +
      (name.hashCode) +
      (type == null ? 0 : type!.hashCode) +
      (size.hashCode);

  @override
  String toString() =>
      'MediaUploadSignRequest[contentId=$contentId, version=$version, attribute=$attribute, language=$language, name=$name, type=$type, size=$size]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'contentId'] = this.contentId;
    json[r'version'] = this.version;
    json[r'attribute'] = this.attribute;
    if (this.language != null) {
      json[r'language'] = this.language;
    } else {
      json[r'language'] = null;
    }
    json[r'name'] = this.name;
    if (this.type != null) {
      json[r'type'] = this.type;
    } else {
      json[r'type'] = null;
    }
    json[r'size'] = this.size;
    return json;
  }

  /// Returns a new [MediaUploadSignRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MediaUploadSignRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MediaUploadSignRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MediaUploadSignRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MediaUploadSignRequest(
        contentId: mapValueOfType<int>(json, r'contentId')!,
        version: mapValueOfType<int>(json, r'version')!,
        attribute: mapValueOfType<String>(json, r'attribute')!,
        language: mapValueOfType<String>(json, r'language'),
        name: mapValueOfType<String>(json, r'name')!,
        type: mapValueOfType<String>(json, r'type'),
        size: mapValueOfType<int>(json, r'size')!,
      );
    }
    return null;
  }

  static List<MediaUploadSignRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaUploadSignRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaUploadSignRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MediaUploadSignRequest> mapFromJson(dynamic json) {
    final map = <String, MediaUploadSignRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MediaUploadSignRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MediaUploadSignRequest-objects as value to a dart map
  static Map<String, List<MediaUploadSignRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MediaUploadSignRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MediaUploadSignRequest.listFromJson(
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
    'version',
    'attribute',
    'name',
    'size',
  };
}
