//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialEditing {
  /// Returns a new [EditorialEditing] instance.
  EditorialEditing({
    required this.objectId,
    required this.minutes,
    this.items = const [],
  });

  int objectId;

  /// A draft changed within these minutes counts.
  int minutes;

  List<EditorialEditingItem> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialEditing &&
          other.objectId == objectId &&
          other.minutes == minutes &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) + (minutes.hashCode) + (items.hashCode);

  @override
  String toString() =>
      'EditorialEditing[objectId=$objectId, minutes=$minutes, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    json[r'minutes'] = this.minutes;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [EditorialEditing] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialEditing? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialEditing[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialEditing[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialEditing(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        minutes: mapValueOfType<int>(json, r'minutes')!,
        items: EditorialEditingItem.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<EditorialEditing> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialEditing>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialEditing.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialEditing> mapFromJson(dynamic json) {
    final map = <String, EditorialEditing>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialEditing.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialEditing-objects as value to a dart map
  static Map<String, List<EditorialEditing>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialEditing>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialEditing.listFromJson(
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
    'minutes',
    'items',
  };
}
