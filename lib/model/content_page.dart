//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentPage {
  /// Returns a new [ContentPage] instance.
  ContentPage({
    this.items = const [],
    required this.total,
    required this.limit,
    required this.offset,
    required this.nextCursor,
    required this.links,
  });

  List<Content> items;

  int total;

  int limit;

  int offset;

  /// Pass as cursor for the next page; null on the last.
  String? nextCursor;

  PageLinks links;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentPage &&
          _deepEquality.equals(other.items, items) &&
          other.total == total &&
          other.limit == limit &&
          other.offset == offset &&
          other.nextCursor == nextCursor &&
          other.links == links;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (items.hashCode) +
      (total.hashCode) +
      (limit.hashCode) +
      (offset.hashCode) +
      (nextCursor == null ? 0 : nextCursor!.hashCode) +
      (links.hashCode);

  @override
  String toString() =>
      'ContentPage[items=$items, total=$total, limit=$limit, offset=$offset, nextCursor=$nextCursor, links=$links]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'items'] = this.items;
    json[r'total'] = this.total;
    json[r'limit'] = this.limit;
    json[r'offset'] = this.offset;
    if (this.nextCursor != null) {
      json[r'nextCursor'] = this.nextCursor;
    } else {
      json[r'nextCursor'] = null;
    }
    json[r'links'] = this.links;
    return json;
  }

  /// Returns a new [ContentPage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentPage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentPage[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentPage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentPage(
        items: Content.listFromJson(json[r'items']),
        total: mapValueOfType<int>(json, r'total')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        offset: mapValueOfType<int>(json, r'offset')!,
        nextCursor: mapValueOfType<String>(json, r'nextCursor'),
        links: PageLinks.fromJson(json[r'links'])!,
      );
    }
    return null;
  }

  static List<ContentPage> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentPage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentPage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentPage> mapFromJson(dynamic json) {
    final map = <String, ContentPage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentPage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentPage-objects as value to a dart map
  static Map<String, List<ContentPage>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentPage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentPage.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'items',
    'total',
    'limit',
    'offset',
    'nextCursor',
    'links',
  };
}
