//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UsersRoleAssignment {
  /// Returns a new [UsersRoleAssignment] instance.
  UsersRoleAssignment({
    required this.roleId,
    required this.name,
    required this.via,
    required this.groupId,
    required this.groupName,
    required this.limitation,
  });

  int roleId;

  String name;

  /// Assigned to the account itself or to a group above it.
  UsersRoleAssignmentViaEnum via;

  /// The content object id of that group.
  int? groupId;

  String? groupName;

  UsersLimitation? limitation;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UsersRoleAssignment &&
          other.roleId == roleId &&
          other.name == name &&
          other.via == via &&
          other.groupId == groupId &&
          other.groupName == groupName &&
          other.limitation == limitation;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (roleId.hashCode) +
      (name.hashCode) +
      (via.hashCode) +
      (groupId == null ? 0 : groupId!.hashCode) +
      (groupName == null ? 0 : groupName!.hashCode) +
      (limitation == null ? 0 : limitation!.hashCode);

  @override
  String toString() =>
      'UsersRoleAssignment[roleId=$roleId, name=$name, via=$via, groupId=$groupId, groupName=$groupName, limitation=$limitation]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'roleId'] = this.roleId;
    json[r'name'] = this.name;
    json[r'via'] = this.via;
    if (this.groupId != null) {
      json[r'groupId'] = this.groupId;
    } else {
      json[r'groupId'] = null;
    }
    if (this.groupName != null) {
      json[r'groupName'] = this.groupName;
    } else {
      json[r'groupName'] = null;
    }
    if (this.limitation != null) {
      json[r'limitation'] = this.limitation;
    } else {
      json[r'limitation'] = null;
    }
    return json;
  }

  /// Returns a new [UsersRoleAssignment] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UsersRoleAssignment? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UsersRoleAssignment[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UsersRoleAssignment[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UsersRoleAssignment(
        roleId: mapValueOfType<int>(json, r'roleId')!,
        name: mapValueOfType<String>(json, r'name')!,
        via: UsersRoleAssignmentViaEnum.fromJson(json[r'via'])!,
        groupId: mapValueOfType<int>(json, r'groupId'),
        groupName: mapValueOfType<String>(json, r'groupName'),
        limitation: UsersLimitation.fromJson(json[r'limitation']),
      );
    }
    return null;
  }

  static List<UsersRoleAssignment> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UsersRoleAssignment>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersRoleAssignment.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UsersRoleAssignment> mapFromJson(dynamic json) {
    final map = <String, UsersRoleAssignment>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UsersRoleAssignment.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UsersRoleAssignment-objects as value to a dart map
  static Map<String, List<UsersRoleAssignment>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UsersRoleAssignment>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UsersRoleAssignment.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'roleId',
    'name',
    'via',
    'groupId',
    'groupName',
    'limitation',
  };
}

/// Assigned to the account itself or to a group above it.
class UsersRoleAssignmentViaEnum {
  /// Instantiate a new enum with the provided [value].
  const UsersRoleAssignmentViaEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const user = UsersRoleAssignmentViaEnum._(r'user');
  static const group = UsersRoleAssignmentViaEnum._(r'group');

  /// List of all possible values in this [enum][UsersRoleAssignmentViaEnum].
  static const values = <UsersRoleAssignmentViaEnum>[
    user,
    group,
  ];

  static UsersRoleAssignmentViaEnum? fromJson(dynamic value) =>
      UsersRoleAssignmentViaEnumTypeTransformer().decode(value);

  static List<UsersRoleAssignmentViaEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UsersRoleAssignmentViaEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersRoleAssignmentViaEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [UsersRoleAssignmentViaEnum] to String,
/// and [decode] dynamic data back to [UsersRoleAssignmentViaEnum].
class UsersRoleAssignmentViaEnumTypeTransformer {
  factory UsersRoleAssignmentViaEnumTypeTransformer() =>
      _instance ??= const UsersRoleAssignmentViaEnumTypeTransformer._();

  const UsersRoleAssignmentViaEnumTypeTransformer._();

  String encode(UsersRoleAssignmentViaEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a UsersRoleAssignmentViaEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  UsersRoleAssignmentViaEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'user':
          return UsersRoleAssignmentViaEnum.user;
        case r'group':
          return UsersRoleAssignmentViaEnum.group;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [UsersRoleAssignmentViaEnumTypeTransformer] instance.
  static UsersRoleAssignmentViaEnumTypeTransformer? _instance;
}
