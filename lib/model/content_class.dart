//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentClass {
  /// Returns a new [ContentClass] instance.
  ContentClass({
    required this.identifier,
    required this.name,
    this.description,
    required this.schema,
    required this.graphqlType,
    required this.container,
    this.fields = const [],
    required this.itemsHref,
  });

  String identifier;

  String name;

  String? description;

  /// Its component schema in this document.
  String schema;

  String graphqlType;

  bool container;

  List<ContentClassField> fields;

  String itemsHref;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentClass &&
          other.identifier == identifier &&
          other.name == name &&
          other.description == description &&
          other.schema == schema &&
          other.graphqlType == graphqlType &&
          other.container == container &&
          _deepEquality.equals(other.fields, fields) &&
          other.itemsHref == itemsHref;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (identifier.hashCode) +
      (name.hashCode) +
      (description == null ? 0 : description!.hashCode) +
      (schema.hashCode) +
      (graphqlType.hashCode) +
      (container.hashCode) +
      (fields.hashCode) +
      (itemsHref.hashCode);

  @override
  String toString() =>
      'ContentClass[identifier=$identifier, name=$name, description=$description, schema=$schema, graphqlType=$graphqlType, container=$container, fields=$fields, itemsHref=$itemsHref]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'identifier'] = this.identifier;
    json[r'name'] = this.name;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    json[r'schema'] = this.schema;
    json[r'graphqlType'] = this.graphqlType;
    json[r'container'] = this.container;
    json[r'fields'] = this.fields;
    json[r'itemsHref'] = this.itemsHref;
    return json;
  }

  /// Returns a new [ContentClass] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentClass? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentClass[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentClass[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentClass(
        identifier: mapValueOfType<String>(json, r'identifier')!,
        name: mapValueOfType<String>(json, r'name')!,
        description: mapValueOfType<String>(json, r'description'),
        schema: mapValueOfType<String>(json, r'schema')!,
        graphqlType: mapValueOfType<String>(json, r'graphqlType')!,
        container: mapValueOfType<bool>(json, r'container')!,
        fields: ContentClassField.listFromJson(json[r'fields']),
        itemsHref: mapValueOfType<String>(json, r'itemsHref')!,
      );
    }
    return null;
  }

  static List<ContentClass> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentClass>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentClass.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentClass> mapFromJson(dynamic json) {
    final map = <String, ContentClass>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentClass.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentClass-objects as value to a dart map
  static Map<String, List<ContentClass>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentClass>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentClass.listFromJson(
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
    'schema',
    'graphqlType',
    'container',
    'fields',
    'itemsHref',
  };
}
