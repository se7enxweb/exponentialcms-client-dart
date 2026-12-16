//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentClassField {
  /// Returns a new [ContentClassField] instance.
  ContentClassField({
    required this.identifier,
    required this.name,
    this.description,
    required this.datatype,
    required this.required_,
    required this.translatable,
    required this.searchable,
    this.options = const [],
  });

  String identifier;

  String name;

  String? description;

  String datatype;

  bool required_;

  bool translatable;

  bool searchable;

  List<SelectionOption> options;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentClassField &&
          other.identifier == identifier &&
          other.name == name &&
          other.description == description &&
          other.datatype == datatype &&
          other.required_ == required_ &&
          other.translatable == translatable &&
          other.searchable == searchable &&
          _deepEquality.equals(other.options, options);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (identifier.hashCode) +
      (name.hashCode) +
      (description == null ? 0 : description!.hashCode) +
      (datatype.hashCode) +
      (required_.hashCode) +
      (translatable.hashCode) +
      (searchable.hashCode) +
      (options.hashCode);

  @override
  String toString() =>
      'ContentClassField[identifier=$identifier, name=$name, description=$description, datatype=$datatype, required_=$required_, translatable=$translatable, searchable=$searchable, options=$options]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'identifier'] = this.identifier;
    json[r'name'] = this.name;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    json[r'datatype'] = this.datatype;
    json[r'required'] = this.required_;
    json[r'translatable'] = this.translatable;
    json[r'searchable'] = this.searchable;
    json[r'options'] = this.options;
    return json;
  }

  /// Returns a new [ContentClassField] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentClassField? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentClassField[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentClassField[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentClassField(
        identifier: mapValueOfType<String>(json, r'identifier')!,
        name: mapValueOfType<String>(json, r'name')!,
        description: mapValueOfType<String>(json, r'description'),
        datatype: mapValueOfType<String>(json, r'datatype')!,
        required_: mapValueOfType<bool>(json, r'required')!,
        translatable: mapValueOfType<bool>(json, r'translatable')!,
        searchable: mapValueOfType<bool>(json, r'searchable')!,
        options: SelectionOption.listFromJson(json[r'options']),
      );
    }
    return null;
  }

  static List<ContentClassField> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentClassField>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentClassField.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentClassField> mapFromJson(dynamic json) {
    final map = <String, ContentClassField>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentClassField.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentClassField-objects as value to a dart map
  static Map<String, List<ContentClassField>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentClassField>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentClassField.listFromJson(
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
    'datatype',
    'required',
    'translatable',
    'searchable',
  };
}
