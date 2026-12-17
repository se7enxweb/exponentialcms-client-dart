//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchHit {
  /// Returns a new [SearchHit] instance.
  SearchHit({
    required this.nodeId,
    required this.contentId,
    required this.remoteId,
    required this.name,
    required this.classIdentifier,
    required this.sectionId,
    required this.urlAlias,
    required this.published,
    required this.modified,
    required this.highlight,
    required this.snippet,
  });

  int nodeId;

  int contentId;

  String remoteId;

  String name;

  String classIdentifier;

  int sectionId;

  /// The URL alias of the location, without a leading slash.
  String urlAlias;

  /// ISO 8601.
  String published;

  /// ISO 8601.
  String modified;

  /// The name as HTML: escaped, the words searched for in `<mark>`.
  String highlight;

  /// A passage of a text field as HTML (escaped, the words in `<mark>`); null when no text field holds them.
  String? snippet;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchHit &&
          other.nodeId == nodeId &&
          other.contentId == contentId &&
          other.remoteId == remoteId &&
          other.name == name &&
          other.classIdentifier == classIdentifier &&
          other.sectionId == sectionId &&
          other.urlAlias == urlAlias &&
          other.published == published &&
          other.modified == modified &&
          other.highlight == highlight &&
          other.snippet == snippet;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (contentId.hashCode) +
      (remoteId.hashCode) +
      (name.hashCode) +
      (classIdentifier.hashCode) +
      (sectionId.hashCode) +
      (urlAlias.hashCode) +
      (published.hashCode) +
      (modified.hashCode) +
      (highlight.hashCode) +
      (snippet == null ? 0 : snippet!.hashCode);

  @override
  String toString() =>
      'SearchHit[nodeId=$nodeId, contentId=$contentId, remoteId=$remoteId, name=$name, classIdentifier=$classIdentifier, sectionId=$sectionId, urlAlias=$urlAlias, published=$published, modified=$modified, highlight=$highlight, snippet=$snippet]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'contentId'] = this.contentId;
    json[r'remoteId'] = this.remoteId;
    json[r'name'] = this.name;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'sectionId'] = this.sectionId;
    json[r'urlAlias'] = this.urlAlias;
    json[r'published'] = this.published;
    json[r'modified'] = this.modified;
    json[r'highlight'] = this.highlight;
    if (this.snippet != null) {
      json[r'snippet'] = this.snippet;
    } else {
      json[r'snippet'] = null;
    }
    return json;
  }

  /// Returns a new [SearchHit] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchHit? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchHit[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchHit[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchHit(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        contentId: mapValueOfType<int>(json, r'contentId')!,
        remoteId: mapValueOfType<String>(json, r'remoteId')!,
        name: mapValueOfType<String>(json, r'name')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        sectionId: mapValueOfType<int>(json, r'sectionId')!,
        urlAlias: mapValueOfType<String>(json, r'urlAlias')!,
        published: mapValueOfType<String>(json, r'published')!,
        modified: mapValueOfType<String>(json, r'modified')!,
        highlight: mapValueOfType<String>(json, r'highlight')!,
        snippet: mapValueOfType<String>(json, r'snippet'),
      );
    }
    return null;
  }

  static List<SearchHit> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchHit>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchHit.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchHit> mapFromJson(dynamic json) {
    final map = <String, SearchHit>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchHit.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchHit-objects as value to a dart map
  static Map<String, List<SearchHit>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchHit>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchHit.listFromJson(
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
    'remoteId',
    'name',
    'classIdentifier',
    'sectionId',
    'urlAlias',
    'published',
    'modified',
    'highlight',
    'snippet',
  };
}
