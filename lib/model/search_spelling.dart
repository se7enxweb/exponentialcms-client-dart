//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchSpelling {
  /// Returns a new [SearchSpelling] instance.
  SearchSpelling({
    required this.query,
    required this.engine,
    required this.supported,
    required this.suggestion,
  });

  String query;

  /// kernel (the built-in engine) or solr (ezfind).
  String engine;

  /// The engine has a spell checker; false: suggestion is always null.
  bool supported;

  /// The corrected text; null when the text is fine or nothing better is known.
  String? suggestion;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchSpelling &&
          other.query == query &&
          other.engine == engine &&
          other.supported == supported &&
          other.suggestion == suggestion;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (query.hashCode) +
      (engine.hashCode) +
      (supported.hashCode) +
      (suggestion == null ? 0 : suggestion!.hashCode);

  @override
  String toString() =>
      'SearchSpelling[query=$query, engine=$engine, supported=$supported, suggestion=$suggestion]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'query'] = this.query;
    json[r'engine'] = this.engine;
    json[r'supported'] = this.supported;
    if (this.suggestion != null) {
      json[r'suggestion'] = this.suggestion;
    } else {
      json[r'suggestion'] = null;
    }
    return json;
  }

  /// Returns a new [SearchSpelling] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchSpelling? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchSpelling[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchSpelling[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchSpelling(
        query: mapValueOfType<String>(json, r'query')!,
        engine: mapValueOfType<String>(json, r'engine')!,
        supported: mapValueOfType<bool>(json, r'supported')!,
        suggestion: mapValueOfType<String>(json, r'suggestion'),
      );
    }
    return null;
  }

  static List<SearchSpelling> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchSpelling>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchSpelling.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchSpelling> mapFromJson(dynamic json) {
    final map = <String, SearchSpelling>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchSpelling.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchSpelling-objects as value to a dart map
  static Map<String, List<SearchSpelling>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchSpelling>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchSpelling.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'query',
    'engine',
    'supported',
    'suggestion',
  };
}
