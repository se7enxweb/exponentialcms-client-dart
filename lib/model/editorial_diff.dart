//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialDiff {
  /// Returns a new [EditorialDiff] instance.
  EditorialDiff({
    required this.objectId,
    required this.from,
    required this.to,
    required this.language,
    required this.changed,
    this.fields = const [],
  });

  int objectId;

  int from;

  int to;

  String language;

  /// How many fields differ.
  int changed;

  List<EditorialDiffField> fields;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialDiff &&
          other.objectId == objectId &&
          other.from == from &&
          other.to == to &&
          other.language == language &&
          other.changed == changed &&
          _deepEquality.equals(other.fields, fields);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) +
      (from.hashCode) +
      (to.hashCode) +
      (language.hashCode) +
      (changed.hashCode) +
      (fields.hashCode);

  @override
  String toString() =>
      'EditorialDiff[objectId=$objectId, from=$from, to=$to, language=$language, changed=$changed, fields=$fields]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    json[r'from'] = this.from;
    json[r'to'] = this.to;
    json[r'language'] = this.language;
    json[r'changed'] = this.changed;
    json[r'fields'] = this.fields;
    return json;
  }

  /// Returns a new [EditorialDiff] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialDiff? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialDiff[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialDiff[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialDiff(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        from: mapValueOfType<int>(json, r'from')!,
        to: mapValueOfType<int>(json, r'to')!,
        language: mapValueOfType<String>(json, r'language')!,
        changed: mapValueOfType<int>(json, r'changed')!,
        fields: EditorialDiffField.listFromJson(json[r'fields']),
      );
    }
    return null;
  }

  static List<EditorialDiff> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialDiff>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialDiff.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialDiff> mapFromJson(dynamic json) {
    final map = <String, EditorialDiff>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialDiff.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialDiff-objects as value to a dart map
  static Map<String, List<EditorialDiff>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialDiff>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialDiff.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'objectId',
    'from',
    'to',
    'language',
    'changed',
    'fields',
  };
}
