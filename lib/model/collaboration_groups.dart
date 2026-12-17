//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CollaborationGroups {
  /// Returns a new [CollaborationGroups] instance.
  CollaborationGroups({
    required this.mainGroupId,
    this.items = const [],
  });

  int mainGroupId;

  List<CollaborationGroup> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CollaborationGroups &&
          other.mainGroupId == mainGroupId &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (mainGroupId.hashCode) + (items.hashCode);

  @override
  String toString() =>
      'CollaborationGroups[mainGroupId=$mainGroupId, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'mainGroupId'] = this.mainGroupId;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [CollaborationGroups] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CollaborationGroups? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CollaborationGroups[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CollaborationGroups[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CollaborationGroups(
        mainGroupId: mapValueOfType<int>(json, r'mainGroupId')!,
        items: CollaborationGroup.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<CollaborationGroups> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationGroups>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationGroups.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CollaborationGroups> mapFromJson(dynamic json) {
    final map = <String, CollaborationGroups>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CollaborationGroups.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CollaborationGroups-objects as value to a dart map
  static Map<String, List<CollaborationGroups>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CollaborationGroups>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CollaborationGroups.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'mainGroupId',
    'items',
  };
}
