//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchResults {
  /// Returns a new [SearchResults] instance.
  SearchResults({
    required this.query,
    required this.total,
    required this.offset,
    required this.limit,
    required this.engine,
    this.hits = const [],
    this.facets = const [],
    required this.facetsExact,
  });

  String query;

  int total;

  int offset;

  int limit;

  /// kernel (the built-in engine) or solr (ezfind).
  String engine;

  List<SearchHit> hits;

  List<SearchFacet> facets;

  /// false when the kernel engine counted only the first FacetScanLimit hits.
  bool facetsExact;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchResults &&
          other.query == query &&
          other.total == total &&
          other.offset == offset &&
          other.limit == limit &&
          other.engine == engine &&
          _deepEquality.equals(other.hits, hits) &&
          _deepEquality.equals(other.facets, facets) &&
          other.facetsExact == facetsExact;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (query.hashCode) +
      (total.hashCode) +
      (offset.hashCode) +
      (limit.hashCode) +
      (engine.hashCode) +
      (hits.hashCode) +
      (facets.hashCode) +
      (facetsExact.hashCode);

  @override
  String toString() =>
      'SearchResults[query=$query, total=$total, offset=$offset, limit=$limit, engine=$engine, hits=$hits, facets=$facets, facetsExact=$facetsExact]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'query'] = this.query;
    json[r'total'] = this.total;
    json[r'offset'] = this.offset;
    json[r'limit'] = this.limit;
    json[r'engine'] = this.engine;
    json[r'hits'] = this.hits;
    json[r'facets'] = this.facets;
    json[r'facetsExact'] = this.facetsExact;
    return json;
  }

  /// Returns a new [SearchResults] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchResults? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchResults[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchResults[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchResults(
        query: mapValueOfType<String>(json, r'query')!,
        total: mapValueOfType<int>(json, r'total')!,
        offset: mapValueOfType<int>(json, r'offset')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        engine: mapValueOfType<String>(json, r'engine')!,
        hits: SearchHit.listFromJson(json[r'hits']),
        facets: SearchFacet.listFromJson(json[r'facets']),
        facetsExact: mapValueOfType<bool>(json, r'facetsExact')!,
      );
    }
    return null;
  }

  static List<SearchResults> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchResults>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchResults.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchResults> mapFromJson(dynamic json) {
    final map = <String, SearchResults>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchResults.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchResults-objects as value to a dart map
  static Map<String, List<SearchResults>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchResults>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchResults.listFromJson(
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
    'total',
    'offset',
    'limit',
    'engine',
    'hits',
    'facets',
    'facetsExact',
  };
}
