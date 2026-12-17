//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class OperationsDetail {
  /// Returns a new [OperationsDetail] instance.
  OperationsDetail({
    required this.operation,
    required this.inputSchema,
    required this.outputSchema,
  });

  OperationsOperation operation;

  /// The JSON Schema of the input, as JSON.
  String inputSchema;

  /// The JSON Schema of the answer, as JSON.
  String outputSchema;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OperationsDetail &&
          other.operation == operation &&
          other.inputSchema == inputSchema &&
          other.outputSchema == outputSchema;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (operation.hashCode) + (inputSchema.hashCode) + (outputSchema.hashCode);

  @override
  String toString() =>
      'OperationsDetail[operation=$operation, inputSchema=$inputSchema, outputSchema=$outputSchema]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'operation'] = this.operation;
    json[r'inputSchema'] = this.inputSchema;
    json[r'outputSchema'] = this.outputSchema;
    return json;
  }

  /// Returns a new [OperationsDetail] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static OperationsDetail? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "OperationsDetail[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "OperationsDetail[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return OperationsDetail(
        operation: OperationsOperation.fromJson(json[r'operation'])!,
        inputSchema: mapValueOfType<String>(json, r'inputSchema')!,
        outputSchema: mapValueOfType<String>(json, r'outputSchema')!,
      );
    }
    return null;
  }

  static List<OperationsDetail> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <OperationsDetail>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OperationsDetail.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, OperationsDetail> mapFromJson(dynamic json) {
    final map = <String, OperationsDetail>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = OperationsDetail.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of OperationsDetail-objects as value to a dart map
  static Map<String, List<OperationsDetail>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<OperationsDetail>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = OperationsDetail.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'operation',
    'inputSchema',
    'outputSchema',
  };
}
