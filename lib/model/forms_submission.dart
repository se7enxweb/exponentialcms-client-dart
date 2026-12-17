//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class FormsSubmission {
  /// Returns a new [FormsSubmission] instance.
  FormsSubmission({
    required this.id,
    required this.created,
    required this.modified,
    required this.creatorId,
    this.values = const [],
  });

  int id;

  String? created;

  String? modified;

  /// The user who submitted it (the anonymous user for an anonymous submission).
  int creatorId;

  List<FormsValue> values;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FormsSubmission &&
          other.id == id &&
          other.created == created &&
          other.modified == modified &&
          other.creatorId == creatorId &&
          _deepEquality.equals(other.values, values);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (created == null ? 0 : created!.hashCode) +
      (modified == null ? 0 : modified!.hashCode) +
      (creatorId.hashCode) +
      (values.hashCode);

  @override
  String toString() =>
      'FormsSubmission[id=$id, created=$created, modified=$modified, creatorId=$creatorId, values=$values]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    if (this.created != null) {
      json[r'created'] = this.created;
    } else {
      json[r'created'] = null;
    }
    if (this.modified != null) {
      json[r'modified'] = this.modified;
    } else {
      json[r'modified'] = null;
    }
    json[r'creatorId'] = this.creatorId;
    json[r'values'] = this.values;
    return json;
  }

  /// Returns a new [FormsSubmission] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static FormsSubmission? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "FormsSubmission[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "FormsSubmission[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return FormsSubmission(
        id: mapValueOfType<int>(json, r'id')!,
        created: mapValueOfType<String>(json, r'created'),
        modified: mapValueOfType<String>(json, r'modified'),
        creatorId: mapValueOfType<int>(json, r'creatorId')!,
        values: FormsValue.listFromJson(json[r'values']),
      );
    }
    return null;
  }

  static List<FormsSubmission> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <FormsSubmission>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FormsSubmission.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, FormsSubmission> mapFromJson(dynamic json) {
    final map = <String, FormsSubmission>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = FormsSubmission.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of FormsSubmission-objects as value to a dart map
  static Map<String, List<FormsSubmission>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<FormsSubmission>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = FormsSubmission.listFromJson(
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
    'created',
    'modified',
    'creatorId',
    'values',
  };
}
