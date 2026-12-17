//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentclassesAttribute {
  /// Returns a new [ContentclassesAttribute] instance.
  ContentclassesAttribute({
    required this.id,
    required this.identifier,
    required this.datatype,
    required this.name,
    this.names = const {},
    required this.description,
    this.descriptions = const {},
    required this.placement,
    required this.category,
    required this.required_,
    required this.searchable,
    required this.translatable,
    required this.informationCollector,
    required this.inApi,
  });

  int id;

  String identifier;

  String datatype;

  String name;

  /// Language code => text; only the languages that have one.
  Map<String, String> names;

  String? description;

  /// Language code => text; only the languages that have one.
  Map<String, String> descriptions;

  /// The order in the edit form.
  int placement;

  /// The edit form tab (content.ini [ClassAttributeSettings]); null: the default.
  String? category;

  bool required_;

  bool searchable;

  bool translatable;

  bool informationCollector;

  /// The content API serves the field (not in HiddenFieldList[] or HiddenDatatypeList[], the class in the API).
  bool inApi;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentclassesAttribute &&
          other.id == id &&
          other.identifier == identifier &&
          other.datatype == datatype &&
          other.name == name &&
          _deepEquality.equals(other.names, names) &&
          other.description == description &&
          _deepEquality.equals(other.descriptions, descriptions) &&
          other.placement == placement &&
          other.category == category &&
          other.required_ == required_ &&
          other.searchable == searchable &&
          other.translatable == translatable &&
          other.informationCollector == informationCollector &&
          other.inApi == inApi;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (identifier.hashCode) +
      (datatype.hashCode) +
      (name.hashCode) +
      (names.hashCode) +
      (description == null ? 0 : description!.hashCode) +
      (descriptions.hashCode) +
      (placement.hashCode) +
      (category == null ? 0 : category!.hashCode) +
      (required_.hashCode) +
      (searchable.hashCode) +
      (translatable.hashCode) +
      (informationCollector.hashCode) +
      (inApi.hashCode);

  @override
  String toString() =>
      'ContentclassesAttribute[id=$id, identifier=$identifier, datatype=$datatype, name=$name, names=$names, description=$description, descriptions=$descriptions, placement=$placement, category=$category, required_=$required_, searchable=$searchable, translatable=$translatable, informationCollector=$informationCollector, inApi=$inApi]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'identifier'] = this.identifier;
    json[r'datatype'] = this.datatype;
    json[r'name'] = this.name;
    json[r'names'] = this.names;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    json[r'descriptions'] = this.descriptions;
    json[r'placement'] = this.placement;
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
    json[r'required'] = this.required_;
    json[r'searchable'] = this.searchable;
    json[r'translatable'] = this.translatable;
    json[r'informationCollector'] = this.informationCollector;
    json[r'inApi'] = this.inApi;
    return json;
  }

  /// Returns a new [ContentclassesAttribute] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentclassesAttribute? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentclassesAttribute[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentclassesAttribute[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentclassesAttribute(
        id: mapValueOfType<int>(json, r'id')!,
        identifier: mapValueOfType<String>(json, r'identifier')!,
        datatype: mapValueOfType<String>(json, r'datatype')!,
        name: mapValueOfType<String>(json, r'name')!,
        names: mapCastOfType<String, String>(json, r'names')!,
        description: mapValueOfType<String>(json, r'description'),
        descriptions: mapCastOfType<String, String>(json, r'descriptions')!,
        placement: mapValueOfType<int>(json, r'placement')!,
        category: mapValueOfType<String>(json, r'category'),
        required_: mapValueOfType<bool>(json, r'required')!,
        searchable: mapValueOfType<bool>(json, r'searchable')!,
        translatable: mapValueOfType<bool>(json, r'translatable')!,
        informationCollector:
            mapValueOfType<bool>(json, r'informationCollector')!,
        inApi: mapValueOfType<bool>(json, r'inApi')!,
      );
    }
    return null;
  }

  static List<ContentclassesAttribute> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentclassesAttribute>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentclassesAttribute.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentclassesAttribute> mapFromJson(dynamic json) {
    final map = <String, ContentclassesAttribute>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentclassesAttribute.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentclassesAttribute-objects as value to a dart map
  static Map<String, List<ContentclassesAttribute>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentclassesAttribute>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentclassesAttribute.listFromJson(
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
    'datatype',
    'name',
    'names',
    'description',
    'descriptions',
    'placement',
    'category',
    'required',
    'searchable',
    'translatable',
    'informationCollector',
    'inApi',
  };
}
