//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class FeedsItem {
  /// Returns a new [FeedsItem] instance.
  FeedsItem({
    required this.id,
    required this.url,
    required this.title,
    required this.contentHtml,
    required this.summary,
    required this.datePublished,
    required this.dateModified,
    this.authors = const [],
  });

  String id;

  String? url;

  String title;

  /// The item's text as the feed carries it.
  String contentHtml;

  String? summary;

  String? datePublished;

  String? dateModified;

  List<FeedsAuthor> authors;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FeedsItem &&
          other.id == id &&
          other.url == url &&
          other.title == title &&
          other.contentHtml == contentHtml &&
          other.summary == summary &&
          other.datePublished == datePublished &&
          other.dateModified == dateModified &&
          _deepEquality.equals(other.authors, authors);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (url == null ? 0 : url!.hashCode) +
      (title.hashCode) +
      (contentHtml.hashCode) +
      (summary == null ? 0 : summary!.hashCode) +
      (datePublished == null ? 0 : datePublished!.hashCode) +
      (dateModified == null ? 0 : dateModified!.hashCode) +
      (authors.hashCode);

  @override
  String toString() =>
      'FeedsItem[id=$id, url=$url, title=$title, contentHtml=$contentHtml, summary=$summary, datePublished=$datePublished, dateModified=$dateModified, authors=$authors]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    if (this.url != null) {
      json[r'url'] = this.url;
    } else {
      json[r'url'] = null;
    }
    json[r'title'] = this.title;
    json[r'content_html'] = this.contentHtml;
    if (this.summary != null) {
      json[r'summary'] = this.summary;
    } else {
      json[r'summary'] = null;
    }
    if (this.datePublished != null) {
      json[r'date_published'] = this.datePublished;
    } else {
      json[r'date_published'] = null;
    }
    if (this.dateModified != null) {
      json[r'date_modified'] = this.dateModified;
    } else {
      json[r'date_modified'] = null;
    }
    json[r'authors'] = this.authors;
    return json;
  }

  /// Returns a new [FeedsItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static FeedsItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "FeedsItem[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "FeedsItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return FeedsItem(
        id: mapValueOfType<String>(json, r'id')!,
        url: mapValueOfType<String>(json, r'url'),
        title: mapValueOfType<String>(json, r'title')!,
        contentHtml: mapValueOfType<String>(json, r'content_html')!,
        summary: mapValueOfType<String>(json, r'summary'),
        datePublished: mapValueOfType<String>(json, r'date_published'),
        dateModified: mapValueOfType<String>(json, r'date_modified'),
        authors: FeedsAuthor.listFromJson(json[r'authors']),
      );
    }
    return null;
  }

  static List<FeedsItem> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <FeedsItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FeedsItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, FeedsItem> mapFromJson(dynamic json) {
    final map = <String, FeedsItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = FeedsItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of FeedsItem-objects as value to a dart map
  static Map<String, List<FeedsItem>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<FeedsItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = FeedsItem.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'url',
    'title',
    'content_html',
    'summary',
    'date_published',
    'date_modified',
    'authors',
  };
}
