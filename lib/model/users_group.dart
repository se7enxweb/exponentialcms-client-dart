//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UsersGroup {
  /// Returns a new [UsersGroup] instance.
  UsersGroup({
    required this.nodeId,
    required this.objectId,
    required this.name,
    required this.parentNodeId,
    required this.depth,
    required this.memberCount,
    required this.subgroupCount,
    this.roles = const [],
  });

  int nodeId;

  int objectId;

  String name;

  int parentNodeId;

  /// Below the users root: 1 for its direct groups.
  int depth;

  /// Accounts placed directly in the group.
  int memberCount;

  int subgroupCount;

  /// Roles assigned to the group itself.
  List<UsersGroupRole> roles;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UsersGroup &&
          other.nodeId == nodeId &&
          other.objectId == objectId &&
          other.name == name &&
          other.parentNodeId == parentNodeId &&
          other.depth == depth &&
          other.memberCount == memberCount &&
          other.subgroupCount == subgroupCount &&
          _deepEquality.equals(other.roles, roles);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (objectId.hashCode) +
      (name.hashCode) +
      (parentNodeId.hashCode) +
      (depth.hashCode) +
      (memberCount.hashCode) +
      (subgroupCount.hashCode) +
      (roles.hashCode);

  @override
  String toString() =>
      'UsersGroup[nodeId=$nodeId, objectId=$objectId, name=$name, parentNodeId=$parentNodeId, depth=$depth, memberCount=$memberCount, subgroupCount=$subgroupCount, roles=$roles]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'objectId'] = this.objectId;
    json[r'name'] = this.name;
    json[r'parentNodeId'] = this.parentNodeId;
    json[r'depth'] = this.depth;
    json[r'memberCount'] = this.memberCount;
    json[r'subgroupCount'] = this.subgroupCount;
    json[r'roles'] = this.roles;
    return json;
  }

  /// Returns a new [UsersGroup] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UsersGroup? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UsersGroup[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UsersGroup[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UsersGroup(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        objectId: mapValueOfType<int>(json, r'objectId')!,
        name: mapValueOfType<String>(json, r'name')!,
        parentNodeId: mapValueOfType<int>(json, r'parentNodeId')!,
        depth: mapValueOfType<int>(json, r'depth')!,
        memberCount: mapValueOfType<int>(json, r'memberCount')!,
        subgroupCount: mapValueOfType<int>(json, r'subgroupCount')!,
        roles: UsersGroupRole.listFromJson(json[r'roles']),
      );
    }
    return null;
  }

  static List<UsersGroup> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UsersGroup>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersGroup.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UsersGroup> mapFromJson(dynamic json) {
    final map = <String, UsersGroup>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UsersGroup.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UsersGroup-objects as value to a dart map
  static Map<String, List<UsersGroup>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UsersGroup>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UsersGroup.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'nodeId',
    'objectId',
    'name',
    'parentNodeId',
    'depth',
    'memberCount',
    'subgroupCount',
    'roles',
  };
}
