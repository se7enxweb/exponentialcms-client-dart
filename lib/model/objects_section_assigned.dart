//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsSectionAssigned {
  /// Returns a new [ObjectsSectionAssigned] instance.
  ObjectsSectionAssigned({
    required this.sectionId,
    required this.nodeId,
    required this.objectId,
    required this.scope,
  });

  int sectionId;

  int nodeId;

  int objectId;

  ObjectsSectionAssignedScopeEnum scope;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsSectionAssigned &&
          other.sectionId == sectionId &&
          other.nodeId == nodeId &&
          other.objectId == objectId &&
          other.scope == scope;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (sectionId.hashCode) +
      (nodeId.hashCode) +
      (objectId.hashCode) +
      (scope.hashCode);

  @override
  String toString() =>
      'ObjectsSectionAssigned[sectionId=$sectionId, nodeId=$nodeId, objectId=$objectId, scope=$scope]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'sectionId'] = this.sectionId;
    json[r'nodeId'] = this.nodeId;
    json[r'objectId'] = this.objectId;
    json[r'scope'] = this.scope;
    return json;
  }

  /// Returns a new [ObjectsSectionAssigned] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ObjectsSectionAssigned? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ObjectsSectionAssigned[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ObjectsSectionAssigned[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ObjectsSectionAssigned(
        sectionId: mapValueOfType<int>(json, r'sectionId')!,
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        objectId: mapValueOfType<int>(json, r'objectId')!,
        scope: ObjectsSectionAssignedScopeEnum.fromJson(json[r'scope'])!,
      );
    }
    return null;
  }

  static List<ObjectsSectionAssigned> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsSectionAssigned>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsSectionAssigned.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ObjectsSectionAssigned> mapFromJson(dynamic json) {
    final map = <String, ObjectsSectionAssigned>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ObjectsSectionAssigned.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ObjectsSectionAssigned-objects as value to a dart map
  static Map<String, List<ObjectsSectionAssigned>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ObjectsSectionAssigned>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ObjectsSectionAssigned.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'sectionId',
    'nodeId',
    'objectId',
    'scope',
  };
}

class ObjectsSectionAssignedScopeEnum {
  /// Instantiate a new enum with the provided [value].
  const ObjectsSectionAssignedScopeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const subtree = ObjectsSectionAssignedScopeEnum._(r'subtree');
  static const inherited = ObjectsSectionAssignedScopeEnum._(r'inherited');
  static const object = ObjectsSectionAssignedScopeEnum._(r'object');

  /// List of all possible values in this [enum][ObjectsSectionAssignedScopeEnum].
  static const values = <ObjectsSectionAssignedScopeEnum>[
    subtree,
    inherited,
    object,
  ];

  static ObjectsSectionAssignedScopeEnum? fromJson(dynamic value) =>
      ObjectsSectionAssignedScopeEnumTypeTransformer().decode(value);

  static List<ObjectsSectionAssignedScopeEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsSectionAssignedScopeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsSectionAssignedScopeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ObjectsSectionAssignedScopeEnum] to String,
/// and [decode] dynamic data back to [ObjectsSectionAssignedScopeEnum].
class ObjectsSectionAssignedScopeEnumTypeTransformer {
  factory ObjectsSectionAssignedScopeEnumTypeTransformer() =>
      _instance ??= const ObjectsSectionAssignedScopeEnumTypeTransformer._();

  const ObjectsSectionAssignedScopeEnumTypeTransformer._();

  String encode(ObjectsSectionAssignedScopeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ObjectsSectionAssignedScopeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ObjectsSectionAssignedScopeEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'subtree':
          return ObjectsSectionAssignedScopeEnum.subtree;
        case r'inherited':
          return ObjectsSectionAssignedScopeEnum.inherited;
        case r'object':
          return ObjectsSectionAssignedScopeEnum.object;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ObjectsSectionAssignedScopeEnumTypeTransformer] instance.
  static ObjectsSectionAssignedScopeEnumTypeTransformer? _instance;
}
