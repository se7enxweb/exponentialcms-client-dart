//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class Metadata {
  /// Returns a new [Metadata] instance.
  Metadata({
    required this.title,
    required this.description,
    this.keywords = const [],
    required this.priority,
    required this.change,
    required this.sitemapUse,
    required this.canonicalUrl,
  });

  String? title;

  String? description;

  List<String> keywords;

  String? priority;

  String? change;

  bool? sitemapUse;

  String? canonicalUrl;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Metadata &&
          other.title == title &&
          other.description == description &&
          _deepEquality.equals(other.keywords, keywords) &&
          other.priority == priority &&
          other.change == change &&
          other.sitemapUse == sitemapUse &&
          other.canonicalUrl == canonicalUrl;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (title == null ? 0 : title!.hashCode) +
      (description == null ? 0 : description!.hashCode) +
      (keywords.hashCode) +
      (priority == null ? 0 : priority!.hashCode) +
      (change == null ? 0 : change!.hashCode) +
      (sitemapUse == null ? 0 : sitemapUse!.hashCode) +
      (canonicalUrl == null ? 0 : canonicalUrl!.hashCode);

  @override
  String toString() =>
      'Metadata[title=$title, description=$description, keywords=$keywords, priority=$priority, change=$change, sitemapUse=$sitemapUse, canonicalUrl=$canonicalUrl]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    json[r'keywords'] = this.keywords;
    if (this.priority != null) {
      json[r'priority'] = this.priority;
    } else {
      json[r'priority'] = null;
    }
    if (this.change != null) {
      json[r'change'] = this.change;
    } else {
      json[r'change'] = null;
    }
    if (this.sitemapUse != null) {
      json[r'sitemapUse'] = this.sitemapUse;
    } else {
      json[r'sitemapUse'] = null;
    }
    if (this.canonicalUrl != null) {
      json[r'canonicalUrl'] = this.canonicalUrl;
    } else {
      json[r'canonicalUrl'] = null;
    }
    return json;
  }

  /// Returns a new [Metadata] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Metadata? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "Metadata[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "Metadata[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Metadata(
        title: mapValueOfType<String>(json, r'title'),
        description: mapValueOfType<String>(json, r'description'),
        keywords: json[r'keywords'] is Iterable
            ? (json[r'keywords'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        priority: mapValueOfType<String>(json, r'priority'),
        change: mapValueOfType<String>(json, r'change'),
        sitemapUse: mapValueOfType<bool>(json, r'sitemapUse'),
        canonicalUrl: mapValueOfType<String>(json, r'canonicalUrl'),
      );
    }
    return null;
  }

  static List<Metadata> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <Metadata>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Metadata.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Metadata> mapFromJson(dynamic json) {
    final map = <String, Metadata>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Metadata.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Metadata-objects as value to a dart map
  static Map<String, List<Metadata>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<Metadata>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Metadata.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'title',
    'description',
    'keywords',
    'priority',
    'change',
    'sitemapUse',
    'canonicalUrl',
  };
}
