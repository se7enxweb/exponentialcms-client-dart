//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class OperationsOperation {
  /// Returns a new [OperationsOperation] instance.
  OperationsOperation({
    required this.id,
    required this.set_,
    required this.kind,
    required this.method,
    required this.path,
    required this.graphqlField,
    required this.summary,
    required this.scope,
    required this.deprecated,
    this.events = const [],
  });

  String id;

  String set_;

  OperationsOperationKindEnum kind;

  OperationsOperationMethodEnum method;

  /// Below /api/content/v1.
  String path;

  /// The root field of the GraphQL API: Query.`<name>` or Mutation.`<name>`.
  String graphqlField;

  String summary;

  /// The API key scope it needs.
  String scope;

  /// Why it is deprecated; null when it is not.
  String? deprecated;

  List<String> events;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OperationsOperation &&
          other.id == id &&
          other.set_ == set_ &&
          other.kind == kind &&
          other.method == method &&
          other.path == path &&
          other.graphqlField == graphqlField &&
          other.summary == summary &&
          other.scope == scope &&
          other.deprecated == deprecated &&
          _deepEquality.equals(other.events, events);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (set_.hashCode) +
      (kind.hashCode) +
      (method.hashCode) +
      (path.hashCode) +
      (graphqlField.hashCode) +
      (summary.hashCode) +
      (scope.hashCode) +
      (deprecated == null ? 0 : deprecated!.hashCode) +
      (events.hashCode);

  @override
  String toString() =>
      'OperationsOperation[id=$id, set_=$set_, kind=$kind, method=$method, path=$path, graphqlField=$graphqlField, summary=$summary, scope=$scope, deprecated=$deprecated, events=$events]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'set'] = this.set_;
    json[r'kind'] = this.kind;
    json[r'method'] = this.method;
    json[r'path'] = this.path;
    json[r'graphqlField'] = this.graphqlField;
    json[r'summary'] = this.summary;
    json[r'scope'] = this.scope;
    if (this.deprecated != null) {
      json[r'deprecated'] = this.deprecated;
    } else {
      json[r'deprecated'] = null;
    }
    json[r'events'] = this.events;
    return json;
  }

  /// Returns a new [OperationsOperation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static OperationsOperation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "OperationsOperation[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "OperationsOperation[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return OperationsOperation(
        id: mapValueOfType<String>(json, r'id')!,
        set_: mapValueOfType<String>(json, r'set')!,
        kind: OperationsOperationKindEnum.fromJson(json[r'kind'])!,
        method: OperationsOperationMethodEnum.fromJson(json[r'method'])!,
        path: mapValueOfType<String>(json, r'path')!,
        graphqlField: mapValueOfType<String>(json, r'graphqlField')!,
        summary: mapValueOfType<String>(json, r'summary')!,
        scope: mapValueOfType<String>(json, r'scope')!,
        deprecated: mapValueOfType<String>(json, r'deprecated'),
        events: json[r'events'] is Iterable
            ? (json[r'events'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<OperationsOperation> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <OperationsOperation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OperationsOperation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, OperationsOperation> mapFromJson(dynamic json) {
    final map = <String, OperationsOperation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = OperationsOperation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of OperationsOperation-objects as value to a dart map
  static Map<String, List<OperationsOperation>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<OperationsOperation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = OperationsOperation.listFromJson(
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
    'set',
    'kind',
    'method',
    'path',
    'graphqlField',
    'summary',
    'scope',
    'deprecated',
    'events',
  };
}

class OperationsOperationKindEnum {
  /// Instantiate a new enum with the provided [value].
  const OperationsOperationKindEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const query = OperationsOperationKindEnum._(r'query');
  static const mutation = OperationsOperationKindEnum._(r'mutation');

  /// List of all possible values in this [enum][OperationsOperationKindEnum].
  static const values = <OperationsOperationKindEnum>[
    query,
    mutation,
  ];

  static OperationsOperationKindEnum? fromJson(dynamic value) =>
      OperationsOperationKindEnumTypeTransformer().decode(value);

  static List<OperationsOperationKindEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <OperationsOperationKindEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OperationsOperationKindEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [OperationsOperationKindEnum] to String,
/// and [decode] dynamic data back to [OperationsOperationKindEnum].
class OperationsOperationKindEnumTypeTransformer {
  factory OperationsOperationKindEnumTypeTransformer() =>
      _instance ??= const OperationsOperationKindEnumTypeTransformer._();

  const OperationsOperationKindEnumTypeTransformer._();

  String encode(OperationsOperationKindEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a OperationsOperationKindEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  OperationsOperationKindEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'query':
          return OperationsOperationKindEnum.query;
        case r'mutation':
          return OperationsOperationKindEnum.mutation;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [OperationsOperationKindEnumTypeTransformer] instance.
  static OperationsOperationKindEnumTypeTransformer? _instance;
}

class OperationsOperationMethodEnum {
  /// Instantiate a new enum with the provided [value].
  const OperationsOperationMethodEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const GET = OperationsOperationMethodEnum._(r'GET');
  static const POST = OperationsOperationMethodEnum._(r'POST');
  static const PUT = OperationsOperationMethodEnum._(r'PUT');
  static const PATCH = OperationsOperationMethodEnum._(r'PATCH');
  static const DELETE = OperationsOperationMethodEnum._(r'DELETE');

  /// List of all possible values in this [enum][OperationsOperationMethodEnum].
  static const values = <OperationsOperationMethodEnum>[
    GET,
    POST,
    PUT,
    PATCH,
    DELETE,
  ];

  static OperationsOperationMethodEnum? fromJson(dynamic value) =>
      OperationsOperationMethodEnumTypeTransformer().decode(value);

  static List<OperationsOperationMethodEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <OperationsOperationMethodEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OperationsOperationMethodEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [OperationsOperationMethodEnum] to String,
/// and [decode] dynamic data back to [OperationsOperationMethodEnum].
class OperationsOperationMethodEnumTypeTransformer {
  factory OperationsOperationMethodEnumTypeTransformer() =>
      _instance ??= const OperationsOperationMethodEnumTypeTransformer._();

  const OperationsOperationMethodEnumTypeTransformer._();

  String encode(OperationsOperationMethodEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a OperationsOperationMethodEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  OperationsOperationMethodEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'GET':
          return OperationsOperationMethodEnum.GET;
        case r'POST':
          return OperationsOperationMethodEnum.POST;
        case r'PUT':
          return OperationsOperationMethodEnum.PUT;
        case r'PATCH':
          return OperationsOperationMethodEnum.PATCH;
        case r'DELETE':
          return OperationsOperationMethodEnum.DELETE;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [OperationsOperationMethodEnumTypeTransformer] instance.
  static OperationsOperationMethodEnumTypeTransformer? _instance;
}
