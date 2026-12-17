//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WorkflowsTrigger {
  /// Returns a new [WorkflowsTrigger] instance.
  WorkflowsTrigger({
    required this.id,
    required this.module,
    required this.function_,
    required this.connect,
    required this.name,
    required this.label,
    required this.workflowId,
    required this.workflowName,
  });

  int id;

  String module;

  String function_;

  WorkflowsTriggerConnectEnum connect;

  String name;

  String label;

  int workflowId;

  /// null: the workflow is gone.
  String? workflowName;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkflowsTrigger &&
          other.id == id &&
          other.module == module &&
          other.function_ == function_ &&
          other.connect == connect &&
          other.name == name &&
          other.label == label &&
          other.workflowId == workflowId &&
          other.workflowName == workflowName;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (module.hashCode) +
      (function_.hashCode) +
      (connect.hashCode) +
      (name.hashCode) +
      (label.hashCode) +
      (workflowId.hashCode) +
      (workflowName == null ? 0 : workflowName!.hashCode);

  @override
  String toString() =>
      'WorkflowsTrigger[id=$id, module=$module, function_=$function_, connect=$connect, name=$name, label=$label, workflowId=$workflowId, workflowName=$workflowName]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'module'] = this.module;
    json[r'function'] = this.function_;
    json[r'connect'] = this.connect;
    json[r'name'] = this.name;
    json[r'label'] = this.label;
    json[r'workflowId'] = this.workflowId;
    if (this.workflowName != null) {
      json[r'workflowName'] = this.workflowName;
    } else {
      json[r'workflowName'] = null;
    }
    return json;
  }

  /// Returns a new [WorkflowsTrigger] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowsTrigger? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WorkflowsTrigger[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WorkflowsTrigger[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WorkflowsTrigger(
        id: mapValueOfType<int>(json, r'id')!,
        module: mapValueOfType<String>(json, r'module')!,
        function_: mapValueOfType<String>(json, r'function')!,
        connect: WorkflowsTriggerConnectEnum.fromJson(json[r'connect'])!,
        name: mapValueOfType<String>(json, r'name')!,
        label: mapValueOfType<String>(json, r'label')!,
        workflowId: mapValueOfType<int>(json, r'workflowId')!,
        workflowName: mapValueOfType<String>(json, r'workflowName'),
      );
    }
    return null;
  }

  static List<WorkflowsTrigger> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WorkflowsTrigger>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowsTrigger.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowsTrigger> mapFromJson(dynamic json) {
    final map = <String, WorkflowsTrigger>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowsTrigger.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowsTrigger-objects as value to a dart map
  static Map<String, List<WorkflowsTrigger>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WorkflowsTrigger>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowsTrigger.listFromJson(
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
    'module',
    'function',
    'connect',
    'name',
    'label',
    'workflowId',
    'workflowName',
  };
}

class WorkflowsTriggerConnectEnum {
  /// Instantiate a new enum with the provided [value].
  const WorkflowsTriggerConnectEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const before = WorkflowsTriggerConnectEnum._(r'before');
  static const after = WorkflowsTriggerConnectEnum._(r'after');

  /// List of all possible values in this [enum][WorkflowsTriggerConnectEnum].
  static const values = <WorkflowsTriggerConnectEnum>[
    before,
    after,
  ];

  static WorkflowsTriggerConnectEnum? fromJson(dynamic value) =>
      WorkflowsTriggerConnectEnumTypeTransformer().decode(value);

  static List<WorkflowsTriggerConnectEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WorkflowsTriggerConnectEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowsTriggerConnectEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [WorkflowsTriggerConnectEnum] to String,
/// and [decode] dynamic data back to [WorkflowsTriggerConnectEnum].
class WorkflowsTriggerConnectEnumTypeTransformer {
  factory WorkflowsTriggerConnectEnumTypeTransformer() =>
      _instance ??= const WorkflowsTriggerConnectEnumTypeTransformer._();

  const WorkflowsTriggerConnectEnumTypeTransformer._();

  String encode(WorkflowsTriggerConnectEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a WorkflowsTriggerConnectEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  WorkflowsTriggerConnectEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'before':
          return WorkflowsTriggerConnectEnum.before;
        case r'after':
          return WorkflowsTriggerConnectEnum.after;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [WorkflowsTriggerConnectEnumTypeTransformer] instance.
  static WorkflowsTriggerConnectEnumTypeTransformer? _instance;
}
