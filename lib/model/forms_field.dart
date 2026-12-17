//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class FormsField {
  /// Returns a new [FormsField] instance.
  FormsField({
    required this.identifier,
    required this.name,
    required this.type,
    required this.required_,
    required this.supported,
    this.choices = const [],
  });

  String identifier;

  String name;

  /// The datatype (ezstring, eztext, ezemail, ezinteger, ezfloat, ezboolean, ezoption ...).
  String type;

  bool required_;

  /// The API can submit a value for it.
  bool supported;

  List<FormsChoice> choices;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FormsField &&
          other.identifier == identifier &&
          other.name == name &&
          other.type == type &&
          other.required_ == required_ &&
          other.supported == supported &&
          _deepEquality.equals(other.choices, choices);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (identifier.hashCode) +
      (name.hashCode) +
      (type.hashCode) +
      (required_.hashCode) +
      (supported.hashCode) +
      (choices.hashCode);

  @override
  String toString() =>
      'FormsField[identifier=$identifier, name=$name, type=$type, required_=$required_, supported=$supported, choices=$choices]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'identifier'] = this.identifier;
    json[r'name'] = this.name;
    json[r'type'] = this.type;
    json[r'required'] = this.required_;
    json[r'supported'] = this.supported;
    json[r'choices'] = this.choices;
    return json;
  }

  /// Returns a new [FormsField] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static FormsField? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "FormsField[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "FormsField[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return FormsField(
        identifier: mapValueOfType<String>(json, r'identifier')!,
        name: mapValueOfType<String>(json, r'name')!,
        type: mapValueOfType<String>(json, r'type')!,
        required_: mapValueOfType<bool>(json, r'required')!,
        supported: mapValueOfType<bool>(json, r'supported')!,
        choices: FormsChoice.listFromJson(json[r'choices']),
      );
    }
    return null;
  }

  static List<FormsField> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <FormsField>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FormsField.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, FormsField> mapFromJson(dynamic json) {
    final map = <String, FormsField>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = FormsField.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of FormsField-objects as value to a dart map
  static Map<String, List<FormsField>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<FormsField>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = FormsField.listFromJson(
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
    'type',
    'required',
    'supported',
    'choices',
  };
}
