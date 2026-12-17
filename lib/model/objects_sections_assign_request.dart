//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsSectionsAssignRequest {
  /// Returns a new [ObjectsSectionsAssignRequest] instance.
  ObjectsSectionsAssignRequest({
    required this.nodeId,
    this.scope,
  });

  /// Minimum value: 1
  int nodeId;

  /// subtree: everything below; inherited: below, where it has the section of the node; object: the node's object only.
  ObjectsSectionsAssignRequestScopeEnum? scope;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsSectionsAssignRequest &&
          other.nodeId == nodeId &&
          other.scope == scope;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) + (scope == null ? 0 : scope!.hashCode);

  @override
  String toString() =>
      'ObjectsSectionsAssignRequest[nodeId=$nodeId, scope=$scope]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    if (this.scope != null) {
      json[r'scope'] = this.scope;
    } else {
      json[r'scope'] = null;
    }
    return json;
  }

  /// Returns a new [ObjectsSectionsAssignRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ObjectsSectionsAssignRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ObjectsSectionsAssignRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ObjectsSectionsAssignRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ObjectsSectionsAssignRequest(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        scope: ObjectsSectionsAssignRequestScopeEnum.fromJson(json[r'scope']),
      );
    }
    return null;
  }

  static List<ObjectsSectionsAssignRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsSectionsAssignRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsSectionsAssignRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ObjectsSectionsAssignRequest> mapFromJson(dynamic json) {
    final map = <String, ObjectsSectionsAssignRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ObjectsSectionsAssignRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ObjectsSectionsAssignRequest-objects as value to a dart map
  static Map<String, List<ObjectsSectionsAssignRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ObjectsSectionsAssignRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ObjectsSectionsAssignRequest.listFromJson(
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
  };
}

/// subtree: everything below; inherited: below, where it has the section of the node; object: the node's object only.
class ObjectsSectionsAssignRequestScopeEnum {
  /// Instantiate a new enum with the provided [value].
  const ObjectsSectionsAssignRequestScopeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const subtree = ObjectsSectionsAssignRequestScopeEnum._(r'subtree');
  static const inherited =
      ObjectsSectionsAssignRequestScopeEnum._(r'inherited');
  static const object = ObjectsSectionsAssignRequestScopeEnum._(r'object');

  /// List of all possible values in this [enum][ObjectsSectionsAssignRequestScopeEnum].
  static const values = <ObjectsSectionsAssignRequestScopeEnum>[
    subtree,
    inherited,
    object,
  ];

  static ObjectsSectionsAssignRequestScopeEnum? fromJson(dynamic value) =>
      ObjectsSectionsAssignRequestScopeEnumTypeTransformer().decode(value);

  static List<ObjectsSectionsAssignRequestScopeEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsSectionsAssignRequestScopeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsSectionsAssignRequestScopeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ObjectsSectionsAssignRequestScopeEnum] to String,
/// and [decode] dynamic data back to [ObjectsSectionsAssignRequestScopeEnum].
class ObjectsSectionsAssignRequestScopeEnumTypeTransformer {
  factory ObjectsSectionsAssignRequestScopeEnumTypeTransformer() =>
      _instance ??=
          const ObjectsSectionsAssignRequestScopeEnumTypeTransformer._();

  const ObjectsSectionsAssignRequestScopeEnumTypeTransformer._();

  String encode(ObjectsSectionsAssignRequestScopeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ObjectsSectionsAssignRequestScopeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ObjectsSectionsAssignRequestScopeEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'subtree':
          return ObjectsSectionsAssignRequestScopeEnum.subtree;
        case r'inherited':
          return ObjectsSectionsAssignRequestScopeEnum.inherited;
        case r'object':
          return ObjectsSectionsAssignRequestScopeEnum.object;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ObjectsSectionsAssignRequestScopeEnumTypeTransformer] instance.
  static ObjectsSectionsAssignRequestScopeEnumTypeTransformer? _instance;
}
