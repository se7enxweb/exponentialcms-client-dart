//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchPageClass {
  /// Returns a new [SearchPageClass] instance.
  SearchPageClass({
    required this.id,
    required this.identifier,
    required this.name,
    required this.count,
    required this.selected,
  });

  int id;

  String identifier;

  String name;

  /// Hits of the class; null when the engine does not count them.
  int? count;

  bool selected;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchPageClass &&
          other.id == id &&
          other.identifier == identifier &&
          other.name == name &&
          other.count == count &&
          other.selected == selected;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (identifier.hashCode) +
      (name.hashCode) +
      (count == null ? 0 : count!.hashCode) +
      (selected.hashCode);

  @override
  String toString() =>
      'SearchPageClass[id=$id, identifier=$identifier, name=$name, count=$count, selected=$selected]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'identifier'] = this.identifier;
    json[r'name'] = this.name;
    if (this.count != null) {
      json[r'count'] = this.count;
    } else {
      json[r'count'] = null;
    }
    json[r'selected'] = this.selected;
    return json;
  }

  /// Returns a new [SearchPageClass] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchPageClass? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchPageClass[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchPageClass[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchPageClass(
        id: mapValueOfType<int>(json, r'id')!,
        identifier: mapValueOfType<String>(json, r'identifier')!,
        name: mapValueOfType<String>(json, r'name')!,
        count: mapValueOfType<int>(json, r'count'),
        selected: mapValueOfType<bool>(json, r'selected')!,
      );
    }
    return null;
  }

  static List<SearchPageClass> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchPageClass>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchPageClass.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchPageClass> mapFromJson(dynamic json) {
    final map = <String, SearchPageClass>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchPageClass.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchPageClass-objects as value to a dart map
  static Map<String, List<SearchPageClass>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchPageClass>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchPageClass.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'identifier',
    'name',
    'count',
    'selected',
  };
}
