//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class BulkContentJobPlan {
  /// Returns a new [BulkContentJobPlan] instance.
  BulkContentJobPlan({
    required this.type,
    required this.description,
    required this.nodes,
    required this.defaultMode,
    required this.nowAllowed,
    this.locks = const [],
    required this.lockedBy,
    required this.params,
  });

  String type;

  String description;

  /// The nodes the operation touches.
  int nodes;

  /// What the admin would do ([ContentJobSettings] SynchronousLimit); the API always runs a job.
  BulkContentJobPlanDefaultModeEnum defaultMode;

  bool nowAllowed;

  List<BulkContentJobLock> locks;

  /// The job that holds one of the locks now: the job would be refused.
  String? lockedBy;

  /// Free form: the parameters or result of the job type.
  Object params;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BulkContentJobPlan &&
          other.type == type &&
          other.description == description &&
          other.nodes == nodes &&
          other.defaultMode == defaultMode &&
          other.nowAllowed == nowAllowed &&
          _deepEquality.equals(other.locks, locks) &&
          other.lockedBy == lockedBy &&
          other.params == params;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (type.hashCode) +
      (description.hashCode) +
      (nodes.hashCode) +
      (defaultMode.hashCode) +
      (nowAllowed.hashCode) +
      (locks.hashCode) +
      (lockedBy == null ? 0 : lockedBy!.hashCode) +
      (params.hashCode);

  @override
  String toString() =>
      'BulkContentJobPlan[type=$type, description=$description, nodes=$nodes, defaultMode=$defaultMode, nowAllowed=$nowAllowed, locks=$locks, lockedBy=$lockedBy, params=$params]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'type'] = this.type;
    json[r'description'] = this.description;
    json[r'nodes'] = this.nodes;
    json[r'defaultMode'] = this.defaultMode;
    json[r'nowAllowed'] = this.nowAllowed;
    json[r'locks'] = this.locks;
    if (this.lockedBy != null) {
      json[r'lockedBy'] = this.lockedBy;
    } else {
      json[r'lockedBy'] = null;
    }
    json[r'params'] = this.params;
    return json;
  }

  /// Returns a new [BulkContentJobPlan] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BulkContentJobPlan? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "BulkContentJobPlan[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "BulkContentJobPlan[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BulkContentJobPlan(
        type: mapValueOfType<String>(json, r'type')!,
        description: mapValueOfType<String>(json, r'description')!,
        nodes: mapValueOfType<int>(json, r'nodes')!,
        defaultMode:
            BulkContentJobPlanDefaultModeEnum.fromJson(json[r'defaultMode'])!,
        nowAllowed: mapValueOfType<bool>(json, r'nowAllowed')!,
        locks: BulkContentJobLock.listFromJson(json[r'locks']),
        lockedBy: mapValueOfType<String>(json, r'lockedBy'),
        params: mapValueOfType<Object>(json, r'params')!,
      );
    }
    return null;
  }

  static List<BulkContentJobPlan> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BulkContentJobPlan>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BulkContentJobPlan.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BulkContentJobPlan> mapFromJson(dynamic json) {
    final map = <String, BulkContentJobPlan>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BulkContentJobPlan.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BulkContentJobPlan-objects as value to a dart map
  static Map<String, List<BulkContentJobPlan>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<BulkContentJobPlan>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BulkContentJobPlan.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'type',
    'description',
    'nodes',
    'defaultMode',
    'nowAllowed',
    'locks',
    'lockedBy',
    'params',
  };
}

/// What the admin would do ([ContentJobSettings] SynchronousLimit); the API always runs a job.
class BulkContentJobPlanDefaultModeEnum {
  /// Instantiate a new enum with the provided [value].
  const BulkContentJobPlanDefaultModeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const now = BulkContentJobPlanDefaultModeEnum._(r'now');
  static const job = BulkContentJobPlanDefaultModeEnum._(r'job');

  /// List of all possible values in this [enum][BulkContentJobPlanDefaultModeEnum].
  static const values = <BulkContentJobPlanDefaultModeEnum>[
    now,
    job,
  ];

  static BulkContentJobPlanDefaultModeEnum? fromJson(dynamic value) =>
      BulkContentJobPlanDefaultModeEnumTypeTransformer().decode(value);

  static List<BulkContentJobPlanDefaultModeEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BulkContentJobPlanDefaultModeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BulkContentJobPlanDefaultModeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [BulkContentJobPlanDefaultModeEnum] to String,
/// and [decode] dynamic data back to [BulkContentJobPlanDefaultModeEnum].
class BulkContentJobPlanDefaultModeEnumTypeTransformer {
  factory BulkContentJobPlanDefaultModeEnumTypeTransformer() =>
      _instance ??= const BulkContentJobPlanDefaultModeEnumTypeTransformer._();

  const BulkContentJobPlanDefaultModeEnumTypeTransformer._();

  String encode(BulkContentJobPlanDefaultModeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a BulkContentJobPlanDefaultModeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  BulkContentJobPlanDefaultModeEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'now':
          return BulkContentJobPlanDefaultModeEnum.now;
        case r'job':
          return BulkContentJobPlanDefaultModeEnum.job;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [BulkContentJobPlanDefaultModeEnumTypeTransformer] instance.
  static BulkContentJobPlanDefaultModeEnumTypeTransformer? _instance;
}
