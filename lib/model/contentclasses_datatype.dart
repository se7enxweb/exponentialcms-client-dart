//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentclassesDatatype {
  /// Returns a new [ContentclassesDatatype] instance.
  ContentclassesDatatype({
    required this.identifier,
    required this.name,
    required this.translatable,
    required this.searchable,
    required this.informationCollector,
    required this.inUse,
  });

  String identifier;

  String name;

  bool translatable;

  /// The datatype can be indexed by the search engine.
  bool searchable;

  bool informationCollector;

  /// Attributes of defined classes that have the datatype.
  int inUse;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentclassesDatatype &&
          other.identifier == identifier &&
          other.name == name &&
          other.translatable == translatable &&
          other.searchable == searchable &&
          other.informationCollector == informationCollector &&
          other.inUse == inUse;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (identifier.hashCode) +
      (name.hashCode) +
      (translatable.hashCode) +
      (searchable.hashCode) +
      (informationCollector.hashCode) +
      (inUse.hashCode);

  @override
  String toString() =>
      'ContentclassesDatatype[identifier=$identifier, name=$name, translatable=$translatable, searchable=$searchable, informationCollector=$informationCollector, inUse=$inUse]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'identifier'] = this.identifier;
    json[r'name'] = this.name;
    json[r'translatable'] = this.translatable;
    json[r'searchable'] = this.searchable;
    json[r'informationCollector'] = this.informationCollector;
    json[r'inUse'] = this.inUse;
    return json;
  }

  /// Returns a new [ContentclassesDatatype] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentclassesDatatype? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentclassesDatatype[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentclassesDatatype[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentclassesDatatype(
        identifier: mapValueOfType<String>(json, r'identifier')!,
        name: mapValueOfType<String>(json, r'name')!,
        translatable: mapValueOfType<bool>(json, r'translatable')!,
        searchable: mapValueOfType<bool>(json, r'searchable')!,
        informationCollector:
            mapValueOfType<bool>(json, r'informationCollector')!,
        inUse: mapValueOfType<int>(json, r'inUse')!,
      );
    }
    return null;
  }

  static List<ContentclassesDatatype> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentclassesDatatype>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentclassesDatatype.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentclassesDatatype> mapFromJson(dynamic json) {
    final map = <String, ContentclassesDatatype>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentclassesDatatype.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentclassesDatatype-objects as value to a dart map
  static Map<String, List<ContentclassesDatatype>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentclassesDatatype>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentclassesDatatype.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'identifier',
    'name',
    'translatable',
    'searchable',
    'informationCollector',
    'inUse',
  };
}
