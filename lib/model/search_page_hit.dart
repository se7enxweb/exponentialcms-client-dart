//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchPageHit {
  /// Returns a new [SearchPageHit] instance.
  SearchPageHit({
    required this.nodeId,
    required this.contentId,
    required this.name,
    required this.classIdentifier,
    required this.className,
    required this.urlAlias,
    required this.published,
    required this.exposed,
  });

  int nodeId;

  int contentId;

  String name;

  String classIdentifier;

  String className;

  /// The URL alias of the location, without a leading slash.
  String urlAlias;

  /// ISO 8601.
  String published;

  /// The content API serves the class to the requester (its fields can be read there).
  bool exposed;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchPageHit &&
          other.nodeId == nodeId &&
          other.contentId == contentId &&
          other.name == name &&
          other.classIdentifier == classIdentifier &&
          other.className == className &&
          other.urlAlias == urlAlias &&
          other.published == published &&
          other.exposed == exposed;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (contentId.hashCode) +
      (name.hashCode) +
      (classIdentifier.hashCode) +
      (className.hashCode) +
      (urlAlias.hashCode) +
      (published.hashCode) +
      (exposed.hashCode);

  @override
  String toString() =>
      'SearchPageHit[nodeId=$nodeId, contentId=$contentId, name=$name, classIdentifier=$classIdentifier, className=$className, urlAlias=$urlAlias, published=$published, exposed=$exposed]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'contentId'] = this.contentId;
    json[r'name'] = this.name;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'className'] = this.className;
    json[r'urlAlias'] = this.urlAlias;
    json[r'published'] = this.published;
    json[r'exposed'] = this.exposed;
    return json;
  }

  /// Returns a new [SearchPageHit] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchPageHit? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchPageHit[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchPageHit[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchPageHit(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        contentId: mapValueOfType<int>(json, r'contentId')!,
        name: mapValueOfType<String>(json, r'name')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        className: mapValueOfType<String>(json, r'className')!,
        urlAlias: mapValueOfType<String>(json, r'urlAlias')!,
        published: mapValueOfType<String>(json, r'published')!,
        exposed: mapValueOfType<bool>(json, r'exposed')!,
      );
    }
    return null;
  }

  static List<SearchPageHit> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchPageHit>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchPageHit.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchPageHit> mapFromJson(dynamic json) {
    final map = <String, SearchPageHit>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchPageHit.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchPageHit-objects as value to a dart map
  static Map<String, List<SearchPageHit>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchPageHit>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchPageHit.listFromJson(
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
    'name',
    'classIdentifier',
    'className',
    'urlAlias',
    'published',
    'exposed',
  };
}
