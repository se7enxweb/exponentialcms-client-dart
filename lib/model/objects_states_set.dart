//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsStatesSet {
  /// Returns a new [ObjectsStatesSet] instance.
  ObjectsStatesSet({
    required this.objectId,
    required this.status,
    this.items = const [],
  });

  int objectId;

  /// done; waiting: a workflow of the operation holds it (approval, a later time); cancelled: a workflow refused it.
  ObjectsStatesSetStatusEnum status;

  /// The states after the change.
  List<ObjectsState> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsStatesSet &&
          other.objectId == objectId &&
          other.status == status &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) + (status.hashCode) + (items.hashCode);

  @override
  String toString() =>
      'ObjectsStatesSet[objectId=$objectId, status=$status, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    json[r'status'] = this.status;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [ObjectsStatesSet] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ObjectsStatesSet? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ObjectsStatesSet[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ObjectsStatesSet[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ObjectsStatesSet(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        status: ObjectsStatesSetStatusEnum.fromJson(json[r'status'])!,
        items: ObjectsState.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<ObjectsStatesSet> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsStatesSet>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsStatesSet.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ObjectsStatesSet> mapFromJson(dynamic json) {
    final map = <String, ObjectsStatesSet>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ObjectsStatesSet.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ObjectsStatesSet-objects as value to a dart map
  static Map<String, List<ObjectsStatesSet>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ObjectsStatesSet>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ObjectsStatesSet.listFromJson(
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
    'items',
  };
}

/// done; waiting: a workflow of the operation holds it (approval, a later time); cancelled: a workflow refused it.
class ObjectsStatesSetStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const ObjectsStatesSetStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const done = ObjectsStatesSetStatusEnum._(r'done');
  static const waiting = ObjectsStatesSetStatusEnum._(r'waiting');
  static const cancelled = ObjectsStatesSetStatusEnum._(r'cancelled');

  /// List of all possible values in this [enum][ObjectsStatesSetStatusEnum].
  static const values = <ObjectsStatesSetStatusEnum>[
    done,
    waiting,
    cancelled,
  ];

  static ObjectsStatesSetStatusEnum? fromJson(dynamic value) =>
      ObjectsStatesSetStatusEnumTypeTransformer().decode(value);

  static List<ObjectsStatesSetStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsStatesSetStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsStatesSetStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ObjectsStatesSetStatusEnum] to String,
/// and [decode] dynamic data back to [ObjectsStatesSetStatusEnum].
class ObjectsStatesSetStatusEnumTypeTransformer {
  factory ObjectsStatesSetStatusEnumTypeTransformer() =>
      _instance ??= const ObjectsStatesSetStatusEnumTypeTransformer._();

  const ObjectsStatesSetStatusEnumTypeTransformer._();

  String encode(ObjectsStatesSetStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ObjectsStatesSetStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ObjectsStatesSetStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'done':
          return ObjectsStatesSetStatusEnum.done;
        case r'waiting':
          return ObjectsStatesSetStatusEnum.waiting;
        case r'cancelled':
          return ObjectsStatesSetStatusEnum.cancelled;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ObjectsStatesSetStatusEnumTypeTransformer] instance.
  static ObjectsStatesSetStatusEnumTypeTransformer? _instance;
}
