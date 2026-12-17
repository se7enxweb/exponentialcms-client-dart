//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SearchPageClassGroup {
  /// Returns a new [SearchPageClassGroup] instance.
  SearchPageClassGroup({
    required this.id,
    required this.name,
    this.classes = const [],
  });

  int id;

  String name;

  List<SearchPageClass> classes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SearchPageClassGroup &&
          other.id == id &&
          other.name == name &&
          _deepEquality.equals(other.classes, classes);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) + (name.hashCode) + (classes.hashCode);

  @override
  String toString() =>
      'SearchPageClassGroup[id=$id, name=$name, classes=$classes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'name'] = this.name;
    json[r'classes'] = this.classes;
    return json;
  }

  /// Returns a new [SearchPageClassGroup] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SearchPageClassGroup? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SearchPageClassGroup[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SearchPageClassGroup[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SearchPageClassGroup(
        id: mapValueOfType<int>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        classes: SearchPageClass.listFromJson(json[r'classes']),
      );
    }
    return null;
  }

  static List<SearchPageClassGroup> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SearchPageClassGroup>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SearchPageClassGroup.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SearchPageClassGroup> mapFromJson(dynamic json) {
    final map = <String, SearchPageClassGroup>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SearchPageClassGroup.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SearchPageClassGroup-objects as value to a dart map
  static Map<String, List<SearchPageClassGroup>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SearchPageClassGroup>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SearchPageClassGroup.listFromJson(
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
    'name',
    'classes',
  };
}
