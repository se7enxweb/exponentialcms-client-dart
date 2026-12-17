//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SeoSitemapEntry {
  /// Returns a new [SeoSitemapEntry] instance.
  SeoSitemapEntry({
    required this.nodeId,
    required this.contentId,
    required this.path,
    required this.classIdentifier,
    required this.modified,
    required this.depth,
  });

  int nodeId;

  int contentId;

  String path;

  String classIdentifier;

  /// ISO 8601 (lastmod).
  String modified;

  int depth;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeoSitemapEntry &&
          other.nodeId == nodeId &&
          other.contentId == contentId &&
          other.path == path &&
          other.classIdentifier == classIdentifier &&
          other.modified == modified &&
          other.depth == depth;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (contentId.hashCode) +
      (path.hashCode) +
      (classIdentifier.hashCode) +
      (modified.hashCode) +
      (depth.hashCode);

  @override
  String toString() =>
      'SeoSitemapEntry[nodeId=$nodeId, contentId=$contentId, path=$path, classIdentifier=$classIdentifier, modified=$modified, depth=$depth]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'contentId'] = this.contentId;
    json[r'path'] = this.path;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'modified'] = this.modified;
    json[r'depth'] = this.depth;
    return json;
  }

  /// Returns a new [SeoSitemapEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SeoSitemapEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SeoSitemapEntry[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SeoSitemapEntry[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SeoSitemapEntry(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        contentId: mapValueOfType<int>(json, r'contentId')!,
        path: mapValueOfType<String>(json, r'path')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        modified: mapValueOfType<String>(json, r'modified')!,
        depth: mapValueOfType<int>(json, r'depth')!,
      );
    }
    return null;
  }

  static List<SeoSitemapEntry> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SeoSitemapEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SeoSitemapEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SeoSitemapEntry> mapFromJson(dynamic json) {
    final map = <String, SeoSitemapEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SeoSitemapEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SeoSitemapEntry-objects as value to a dart map
  static Map<String, List<SeoSitemapEntry>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SeoSitemapEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SeoSitemapEntry.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'nodeId',
    'contentId',
    'path',
    'classIdentifier',
    'modified',
    'depth',
  };
}
