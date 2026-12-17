//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CollaborationGroup {
  /// Returns a new [CollaborationGroup] instance.
  CollaborationGroup({
    required this.id,
    required this.parentId,
    required this.title,
    required this.depth,
    required this.isMain,
    required this.items,
    required this.unreadItems,
  });

  int id;

  /// 0: a group at the top.
  int parentId;

  String title;

  int depth;

  /// The main group: where new items land; never renamed or deleted.
  bool isMain;

  int items;

  int unreadItems;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CollaborationGroup &&
          other.id == id &&
          other.parentId == parentId &&
          other.title == title &&
          other.depth == depth &&
          other.isMain == isMain &&
          other.items == items &&
          other.unreadItems == unreadItems;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (parentId.hashCode) +
      (title.hashCode) +
      (depth.hashCode) +
      (isMain.hashCode) +
      (items.hashCode) +
      (unreadItems.hashCode);

  @override
  String toString() =>
      'CollaborationGroup[id=$id, parentId=$parentId, title=$title, depth=$depth, isMain=$isMain, items=$items, unreadItems=$unreadItems]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'parentId'] = this.parentId;
    json[r'title'] = this.title;
    json[r'depth'] = this.depth;
    json[r'isMain'] = this.isMain;
    json[r'items'] = this.items;
    json[r'unreadItems'] = this.unreadItems;
    return json;
  }

  /// Returns a new [CollaborationGroup] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CollaborationGroup? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CollaborationGroup[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CollaborationGroup[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CollaborationGroup(
        id: mapValueOfType<int>(json, r'id')!,
        parentId: mapValueOfType<int>(json, r'parentId')!,
        title: mapValueOfType<String>(json, r'title')!,
        depth: mapValueOfType<int>(json, r'depth')!,
        isMain: mapValueOfType<bool>(json, r'isMain')!,
        items: mapValueOfType<int>(json, r'items')!,
        unreadItems: mapValueOfType<int>(json, r'unreadItems')!,
      );
    }
    return null;
  }

  static List<CollaborationGroup> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationGroup>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationGroup.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CollaborationGroup> mapFromJson(dynamic json) {
    final map = <String, CollaborationGroup>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CollaborationGroup.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CollaborationGroup-objects as value to a dart map
  static Map<String, List<CollaborationGroup>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CollaborationGroup>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CollaborationGroup.listFromJson(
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
    'parentId',
    'title',
    'depth',
    'isMain',
    'items',
    'unreadItems',
  };
}
