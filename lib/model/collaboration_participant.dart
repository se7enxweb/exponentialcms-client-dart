//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CollaborationParticipant {
  /// Returns a new [CollaborationParticipant] instance.
  CollaborationParticipant({
    required this.id,
    required this.type,
    required this.role,
    required this.name,
    required this.isMe,
  });

  /// The user id, or the user group's object id.
  int id;

  CollaborationParticipantTypeEnum type;

  CollaborationParticipantRoleEnum role;

  /// The user's or group's name; null when it is gone.
  String? name;

  bool isMe;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CollaborationParticipant &&
          other.id == id &&
          other.type == type &&
          other.role == role &&
          other.name == name &&
          other.isMe == isMe;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (type.hashCode) +
      (role.hashCode) +
      (name == null ? 0 : name!.hashCode) +
      (isMe.hashCode);

  @override
  String toString() =>
      'CollaborationParticipant[id=$id, type=$type, role=$role, name=$name, isMe=$isMe]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'type'] = this.type;
    json[r'role'] = this.role;
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    json[r'isMe'] = this.isMe;
    return json;
  }

  /// Returns a new [CollaborationParticipant] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CollaborationParticipant? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CollaborationParticipant[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CollaborationParticipant[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CollaborationParticipant(
        id: mapValueOfType<int>(json, r'id')!,
        type: CollaborationParticipantTypeEnum.fromJson(json[r'type'])!,
        role: CollaborationParticipantRoleEnum.fromJson(json[r'role'])!,
        name: mapValueOfType<String>(json, r'name'),
        isMe: mapValueOfType<bool>(json, r'isMe')!,
      );
    }
    return null;
  }

  static List<CollaborationParticipant> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationParticipant>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationParticipant.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CollaborationParticipant> mapFromJson(dynamic json) {
    final map = <String, CollaborationParticipant>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CollaborationParticipant.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CollaborationParticipant-objects as value to a dart map
  static Map<String, List<CollaborationParticipant>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CollaborationParticipant>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CollaborationParticipant.listFromJson(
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
    'type',
    'role',
    'name',
    'isMe',
  };
}

class CollaborationParticipantTypeEnum {
  /// Instantiate a new enum with the provided [value].
  const CollaborationParticipantTypeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const user = CollaborationParticipantTypeEnum._(r'user');
  static const group = CollaborationParticipantTypeEnum._(r'group');
  static const custom = CollaborationParticipantTypeEnum._(r'custom');

  /// List of all possible values in this [enum][CollaborationParticipantTypeEnum].
  static const values = <CollaborationParticipantTypeEnum>[
    user,
    group,
    custom,
  ];

  static CollaborationParticipantTypeEnum? fromJson(dynamic value) =>
      CollaborationParticipantTypeEnumTypeTransformer().decode(value);

  static List<CollaborationParticipantTypeEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationParticipantTypeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationParticipantTypeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [CollaborationParticipantTypeEnum] to String,
/// and [decode] dynamic data back to [CollaborationParticipantTypeEnum].
class CollaborationParticipantTypeEnumTypeTransformer {
  factory CollaborationParticipantTypeEnumTypeTransformer() =>
      _instance ??= const CollaborationParticipantTypeEnumTypeTransformer._();

  const CollaborationParticipantTypeEnumTypeTransformer._();

  String encode(CollaborationParticipantTypeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a CollaborationParticipantTypeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  CollaborationParticipantTypeEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'user':
          return CollaborationParticipantTypeEnum.user;
        case r'group':
          return CollaborationParticipantTypeEnum.group;
        case r'custom':
          return CollaborationParticipantTypeEnum.custom;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [CollaborationParticipantTypeEnumTypeTransformer] instance.
  static CollaborationParticipantTypeEnumTypeTransformer? _instance;
}

class CollaborationParticipantRoleEnum {
  /// Instantiate a new enum with the provided [value].
  const CollaborationParticipantRoleEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const standard = CollaborationParticipantRoleEnum._(r'standard');
  static const observer = CollaborationParticipantRoleEnum._(r'observer');
  static const owner = CollaborationParticipantRoleEnum._(r'owner');
  static const approver = CollaborationParticipantRoleEnum._(r'approver');
  static const author = CollaborationParticipantRoleEnum._(r'author');
  static const custom = CollaborationParticipantRoleEnum._(r'custom');

  /// List of all possible values in this [enum][CollaborationParticipantRoleEnum].
  static const values = <CollaborationParticipantRoleEnum>[
    standard,
    observer,
    owner,
    approver,
    author,
    custom,
  ];

  static CollaborationParticipantRoleEnum? fromJson(dynamic value) =>
      CollaborationParticipantRoleEnumTypeTransformer().decode(value);

  static List<CollaborationParticipantRoleEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationParticipantRoleEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationParticipantRoleEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [CollaborationParticipantRoleEnum] to String,
/// and [decode] dynamic data back to [CollaborationParticipantRoleEnum].
class CollaborationParticipantRoleEnumTypeTransformer {
  factory CollaborationParticipantRoleEnumTypeTransformer() =>
      _instance ??= const CollaborationParticipantRoleEnumTypeTransformer._();

  const CollaborationParticipantRoleEnumTypeTransformer._();

  String encode(CollaborationParticipantRoleEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a CollaborationParticipantRoleEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  CollaborationParticipantRoleEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'standard':
          return CollaborationParticipantRoleEnum.standard;
        case r'observer':
          return CollaborationParticipantRoleEnum.observer;
        case r'owner':
          return CollaborationParticipantRoleEnum.owner;
        case r'approver':
          return CollaborationParticipantRoleEnum.approver;
        case r'author':
          return CollaborationParticipantRoleEnum.author;
        case r'custom':
          return CollaborationParticipantRoleEnum.custom;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [CollaborationParticipantRoleEnumTypeTransformer] instance.
  static CollaborationParticipantRoleEnumTypeTransformer? _instance;
}
