//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class WorkflowsStatus {
  /// Returns a new [WorkflowsStatus] instance.
  WorkflowsStatus({
    required this.key,
    required this.code,
    required this.name,
    required this.label,
  });

  WorkflowsStatusKeyEnum key;

  int code;

  String name;

  String label;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WorkflowsStatus &&
          other.key == key &&
          other.code == code &&
          other.name == name &&
          other.label == label;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (key.hashCode) + (code.hashCode) + (name.hashCode) + (label.hashCode);

  @override
  String toString() =>
      'WorkflowsStatus[key=$key, code=$code, name=$name, label=$label]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'key'] = this.key;
    json[r'code'] = this.code;
    json[r'name'] = this.name;
    json[r'label'] = this.label;
    return json;
  }

  /// Returns a new [WorkflowsStatus] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkflowsStatus? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "WorkflowsStatus[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "WorkflowsStatus[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return WorkflowsStatus(
        key: WorkflowsStatusKeyEnum.fromJson(json[r'key'])!,
        code: mapValueOfType<int>(json, r'code')!,
        name: mapValueOfType<String>(json, r'name')!,
        label: mapValueOfType<String>(json, r'label')!,
      );
    }
    return null;
  }

  static List<WorkflowsStatus> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WorkflowsStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowsStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkflowsStatus> mapFromJson(dynamic json) {
    final map = <String, WorkflowsStatus>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkflowsStatus.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkflowsStatus-objects as value to a dart map
  static Map<String, List<WorkflowsStatus>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<WorkflowsStatus>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkflowsStatus.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'key',
    'code',
    'name',
    'label',
  };
}

class WorkflowsStatusKeyEnum {
  /// Instantiate a new enum with the provided [value].
  const WorkflowsStatusKeyEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const cron = WorkflowsStatusKeyEnum._(r'cron');
  static const person = WorkflowsStatusKeyEnum._(r'person');
  static const parent = WorkflowsStatusKeyEnum._(r'parent');
  static const failed = WorkflowsStatusKeyEnum._(r'failed');
  static const running = WorkflowsStatusKeyEnum._(r'running');
  static const ended = WorkflowsStatusKeyEnum._(r'ended');

  /// List of all possible values in this [enum][WorkflowsStatusKeyEnum].
  static const values = <WorkflowsStatusKeyEnum>[
    cron,
    person,
    parent,
    failed,
    running,
    ended,
  ];

  static WorkflowsStatusKeyEnum? fromJson(dynamic value) =>
      WorkflowsStatusKeyEnumTypeTransformer().decode(value);

  static List<WorkflowsStatusKeyEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <WorkflowsStatusKeyEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkflowsStatusKeyEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [WorkflowsStatusKeyEnum] to String,
/// and [decode] dynamic data back to [WorkflowsStatusKeyEnum].
class WorkflowsStatusKeyEnumTypeTransformer {
  factory WorkflowsStatusKeyEnumTypeTransformer() =>
      _instance ??= const WorkflowsStatusKeyEnumTypeTransformer._();

  const WorkflowsStatusKeyEnumTypeTransformer._();

  String encode(WorkflowsStatusKeyEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a WorkflowsStatusKeyEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  WorkflowsStatusKeyEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'cron':
          return WorkflowsStatusKeyEnum.cron;
        case r'person':
          return WorkflowsStatusKeyEnum.person;
        case r'parent':
          return WorkflowsStatusKeyEnum.parent;
        case r'failed':
          return WorkflowsStatusKeyEnum.failed;
        case r'running':
          return WorkflowsStatusKeyEnum.running;
        case r'ended':
          return WorkflowsStatusKeyEnum.ended;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [WorkflowsStatusKeyEnumTypeTransformer] instance.
  static WorkflowsStatusKeyEnumTypeTransformer? _instance;
}
