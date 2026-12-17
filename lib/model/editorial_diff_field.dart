//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialDiffField {
  /// Returns a new [EditorialDiffField] instance.
  EditorialDiffField({
    required this.identifier,
    required this.datatype,
    required this.from,
    required this.to,
    required this.changed,
  });

  String identifier;

  String datatype;

  /// The field in the datatype's string form (null: not in that version).
  String? from;

  String? to;

  bool changed;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialDiffField &&
          other.identifier == identifier &&
          other.datatype == datatype &&
          other.from == from &&
          other.to == to &&
          other.changed == changed;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (identifier.hashCode) +
      (datatype.hashCode) +
      (from == null ? 0 : from!.hashCode) +
      (to == null ? 0 : to!.hashCode) +
      (changed.hashCode);

  @override
  String toString() =>
      'EditorialDiffField[identifier=$identifier, datatype=$datatype, from=$from, to=$to, changed=$changed]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'identifier'] = this.identifier;
    json[r'datatype'] = this.datatype;
    if (this.from != null) {
      json[r'from'] = this.from;
    } else {
      json[r'from'] = null;
    }
    if (this.to != null) {
      json[r'to'] = this.to;
    } else {
      json[r'to'] = null;
    }
    json[r'changed'] = this.changed;
    return json;
  }

  /// Returns a new [EditorialDiffField] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialDiffField? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialDiffField[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialDiffField[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialDiffField(
        identifier: mapValueOfType<String>(json, r'identifier')!,
        datatype: mapValueOfType<String>(json, r'datatype')!,
        from: mapValueOfType<String>(json, r'from'),
        to: mapValueOfType<String>(json, r'to'),
        changed: mapValueOfType<bool>(json, r'changed')!,
      );
    }
    return null;
  }

  static List<EditorialDiffField> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialDiffField>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialDiffField.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialDiffField> mapFromJson(dynamic json) {
    final map = <String, EditorialDiffField>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialDiffField.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialDiffField-objects as value to a dart map
  static Map<String, List<EditorialDiffField>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialDiffField>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialDiffField.listFromJson(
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
    'datatype',
    'from',
    'to',
    'changed',
  };
}
