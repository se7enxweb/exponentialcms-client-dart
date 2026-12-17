//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CollaborationGroupDeleted {
  /// Returns a new [CollaborationGroupDeleted] instance.
  CollaborationGroupDeleted({
    required this.id,
    required this.mainGroupId,
  });

  int id;

  /// The items of the group and its subgroups are here now.
  int mainGroupId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CollaborationGroupDeleted &&
          other.id == id &&
          other.mainGroupId == mainGroupId;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) + (mainGroupId.hashCode);

  @override
  String toString() =>
      'CollaborationGroupDeleted[id=$id, mainGroupId=$mainGroupId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'mainGroupId'] = this.mainGroupId;
    return json;
  }

  /// Returns a new [CollaborationGroupDeleted] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CollaborationGroupDeleted? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CollaborationGroupDeleted[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CollaborationGroupDeleted[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CollaborationGroupDeleted(
        id: mapValueOfType<int>(json, r'id')!,
        mainGroupId: mapValueOfType<int>(json, r'mainGroupId')!,
      );
    }
    return null;
  }

  static List<CollaborationGroupDeleted> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationGroupDeleted>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationGroupDeleted.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CollaborationGroupDeleted> mapFromJson(dynamic json) {
    final map = <String, CollaborationGroupDeleted>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CollaborationGroupDeleted.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CollaborationGroupDeleted-objects as value to a dart map
  static Map<String, List<CollaborationGroupDeleted>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CollaborationGroupDeleted>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CollaborationGroupDeleted.listFromJson(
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
    'mainGroupId',
  };
}
