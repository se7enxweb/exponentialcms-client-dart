//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsRelation {
  /// Returns a new [ObjectsRelation] instance.
  ObjectsRelation({
    required this.objectId,
    required this.mainNodeId,
    required this.name,
    required this.classIdentifier,
    required this.direction,
    this.kinds = const [],
    required this.attribute,
  });

  int objectId;

  int? mainNodeId;

  String name;

  String classIdentifier;

  /// out: this object relates to it; in: it relates to this object.
  ObjectsRelationDirectionEnum direction;

  List<ObjectsRelationKindsEnum> kinds;

  /// The attribute of an attribute relation (on the relating object).
  String? attribute;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsRelation &&
          other.objectId == objectId &&
          other.mainNodeId == mainNodeId &&
          other.name == name &&
          other.classIdentifier == classIdentifier &&
          other.direction == direction &&
          _deepEquality.equals(other.kinds, kinds) &&
          other.attribute == attribute;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) +
      (mainNodeId == null ? 0 : mainNodeId!.hashCode) +
      (name.hashCode) +
      (classIdentifier.hashCode) +
      (direction.hashCode) +
      (kinds.hashCode) +
      (attribute == null ? 0 : attribute!.hashCode);

  @override
  String toString() =>
      'ObjectsRelation[objectId=$objectId, mainNodeId=$mainNodeId, name=$name, classIdentifier=$classIdentifier, direction=$direction, kinds=$kinds, attribute=$attribute]';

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
    json[r'direction'] = this.direction;
    json[r'kinds'] = this.kinds;
    if (this.attribute != null) {
      json[r'attribute'] = this.attribute;
    } else {
      json[r'attribute'] = null;
    }
    return json;
  }

  /// Returns a new [ObjectsRelation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ObjectsRelation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ObjectsRelation[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ObjectsRelation[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ObjectsRelation(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        mainNodeId: mapValueOfType<int>(json, r'mainNodeId'),
        name: mapValueOfType<String>(json, r'name')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        direction: ObjectsRelationDirectionEnum.fromJson(json[r'direction'])!,
        kinds: ObjectsRelationKindsEnum.listFromJson(json[r'kinds']),
        attribute: mapValueOfType<String>(json, r'attribute'),
      );
    }
    return null;
  }

  static List<ObjectsRelation> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsRelation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsRelation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ObjectsRelation> mapFromJson(dynamic json) {
    final map = <String, ObjectsRelation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ObjectsRelation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ObjectsRelation-objects as value to a dart map
  static Map<String, List<ObjectsRelation>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ObjectsRelation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ObjectsRelation.listFromJson(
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
    'direction',
    'kinds',
    'attribute',
  };
}

/// out: this object relates to it; in: it relates to this object.
class ObjectsRelationDirectionEnum {
  /// Instantiate a new enum with the provided [value].
  const ObjectsRelationDirectionEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const out_ = ObjectsRelationDirectionEnum._(r'out');
  static const in_ = ObjectsRelationDirectionEnum._(r'in');

  /// List of all possible values in this [enum][ObjectsRelationDirectionEnum].
  static const values = <ObjectsRelationDirectionEnum>[
    out_,
    in_,
  ];

  static ObjectsRelationDirectionEnum? fromJson(dynamic value) =>
      ObjectsRelationDirectionEnumTypeTransformer().decode(value);

  static List<ObjectsRelationDirectionEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsRelationDirectionEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsRelationDirectionEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ObjectsRelationDirectionEnum] to String,
/// and [decode] dynamic data back to [ObjectsRelationDirectionEnum].
class ObjectsRelationDirectionEnumTypeTransformer {
  factory ObjectsRelationDirectionEnumTypeTransformer() =>
      _instance ??= const ObjectsRelationDirectionEnumTypeTransformer._();

  const ObjectsRelationDirectionEnumTypeTransformer._();

  String encode(ObjectsRelationDirectionEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ObjectsRelationDirectionEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ObjectsRelationDirectionEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'out':
          return ObjectsRelationDirectionEnum.out_;
        case r'in':
          return ObjectsRelationDirectionEnum.in_;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ObjectsRelationDirectionEnumTypeTransformer] instance.
  static ObjectsRelationDirectionEnumTypeTransformer? _instance;
}

class ObjectsRelationKindsEnum {
  /// Instantiate a new enum with the provided [value].
  const ObjectsRelationKindsEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const common = ObjectsRelationKindsEnum._(r'common');
  static const embed = ObjectsRelationKindsEnum._(r'embed');
  static const link = ObjectsRelationKindsEnum._(r'link');
  static const attribute = ObjectsRelationKindsEnum._(r'attribute');

  /// List of all possible values in this [enum][ObjectsRelationKindsEnum].
  static const values = <ObjectsRelationKindsEnum>[
    common,
    embed,
    link,
    attribute,
  ];

  static ObjectsRelationKindsEnum? fromJson(dynamic value) =>
      ObjectsRelationKindsEnumTypeTransformer().decode(value);

  static List<ObjectsRelationKindsEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsRelationKindsEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsRelationKindsEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ObjectsRelationKindsEnum] to String,
/// and [decode] dynamic data back to [ObjectsRelationKindsEnum].
class ObjectsRelationKindsEnumTypeTransformer {
  factory ObjectsRelationKindsEnumTypeTransformer() =>
      _instance ??= const ObjectsRelationKindsEnumTypeTransformer._();

  const ObjectsRelationKindsEnumTypeTransformer._();

  String encode(ObjectsRelationKindsEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ObjectsRelationKindsEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ObjectsRelationKindsEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'common':
          return ObjectsRelationKindsEnum.common;
        case r'embed':
          return ObjectsRelationKindsEnum.embed;
        case r'link':
          return ObjectsRelationKindsEnum.link;
        case r'attribute':
          return ObjectsRelationKindsEnum.attribute;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ObjectsRelationKindsEnumTypeTransformer] instance.
  static ObjectsRelationKindsEnumTypeTransformer? _instance;
}
