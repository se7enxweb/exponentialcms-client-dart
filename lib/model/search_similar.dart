//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchSimilar {
  /// Returns a new [SearchSimilar] instance.
  SearchSimilar({
    required this.nodeId,
    this.terms = const [],
    this.hits = const [],
  });

  int nodeId;

  /// The words of the location that were searched for.
  List<String> terms;

  List<SearchHit> hits;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchSimilar &&
          other.nodeId == nodeId &&
          _deepEquality.equals(other.terms, terms) &&
          _deepEquality.equals(other.hits, hits);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) + (terms.hashCode) + (hits.hashCode);

  @override
  String toString() =>
      'SearchSimilar[nodeId=$nodeId, terms=$terms, hits=$hits]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'terms'] = this.terms;
    json[r'hits'] = this.hits;
    return json;
  }

  /// Returns a new [SearchSimilar] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchSimilar? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchSimilar[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchSimilar[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchSimilar(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        terms: json[r'terms'] is Iterable
            ? (json[r'terms'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        hits: SearchHit.listFromJson(json[r'hits']),
      );
    }
    return null;
  }

  static List<SearchSimilar> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchSimilar>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchSimilar.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchSimilar> mapFromJson(dynamic json) {
    final map = <String, SearchSimilar>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchSimilar.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchSimilar-objects as value to a dart map
  static Map<String, List<SearchSimilar>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchSimilar>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchSimilar.listFromJson(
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
    'terms',
    'hits',
  };
}
