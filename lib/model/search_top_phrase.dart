//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchTopPhrase {
  /// Returns a new [SearchTopPhrase] instance.
  SearchTopPhrase({
    required this.phrase,
    required this.count,
    required this.averageHits,
  });

  String phrase;

  int count;

  /// Hits per search, on average.
  num averageHits;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchTopPhrase &&
          other.phrase == phrase &&
          other.count == count &&
          other.averageHits == averageHits;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (phrase.hashCode) + (count.hashCode) + (averageHits.hashCode);

  @override
  String toString() =>
      'SearchTopPhrase[phrase=$phrase, count=$count, averageHits=$averageHits]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'phrase'] = this.phrase;
    json[r'count'] = this.count;
    json[r'averageHits'] = this.averageHits;
    return json;
  }

  /// Returns a new [SearchTopPhrase] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchTopPhrase? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchTopPhrase[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchTopPhrase[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchTopPhrase(
        phrase: mapValueOfType<String>(json, r'phrase')!,
        count: mapValueOfType<int>(json, r'count')!,
        averageHits: num.parse('${json[r'averageHits']}'),
      );
    }
    return null;
  }

  static List<SearchTopPhrase> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchTopPhrase>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchTopPhrase.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchTopPhrase> mapFromJson(dynamic json) {
    final map = <String, SearchTopPhrase>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchTopPhrase.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchTopPhrase-objects as value to a dart map
  static Map<String, List<SearchTopPhrase>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchTopPhrase>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchTopPhrase.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'phrase',
    'count',
    'averageHits',
  };
}
