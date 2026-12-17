//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsRestored {
  /// Returns a new [ObjectsRestored] instance.
  ObjectsRestored({
    required this.objectId,
    required this.status,
    required this.mainNodeId,
  });

  int objectId;

  /// done; waiting: a workflow of the operation holds it (approval, a later time); cancelled: a workflow refused it.
  ObjectsRestoredStatusEnum status;

  int? mainNodeId;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsRestored &&
          other.objectId == objectId &&
          other.status == status &&
          other.mainNodeId == mainNodeId;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) +
      (status.hashCode) +
      (mainNodeId == null ? 0 : mainNodeId!.hashCode);

  @override
  String toString() =>
      'ObjectsRestored[objectId=$objectId, status=$status, mainNodeId=$mainNodeId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    json[r'status'] = this.status;
    if (this.mainNodeId != null) {
      json[r'mainNodeId'] = this.mainNodeId;
    } else {
      json[r'mainNodeId'] = null;
    }
    return json;
  }

  /// Returns a new [ObjectsRestored] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ObjectsRestored? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ObjectsRestored[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ObjectsRestored[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ObjectsRestored(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        status: ObjectsRestoredStatusEnum.fromJson(json[r'status'])!,
        mainNodeId: mapValueOfType<int>(json, r'mainNodeId'),
      );
    }
    return null;
  }

  static List<ObjectsRestored> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsRestored>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsRestored.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ObjectsRestored> mapFromJson(dynamic json) {
    final map = <String, ObjectsRestored>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ObjectsRestored.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ObjectsRestored-objects as value to a dart map
  static Map<String, List<ObjectsRestored>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ObjectsRestored>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ObjectsRestored.listFromJson(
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
    'status',
    'mainNodeId',
  };
}

/// done; waiting: a workflow of the operation holds it (approval, a later time); cancelled: a workflow refused it.
class ObjectsRestoredStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const ObjectsRestoredStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const done = ObjectsRestoredStatusEnum._(r'done');
  static const waiting = ObjectsRestoredStatusEnum._(r'waiting');
  static const cancelled = ObjectsRestoredStatusEnum._(r'cancelled');

  /// List of all possible values in this [enum][ObjectsRestoredStatusEnum].
  static const values = <ObjectsRestoredStatusEnum>[
    done,
    waiting,
    cancelled,
  ];

  static ObjectsRestoredStatusEnum? fromJson(dynamic value) =>
      ObjectsRestoredStatusEnumTypeTransformer().decode(value);

  static List<ObjectsRestoredStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsRestoredStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsRestoredStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ObjectsRestoredStatusEnum] to String,
/// and [decode] dynamic data back to [ObjectsRestoredStatusEnum].
class ObjectsRestoredStatusEnumTypeTransformer {
  factory ObjectsRestoredStatusEnumTypeTransformer() =>
      _instance ??= const ObjectsRestoredStatusEnumTypeTransformer._();

  const ObjectsRestoredStatusEnumTypeTransformer._();

  String encode(ObjectsRestoredStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ObjectsRestoredStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ObjectsRestoredStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'done':
          return ObjectsRestoredStatusEnum.done;
        case r'waiting':
          return ObjectsRestoredStatusEnum.waiting;
        case r'cancelled':
          return ObjectsRestoredStatusEnum.cancelled;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ObjectsRestoredStatusEnumTypeTransformer] instance.
  static ObjectsRestoredStatusEnumTypeTransformer? _instance;
}
