//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SeoSitemap {
  /// Returns a new [SeoSitemap] instance.
  SeoSitemap({
    required this.subtree,
    required this.total,
    required this.offset,
    required this.limit,
    this.entries = const [],
  });

  int subtree;

  int total;

  int offset;

  int limit;

  List<SeoSitemapEntry> entries;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeoSitemap &&
          other.subtree == subtree &&
          other.total == total &&
          other.offset == offset &&
          other.limit == limit &&
          _deepEquality.equals(other.entries, entries);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (subtree.hashCode) +
      (total.hashCode) +
      (offset.hashCode) +
      (limit.hashCode) +
      (entries.hashCode);

  @override
  String toString() =>
      'SeoSitemap[subtree=$subtree, total=$total, offset=$offset, limit=$limit, entries=$entries]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'subtree'] = this.subtree;
    json[r'total'] = this.total;
    json[r'offset'] = this.offset;
    json[r'limit'] = this.limit;
    json[r'entries'] = this.entries;
    return json;
  }

  /// Returns a new [SeoSitemap] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SeoSitemap? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SeoSitemap[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SeoSitemap[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SeoSitemap(
        subtree: mapValueOfType<int>(json, r'subtree')!,
        total: mapValueOfType<int>(json, r'total')!,
        offset: mapValueOfType<int>(json, r'offset')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        entries: SeoSitemapEntry.listFromJson(json[r'entries']),
      );
    }
    return null;
  }

  static List<SeoSitemap> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SeoSitemap>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SeoSitemap.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SeoSitemap> mapFromJson(dynamic json) {
    final map = <String, SeoSitemap>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SeoSitemap.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SeoSitemap-objects as value to a dart map
  static Map<String, List<SeoSitemap>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SeoSitemap>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SeoSitemap.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'subtree',
    'total',
    'offset',
    'limit',
    'entries',
  };
}
