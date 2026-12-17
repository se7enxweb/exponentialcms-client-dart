//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchPageLink {
  /// Returns a new [SearchPageLink] instance.
  SearchPageLink({
    required this.type,
    required this.label,
    required this.query,
  });

  /// class, section, subtree, language, mode, ... (a chip), or spellcheck.
  String type;

  String label;

  /// The view parameters of the search it links to, e.g. /(text)/easter.
  String query;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchPageLink &&
          other.type == type &&
          other.label == label &&
          other.query == query;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (type.hashCode) + (label.hashCode) + (query.hashCode);

  @override
  String toString() => 'SearchPageLink[type=$type, label=$label, query=$query]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'type'] = this.type;
    json[r'label'] = this.label;
    json[r'query'] = this.query;
    return json;
  }

  /// Returns a new [SearchPageLink] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchPageLink? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchPageLink[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchPageLink[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchPageLink(
        type: mapValueOfType<String>(json, r'type')!,
        label: mapValueOfType<String>(json, r'label')!,
        query: mapValueOfType<String>(json, r'query')!,
      );
    }
    return null;
  }

  static List<SearchPageLink> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchPageLink>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchPageLink.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchPageLink> mapFromJson(dynamic json) {
    final map = <String, SearchPageLink>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchPageLink.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchPageLink-objects as value to a dart map
  static Map<String, List<SearchPageLink>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchPageLink>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchPageLink.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'type',
    'label',
    'query',
  };
}
