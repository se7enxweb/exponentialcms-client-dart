//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class BinaryFile {
  /// Returns a new [BinaryFile] instance.
  BinaryFile({
    required this.fileName,
    required this.mimeType,
    required this.size,
    required this.url,
    required this.storedName,
    required this.path,
  });

  String? fileName;

  String? mimeType;

  int? size;

  String? url;

  /// The name of the file in the storage.
  String? storedName;

  /// The file in the storage, as a design links it (/var/site/storage/original/image/`<name>`).
  String? path;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BinaryFile &&
          other.fileName == fileName &&
          other.mimeType == mimeType &&
          other.size == size &&
          other.url == url &&
          other.storedName == storedName &&
          other.path == path;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (fileName == null ? 0 : fileName!.hashCode) +
      (mimeType == null ? 0 : mimeType!.hashCode) +
      (size == null ? 0 : size!.hashCode) +
      (url == null ? 0 : url!.hashCode) +
      (storedName == null ? 0 : storedName!.hashCode) +
      (path == null ? 0 : path!.hashCode);

  @override
  String toString() =>
      'BinaryFile[fileName=$fileName, mimeType=$mimeType, size=$size, url=$url, storedName=$storedName, path=$path]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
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
    if (this.url != null) {
      json[r'url'] = this.url;
    } else {
      json[r'url'] = null;
    }
    if (this.storedName != null) {
      json[r'storedName'] = this.storedName;
    } else {
      json[r'storedName'] = null;
    }
    if (this.path != null) {
      json[r'path'] = this.path;
    } else {
      json[r'path'] = null;
    }
    return json;
  }

  /// Returns a new [BinaryFile] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BinaryFile? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "BinaryFile[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "BinaryFile[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BinaryFile(
        fileName: mapValueOfType<String>(json, r'fileName'),
        mimeType: mapValueOfType<String>(json, r'mimeType'),
        size: mapValueOfType<int>(json, r'size'),
        url: mapValueOfType<String>(json, r'url'),
        storedName: mapValueOfType<String>(json, r'storedName'),
        path: mapValueOfType<String>(json, r'path'),
      );
    }
    return null;
  }

  static List<BinaryFile> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BinaryFile>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BinaryFile.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BinaryFile> mapFromJson(dynamic json) {
    final map = <String, BinaryFile>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BinaryFile.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BinaryFile-objects as value to a dart map
  static Map<String, List<BinaryFile>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<BinaryFile>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BinaryFile.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'fileName',
    'mimeType',
    'size',
    'url',
    'storedName',
    'path',
  };
}
