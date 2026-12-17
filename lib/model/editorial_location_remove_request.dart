//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialLocationRemoveRequest {
  /// Returns a new [EditorialLocationRemoveRequest] instance.
  EditorialLocationRemoveRequest({
    this.moveToTrash = true,
  });

  bool moveToTrash;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialLocationRemoveRequest &&
          other.moveToTrash == moveToTrash;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (moveToTrash.hashCode);

  @override
  String toString() =>
      'EditorialLocationRemoveRequest[moveToTrash=$moveToTrash]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'moveToTrash'] = this.moveToTrash;
    return json;
  }

  /// Returns a new [EditorialLocationRemoveRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialLocationRemoveRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialLocationRemoveRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialLocationRemoveRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialLocationRemoveRequest(
        moveToTrash: mapValueOfType<bool>(json, r'moveToTrash') ?? true,
      );
    }
    return null;
  }

  static List<EditorialLocationRemoveRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialLocationRemoveRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialLocationRemoveRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialLocationRemoveRequest> mapFromJson(dynamic json) {
    final map = <String, EditorialLocationRemoveRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialLocationRemoveRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialLocationRemoveRequest-objects as value to a dart map
  static Map<String, List<EditorialLocationRemoveRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialLocationRemoveRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialLocationRemoveRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{};
}
