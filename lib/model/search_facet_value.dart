//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchFacetValue {
  /// Returns a new [SearchFacetValue] instance.
  SearchFacetValue({
    required this.value,
    required this.name,
    required this.count,
  });

  String value;

  String name;

  int count;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchFacetValue &&
          other.value == value &&
          other.name == name &&
          other.count == count;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (value.hashCode) + (name.hashCode) + (count.hashCode);

  @override
  String toString() =>
      'SearchFacetValue[value=$value, name=$name, count=$count]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'value'] = this.value;
    json[r'name'] = this.name;
    json[r'count'] = this.count;
    return json;
  }

  /// Returns a new [SearchFacetValue] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchFacetValue? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchFacetValue[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchFacetValue[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchFacetValue(
        value: mapValueOfType<String>(json, r'value')!,
        name: mapValueOfType<String>(json, r'name')!,
        count: mapValueOfType<int>(json, r'count')!,
      );
    }
    return null;
  }

  static List<SearchFacetValue> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchFacetValue>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchFacetValue.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchFacetValue> mapFromJson(dynamic json) {
    final map = <String, SearchFacetValue>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchFacetValue.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchFacetValue-objects as value to a dart map
  static Map<String, List<SearchFacetValue>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchFacetValue>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchFacetValue.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'value',
    'name',
    'count',
  };
}
