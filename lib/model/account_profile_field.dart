//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountProfileField {
  /// Returns a new [AccountProfileField] instance.
  AccountProfileField({
    required this.identifier,
    required this.name,
    required this.datatype,
    required this.value,
    required this.editable,
  });

  String identifier;

  String name;

  String datatype;

  /// The field as text; an image as the address of its original; null when empty.
  String? value;

  /// accountProfileUpdate may change it ([AccountApiSettings] ProfileFieldList[]).
  bool editable;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountProfileField &&
          other.identifier == identifier &&
          other.name == name &&
          other.datatype == datatype &&
          other.value == value &&
          other.editable == editable;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (identifier.hashCode) +
      (name.hashCode) +
      (datatype.hashCode) +
      (value == null ? 0 : value!.hashCode) +
      (editable.hashCode);

  @override
  String toString() =>
      'AccountProfileField[identifier=$identifier, name=$name, datatype=$datatype, value=$value, editable=$editable]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'identifier'] = this.identifier;
    json[r'name'] = this.name;
    json[r'datatype'] = this.datatype;
    if (this.value != null) {
      json[r'value'] = this.value;
    } else {
      json[r'value'] = null;
    }
    json[r'editable'] = this.editable;
    return json;
  }

  /// Returns a new [AccountProfileField] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountProfileField? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountProfileField[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountProfileField[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountProfileField(
        identifier: mapValueOfType<String>(json, r'identifier')!,
        name: mapValueOfType<String>(json, r'name')!,
        datatype: mapValueOfType<String>(json, r'datatype')!,
        value: mapValueOfType<String>(json, r'value'),
        editable: mapValueOfType<bool>(json, r'editable')!,
      );
    }
    return null;
  }

  static List<AccountProfileField> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountProfileField>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountProfileField.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountProfileField> mapFromJson(dynamic json) {
    final map = <String, AccountProfileField>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountProfileField.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountProfileField-objects as value to a dart map
  static Map<String, List<AccountProfileField>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountProfileField>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountProfileField.listFromJson(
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
    'value',
    'editable',
  };
}
