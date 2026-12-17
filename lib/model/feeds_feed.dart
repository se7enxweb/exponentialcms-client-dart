//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class FeedsFeed {
  /// Returns a new [FeedsFeed] instance.
  FeedsFeed({
    required this.name,
    required this.title,
    required this.description,
    required this.format,
    required this.url,
  });

  /// The access URL part: rss/feed/`<name>`.
  String name;

  String title;

  String description;

  /// The format of the public address: 1.0, 2.0, ATOM, ITUNES or OPML.
  String format;

  /// The public address of the feed in its own format.
  String url;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FeedsFeed &&
          other.name == name &&
          other.title == title &&
          other.description == description &&
          other.format == format &&
          other.url == url;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) +
      (title.hashCode) +
      (description.hashCode) +
      (format.hashCode) +
      (url.hashCode);

  @override
  String toString() =>
      'FeedsFeed[name=$name, title=$title, description=$description, format=$format, url=$url]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    json[r'title'] = this.title;
    json[r'description'] = this.description;
    json[r'format'] = this.format;
    json[r'url'] = this.url;
    return json;
  }

  /// Returns a new [FeedsFeed] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static FeedsFeed? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "FeedsFeed[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "FeedsFeed[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return FeedsFeed(
        name: mapValueOfType<String>(json, r'name')!,
        title: mapValueOfType<String>(json, r'title')!,
        description: mapValueOfType<String>(json, r'description')!,
        format: mapValueOfType<String>(json, r'format')!,
        url: mapValueOfType<String>(json, r'url')!,
      );
    }
    return null;
  }

  static List<FeedsFeed> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <FeedsFeed>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FeedsFeed.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, FeedsFeed> mapFromJson(dynamic json) {
    final map = <String, FeedsFeed>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = FeedsFeed.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of FeedsFeed-objects as value to a dart map
  static Map<String, List<FeedsFeed>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<FeedsFeed>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = FeedsFeed.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'title',
    'description',
    'format',
    'url',
  };
}
