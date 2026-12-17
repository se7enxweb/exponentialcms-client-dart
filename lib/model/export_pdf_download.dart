//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ExportPdfDownload {
  /// Returns a new [ExportPdfDownload] instance.
  ExportPdfDownload({
    required this.url,
    required this.expires,
    required this.name,
    required this.bytes,
    required this.sha256,
  });

  /// The PDF, without signing in, until expires: a capability, do not share it.
  String url;

  /// ISO 8601.
  String expires;

  String name;

  int bytes;

  String sha256;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExportPdfDownload &&
          other.url == url &&
          other.expires == expires &&
          other.name == name &&
          other.bytes == bytes &&
          other.sha256 == sha256;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (url.hashCode) +
      (expires.hashCode) +
      (name.hashCode) +
      (bytes.hashCode) +
      (sha256.hashCode);

  @override
  String toString() =>
      'ExportPdfDownload[url=$url, expires=$expires, name=$name, bytes=$bytes, sha256=$sha256]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'url'] = this.url;
    json[r'expires'] = this.expires;
    json[r'name'] = this.name;
    json[r'bytes'] = this.bytes;
    json[r'sha256'] = this.sha256;
    return json;
  }

  /// Returns a new [ExportPdfDownload] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ExportPdfDownload? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ExportPdfDownload[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ExportPdfDownload[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ExportPdfDownload(
        url: mapValueOfType<String>(json, r'url')!,
        expires: mapValueOfType<String>(json, r'expires')!,
        name: mapValueOfType<String>(json, r'name')!,
        bytes: mapValueOfType<int>(json, r'bytes')!,
        sha256: mapValueOfType<String>(json, r'sha256')!,
      );
    }
    return null;
  }

  static List<ExportPdfDownload> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ExportPdfDownload>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExportPdfDownload.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ExportPdfDownload> mapFromJson(dynamic json) {
    final map = <String, ExportPdfDownload>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ExportPdfDownload.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ExportPdfDownload-objects as value to a dart map
  static Map<String, List<ExportPdfDownload>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ExportPdfDownload>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ExportPdfDownload.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'url',
    'expires',
    'name',
    'bytes',
    'sha256',
  };
}
