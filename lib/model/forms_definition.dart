//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class FormsDefinition {
  /// Returns a new [FormsDefinition] instance.
  FormsDefinition({
    required this.nodeId,
    required this.objectId,
    required this.name,
    required this.classIdentifier,
    required this.collectorType,
    required this.anonymous,
    required this.handling,
    required this.apiSubmittable,
    this.fields = const [],
    required this.schema,
  });

  int nodeId;

  int objectId;

  String name;

  String classIdentifier;

  /// collect.ini: feedback, poll, form ...
  String collectorType;

  /// Anonymous users may submit it.
  bool anonymous;

  /// unique: one submission per user; overwrite: a new one replaces it.
  FormsDefinitionHandlingEnum handling;

  /// false: a required field of the form is hidden by graphql.ini (HiddenFieldList[], HiddenDatatypeList[]), so the API cannot submit it; formsSubmit answers 409 not_api_submittable.
  bool apiSubmittable;

  List<FormsField> fields;

  /// The JSON Schema (draft 2020-12) of the values of a submission.
  Object schema;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FormsDefinition &&
          other.nodeId == nodeId &&
          other.objectId == objectId &&
          other.name == name &&
          other.classIdentifier == classIdentifier &&
          other.collectorType == collectorType &&
          other.anonymous == anonymous &&
          other.handling == handling &&
          other.apiSubmittable == apiSubmittable &&
          _deepEquality.equals(other.fields, fields) &&
          other.schema == schema;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (objectId.hashCode) +
      (name.hashCode) +
      (classIdentifier.hashCode) +
      (collectorType.hashCode) +
      (anonymous.hashCode) +
      (handling.hashCode) +
      (apiSubmittable.hashCode) +
      (fields.hashCode) +
      (schema.hashCode);

  @override
  String toString() =>
      'FormsDefinition[nodeId=$nodeId, objectId=$objectId, name=$name, classIdentifier=$classIdentifier, collectorType=$collectorType, anonymous=$anonymous, handling=$handling, apiSubmittable=$apiSubmittable, fields=$fields, schema=$schema]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'objectId'] = this.objectId;
    json[r'name'] = this.name;
    json[r'classIdentifier'] = this.classIdentifier;
    json[r'collectorType'] = this.collectorType;
    json[r'anonymous'] = this.anonymous;
    json[r'handling'] = this.handling;
    json[r'apiSubmittable'] = this.apiSubmittable;
    json[r'fields'] = this.fields;
    json[r'schema'] = this.schema;
    return json;
  }

  /// Returns a new [FormsDefinition] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static FormsDefinition? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "FormsDefinition[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "FormsDefinition[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return FormsDefinition(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        objectId: mapValueOfType<int>(json, r'objectId')!,
        name: mapValueOfType<String>(json, r'name')!,
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier')!,
        collectorType: mapValueOfType<String>(json, r'collectorType')!,
        anonymous: mapValueOfType<bool>(json, r'anonymous')!,
        handling: FormsDefinitionHandlingEnum.fromJson(json[r'handling'])!,
        apiSubmittable: mapValueOfType<bool>(json, r'apiSubmittable')!,
        fields: FormsField.listFromJson(json[r'fields']),
        schema: mapValueOfType<Object>(json, r'schema')!,
      );
    }
    return null;
  }

  static List<FormsDefinition> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <FormsDefinition>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FormsDefinition.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, FormsDefinition> mapFromJson(dynamic json) {
    final map = <String, FormsDefinition>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = FormsDefinition.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of FormsDefinition-objects as value to a dart map
  static Map<String, List<FormsDefinition>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<FormsDefinition>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = FormsDefinition.listFromJson(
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
    'classIdentifier',
    'collectorType',
    'anonymous',
    'handling',
    'apiSubmittable',
    'fields',
    'schema',
  };
}

/// unique: one submission per user; overwrite: a new one replaces it.
class FormsDefinitionHandlingEnum {
  /// Instantiate a new enum with the provided [value].
  const FormsDefinitionHandlingEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const multiple = FormsDefinitionHandlingEnum._(r'multiple');
  static const unique = FormsDefinitionHandlingEnum._(r'unique');
  static const overwrite = FormsDefinitionHandlingEnum._(r'overwrite');

  /// List of all possible values in this [enum][FormsDefinitionHandlingEnum].
  static const values = <FormsDefinitionHandlingEnum>[
    multiple,
    unique,
    overwrite,
  ];

  static FormsDefinitionHandlingEnum? fromJson(dynamic value) =>
      FormsDefinitionHandlingEnumTypeTransformer().decode(value);

  static List<FormsDefinitionHandlingEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <FormsDefinitionHandlingEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FormsDefinitionHandlingEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [FormsDefinitionHandlingEnum] to String,
/// and [decode] dynamic data back to [FormsDefinitionHandlingEnum].
class FormsDefinitionHandlingEnumTypeTransformer {
  factory FormsDefinitionHandlingEnumTypeTransformer() =>
      _instance ??= const FormsDefinitionHandlingEnumTypeTransformer._();

  const FormsDefinitionHandlingEnumTypeTransformer._();

  String encode(FormsDefinitionHandlingEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a FormsDefinitionHandlingEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  FormsDefinitionHandlingEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'multiple':
          return FormsDefinitionHandlingEnum.multiple;
        case r'unique':
          return FormsDefinitionHandlingEnum.unique;
        case r'overwrite':
          return FormsDefinitionHandlingEnum.overwrite;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [FormsDefinitionHandlingEnumTypeTransformer] instance.
  static FormsDefinitionHandlingEnumTypeTransformer? _instance;
}
