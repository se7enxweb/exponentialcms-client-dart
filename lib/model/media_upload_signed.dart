//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaUploadSigned {
  /// Returns a new [MediaUploadSigned] instance.
  MediaUploadSigned({
    required this.upload,
    required this.url,
    required this.method,
    this.headers = const {},
    required this.maxBytes,
  });

  MediaUpload upload;

  /// Send the file as the body of a PUT to this address, without a key, before upload.expires.
  String url;

  MediaUploadSignedMethodEnum method;

  /// The headers to send with the file.
  Map<String, String> headers;

  /// The most bytes the address takes.
  int maxBytes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediaUploadSigned &&
          other.upload == upload &&
          other.url == url &&
          other.method == method &&
          _deepEquality.equals(other.headers, headers) &&
          other.maxBytes == maxBytes;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (upload.hashCode) +
      (url.hashCode) +
      (method.hashCode) +
      (headers.hashCode) +
      (maxBytes.hashCode);

  @override
  String toString() =>
      'MediaUploadSigned[upload=$upload, url=$url, method=$method, headers=$headers, maxBytes=$maxBytes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'upload'] = this.upload;
    json[r'url'] = this.url;
    json[r'method'] = this.method;
    json[r'headers'] = this.headers;
    json[r'maxBytes'] = this.maxBytes;
    return json;
  }

  /// Returns a new [MediaUploadSigned] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MediaUploadSigned? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MediaUploadSigned[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MediaUploadSigned[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MediaUploadSigned(
        upload: MediaUpload.fromJson(json[r'upload'])!,
        url: mapValueOfType<String>(json, r'url')!,
        method: MediaUploadSignedMethodEnum.fromJson(json[r'method'])!,
        headers: mapCastOfType<String, String>(json, r'headers')!,
        maxBytes: mapValueOfType<int>(json, r'maxBytes')!,
      );
    }
    return null;
  }

  static List<MediaUploadSigned> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaUploadSigned>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaUploadSigned.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MediaUploadSigned> mapFromJson(dynamic json) {
    final map = <String, MediaUploadSigned>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MediaUploadSigned.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MediaUploadSigned-objects as value to a dart map
  static Map<String, List<MediaUploadSigned>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MediaUploadSigned>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MediaUploadSigned.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'upload',
    'url',
    'method',
    'headers',
    'maxBytes',
  };
}

class MediaUploadSignedMethodEnum {
  /// Instantiate a new enum with the provided [value].
  const MediaUploadSignedMethodEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const PUT = MediaUploadSignedMethodEnum._(r'PUT');

  /// List of all possible values in this [enum][MediaUploadSignedMethodEnum].
  static const values = <MediaUploadSignedMethodEnum>[
    PUT,
  ];

  static MediaUploadSignedMethodEnum? fromJson(dynamic value) =>
      MediaUploadSignedMethodEnumTypeTransformer().decode(value);

  static List<MediaUploadSignedMethodEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaUploadSignedMethodEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaUploadSignedMethodEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [MediaUploadSignedMethodEnum] to String,
/// and [decode] dynamic data back to [MediaUploadSignedMethodEnum].
class MediaUploadSignedMethodEnumTypeTransformer {
  factory MediaUploadSignedMethodEnumTypeTransformer() =>
      _instance ??= const MediaUploadSignedMethodEnumTypeTransformer._();

  const MediaUploadSignedMethodEnumTypeTransformer._();

  String encode(MediaUploadSignedMethodEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a MediaUploadSignedMethodEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  MediaUploadSignedMethodEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'PUT':
          return MediaUploadSignedMethodEnum.PUT;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [MediaUploadSignedMethodEnumTypeTransformer] instance.
  static MediaUploadSignedMethodEnumTypeTransformer? _instance;
}
