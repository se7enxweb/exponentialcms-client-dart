//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MediaUpload {
  /// Returns a new [MediaUpload] instance.
  MediaUpload({
    required this.uploadId,
    required this.state,
    required this.contentId,
    required this.version,
    required this.attribute,
    required this.language,
    required this.name,
    required this.type,
    required this.size,
    required this.bytes,
    required this.sha256,
    required this.reason,
    required this.expires,
  });

  String uploadId;

  MediaUploadStateEnum state;

  int contentId;

  int version;

  String attribute;

  String language;

  /// The file name, without a path.
  String name;

  /// The MIME type the client named.
  String type;

  /// The most bytes the upload was signed for.
  int size;

  /// The bytes received; null before.
  int? bytes;

  String? sha256;

  /// Why the file was refused (UploadCheckList[], MaxUploadSize).
  String? reason;

  String expires;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MediaUpload &&
          other.uploadId == uploadId &&
          other.state == state &&
          other.contentId == contentId &&
          other.version == version &&
          other.attribute == attribute &&
          other.language == language &&
          other.name == name &&
          other.type == type &&
          other.size == size &&
          other.bytes == bytes &&
          other.sha256 == sha256 &&
          other.reason == reason &&
          other.expires == expires;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (uploadId.hashCode) +
      (state.hashCode) +
      (contentId.hashCode) +
      (version.hashCode) +
      (attribute.hashCode) +
      (language.hashCode) +
      (name.hashCode) +
      (type.hashCode) +
      (size.hashCode) +
      (bytes == null ? 0 : bytes!.hashCode) +
      (sha256 == null ? 0 : sha256!.hashCode) +
      (reason == null ? 0 : reason!.hashCode) +
      (expires.hashCode);

  @override
  String toString() =>
      'MediaUpload[uploadId=$uploadId, state=$state, contentId=$contentId, version=$version, attribute=$attribute, language=$language, name=$name, type=$type, size=$size, bytes=$bytes, sha256=$sha256, reason=$reason, expires=$expires]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'uploadId'] = this.uploadId;
    json[r'state'] = this.state;
    json[r'contentId'] = this.contentId;
    json[r'version'] = this.version;
    json[r'attribute'] = this.attribute;
    json[r'language'] = this.language;
    json[r'name'] = this.name;
    json[r'type'] = this.type;
    json[r'size'] = this.size;
    if (this.bytes != null) {
      json[r'bytes'] = this.bytes;
    } else {
      json[r'bytes'] = null;
    }
    if (this.sha256 != null) {
      json[r'sha256'] = this.sha256;
    } else {
      json[r'sha256'] = null;
    }
    if (this.reason != null) {
      json[r'reason'] = this.reason;
    } else {
      json[r'reason'] = null;
    }
    json[r'expires'] = this.expires;
    return json;
  }

  /// Returns a new [MediaUpload] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MediaUpload? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MediaUpload[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MediaUpload[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MediaUpload(
        uploadId: mapValueOfType<String>(json, r'uploadId')!,
        state: MediaUploadStateEnum.fromJson(json[r'state'])!,
        contentId: mapValueOfType<int>(json, r'contentId')!,
        version: mapValueOfType<int>(json, r'version')!,
        attribute: mapValueOfType<String>(json, r'attribute')!,
        language: mapValueOfType<String>(json, r'language')!,
        name: mapValueOfType<String>(json, r'name')!,
        type: mapValueOfType<String>(json, r'type')!,
        size: mapValueOfType<int>(json, r'size')!,
        bytes: mapValueOfType<int>(json, r'bytes'),
        sha256: mapValueOfType<String>(json, r'sha256'),
        reason: mapValueOfType<String>(json, r'reason'),
        expires: mapValueOfType<String>(json, r'expires')!,
      );
    }
    return null;
  }

  static List<MediaUpload> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaUpload>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaUpload.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MediaUpload> mapFromJson(dynamic json) {
    final map = <String, MediaUpload>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MediaUpload.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MediaUpload-objects as value to a dart map
  static Map<String, List<MediaUpload>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MediaUpload>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MediaUpload.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'uploadId',
    'state',
    'contentId',
    'version',
    'attribute',
    'language',
    'name',
    'type',
    'size',
    'bytes',
    'sha256',
    'reason',
    'expires',
  };
}

class MediaUploadStateEnum {
  /// Instantiate a new enum with the provided [value].
  const MediaUploadStateEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const signed = MediaUploadStateEnum._(r'signed');
  static const received = MediaUploadStateEnum._(r'received');
  static const refused = MediaUploadStateEnum._(r'refused');
  static const committed = MediaUploadStateEnum._(r'committed');

  /// List of all possible values in this [enum][MediaUploadStateEnum].
  static const values = <MediaUploadStateEnum>[
    signed,
    received,
    refused,
    committed,
  ];

  static MediaUploadStateEnum? fromJson(dynamic value) =>
      MediaUploadStateEnumTypeTransformer().decode(value);

  static List<MediaUploadStateEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MediaUploadStateEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MediaUploadStateEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [MediaUploadStateEnum] to String,
/// and [decode] dynamic data back to [MediaUploadStateEnum].
class MediaUploadStateEnumTypeTransformer {
  factory MediaUploadStateEnumTypeTransformer() =>
      _instance ??= const MediaUploadStateEnumTypeTransformer._();

  const MediaUploadStateEnumTypeTransformer._();

  String encode(MediaUploadStateEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a MediaUploadStateEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  MediaUploadStateEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'signed':
          return MediaUploadStateEnum.signed;
        case r'received':
          return MediaUploadStateEnum.received;
        case r'refused':
          return MediaUploadStateEnum.refused;
        case r'committed':
          return MediaUploadStateEnum.committed;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [MediaUploadStateEnumTypeTransformer] instance.
  static MediaUploadStateEnumTypeTransformer? _instance;
}
