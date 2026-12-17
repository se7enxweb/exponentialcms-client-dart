//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsTrashItem {
  /// Returns a new [ObjectsTrashItem] instance.
  ObjectsTrashItem({
    required this.objectId,
    required this.mainNodeId,
    required this.name,
    required this.classIdentifier,
    required this.nodeId,
    required this.trashed,
    required this.originalParentNodeId,
    required this.originalPath,
  });

  int objectId;

  int? mainNodeId;

  String name;

  String classIdentifier;

  int nodeId;

  String? trashed;

  int? originalParentNodeId;

  /// Where it was: the path of its parent then.
  String originalPath;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsTrashItem &&
          other.objectId == objectId &&
          other.mainNodeId == mainNodeId &&
          other.name == name &&
          other.classIdentifier == classIdentifier &&
          other.nodeId == nodeId &&
          other.trashed == trashed &&
          other.originalParentNodeId == originalParentNodeId &&
          other.originalPath == originalPath;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) +
      (mainNodeId == null ? 0 : mainNodeId!.hashCode) +
      (name.hashCode) +
      (classIdentifier.hashCode) +
      (nodeId.hashCode) +
      (trashed == null ? 0 : trashed!.hashCode) +
      (originalParentNodeId == null ? 0 : originalParentNodeId!.hashCode) +
      (originalPath.hashCode);

  @override
  String toString() =>
      'ObjectsTrashItem[objectId=$objectId, mainNodeId=$mainNodeId, name=$name, classIdentifier=$classIdentifier, nodeId=$nodeId, trashed=$trashed, originalParentNodeId=$originalParentNodeId, originalPath=$originalPath]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    if (this.mainNodeId != null) {
      json[r'mainNodeId'] = this.mainNodeId;
    } else {
      json[r'mainNodeId'] = null;
    }
    json[r'name'] = this.name;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'nodeId'] = this.nodeId;
    if (this.trashed != null) {
      json[r'trashed'] = this.trashed;
    } else {
      json[r'trashed'] = null;
    }
    if (this.originalParentNodeId != null) {
      json[r'originalParentNodeId'] = this.originalParentNodeId;
    } else {
      json[r'originalParentNodeId'] = null;
    }
    json[r'originalPath'] = this.originalPath;
    return json;
  }

  /// Returns a new [ObjectsTrashItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ObjectsTrashItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ObjectsTrashItem[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ObjectsTrashItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ObjectsTrashItem(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        mainNodeId: mapValueOfType<int>(json, r'mainNodeId'),
        name: mapValueOfType<String>(json, r'name')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        trashed: mapValueOfType<String>(json, r'trashed'),
        originalParentNodeId:
            mapValueOfType<int>(json, r'originalParentNodeId'),
        originalPath: mapValueOfType<String>(json, r'originalPath')!,
      );
    }
    return null;
  }

  static List<ObjectsTrashItem> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsTrashItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsTrashItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ObjectsTrashItem> mapFromJson(dynamic json) {
    final map = <String, ObjectsTrashItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ObjectsTrashItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ObjectsTrashItem-objects as value to a dart map
  static Map<String, List<ObjectsTrashItem>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ObjectsTrashItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ObjectsTrashItem.listFromJson(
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
    'mainNodeId',
    'name',
    'classIdentifier',
    'nodeId',
    'trashed',
    'originalParentNodeId',
    'originalPath',
  };
}
