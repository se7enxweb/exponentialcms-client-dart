//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class BulkContentJob {
  /// Returns a new [BulkContentJob] instance.
  BulkContentJob({
    required this.id,
    required this.type,
    required this.state,
    required this.description,
    required this.mine,
    required this.userId,
    required this.created,
    required this.started,
    required this.finished,
    required this.progress,
    required this.error,
    required this.params,
    required this.result,
    required this.cancelRequested,
    required this.canCancel,
    required this.canResume,
  });

  String id;

  String type;

  BulkContentJobStateEnum state;

  String description;

  bool mine;

  int userId;

  /// ISO 8601.
  String created;

  String? started;

  String? finished;

  BulkContentJobProgress progress;

  String? error;

  /// Free form: the parameters or result of the job type.
  Object params;

  /// Free form: the parameters or result of the job type.
  Object result;

  bool cancelRequested;

  bool canCancel;

  bool canResume;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BulkContentJob &&
          other.id == id &&
          other.type == type &&
          other.state == state &&
          other.description == description &&
          other.mine == mine &&
          other.userId == userId &&
          other.created == created &&
          other.started == started &&
          other.finished == finished &&
          other.progress == progress &&
          other.error == error &&
          other.params == params &&
          other.result == result &&
          other.cancelRequested == cancelRequested &&
          other.canCancel == canCancel &&
          other.canResume == canResume;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (type.hashCode) +
      (state.hashCode) +
      (description.hashCode) +
      (mine.hashCode) +
      (userId.hashCode) +
      (created.hashCode) +
      (started == null ? 0 : started!.hashCode) +
      (finished == null ? 0 : finished!.hashCode) +
      (progress.hashCode) +
      (error == null ? 0 : error!.hashCode) +
      (params.hashCode) +
      (result.hashCode) +
      (cancelRequested.hashCode) +
      (canCancel.hashCode) +
      (canResume.hashCode);

  @override
  String toString() =>
      'BulkContentJob[id=$id, type=$type, state=$state, description=$description, mine=$mine, userId=$userId, created=$created, started=$started, finished=$finished, progress=$progress, error=$error, params=$params, result=$result, cancelRequested=$cancelRequested, canCancel=$canCancel, canResume=$canResume]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'type'] = this.type;
    json[r'state'] = this.state;
    json[r'description'] = this.description;
    json[r'mine'] = this.mine;
    json[r'userId'] = this.userId;
    json[r'created'] = this.created;
    if (this.started != null) {
      json[r'started'] = this.started;
    } else {
      json[r'started'] = null;
    }
    if (this.finished != null) {
      json[r'finished'] = this.finished;
    } else {
      json[r'finished'] = null;
    }
    json[r'progress'] = this.progress;
    if (this.error != null) {
      json[r'error'] = this.error;
    } else {
      json[r'error'] = null;
    }
    json[r'params'] = this.params;
    json[r'result'] = this.result;
    json[r'cancelRequested'] = this.cancelRequested;
    json[r'canCancel'] = this.canCancel;
    json[r'canResume'] = this.canResume;
    return json;
  }

  /// Returns a new [BulkContentJob] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BulkContentJob? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "BulkContentJob[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "BulkContentJob[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BulkContentJob(
        id: mapValueOfType<String>(json, r'id')!,
        type: mapValueOfType<String>(json, r'type')!,
        state: BulkContentJobStateEnum.fromJson(json[r'state'])!,
        description: mapValueOfType<String>(json, r'description')!,
        mine: mapValueOfType<bool>(json, r'mine')!,
        userId: mapValueOfType<int>(json, r'userId')!,
        created: mapValueOfType<String>(json, r'created')!,
        started: mapValueOfType<String>(json, r'started'),
        finished: mapValueOfType<String>(json, r'finished'),
        progress: BulkContentJobProgress.fromJson(json[r'progress'])!,
        error: mapValueOfType<String>(json, r'error'),
        params: mapValueOfType<Object>(json, r'params')!,
        result: mapValueOfType<Object>(json, r'result')!,
        cancelRequested: mapValueOfType<bool>(json, r'cancelRequested')!,
        canCancel: mapValueOfType<bool>(json, r'canCancel')!,
        canResume: mapValueOfType<bool>(json, r'canResume')!,
      );
    }
    return null;
  }

  static List<BulkContentJob> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BulkContentJob>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BulkContentJob.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BulkContentJob> mapFromJson(dynamic json) {
    final map = <String, BulkContentJob>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BulkContentJob.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BulkContentJob-objects as value to a dart map
  static Map<String, List<BulkContentJob>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<BulkContentJob>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BulkContentJob.listFromJson(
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
    'type',
    'state',
    'description',
    'mine',
    'userId',
    'created',
    'started',
    'finished',
    'progress',
    'error',
    'params',
    'result',
    'cancelRequested',
    'canCancel',
    'canResume',
  };
}

class BulkContentJobStateEnum {
  /// Instantiate a new enum with the provided [value].
  const BulkContentJobStateEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const queued = BulkContentJobStateEnum._(r'queued');
  static const running = BulkContentJobStateEnum._(r'running');
  static const done = BulkContentJobStateEnum._(r'done');
  static const failed = BulkContentJobStateEnum._(r'failed');
  static const cancelled = BulkContentJobStateEnum._(r'cancelled');

  /// List of all possible values in this [enum][BulkContentJobStateEnum].
  static const values = <BulkContentJobStateEnum>[
    queued,
    running,
    done,
    failed,
    cancelled,
  ];

  static BulkContentJobStateEnum? fromJson(dynamic value) =>
      BulkContentJobStateEnumTypeTransformer().decode(value);

  static List<BulkContentJobStateEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BulkContentJobStateEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BulkContentJobStateEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [BulkContentJobStateEnum] to String,
/// and [decode] dynamic data back to [BulkContentJobStateEnum].
class BulkContentJobStateEnumTypeTransformer {
  factory BulkContentJobStateEnumTypeTransformer() =>
      _instance ??= const BulkContentJobStateEnumTypeTransformer._();

  const BulkContentJobStateEnumTypeTransformer._();

  String encode(BulkContentJobStateEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a BulkContentJobStateEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  BulkContentJobStateEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'queued':
          return BulkContentJobStateEnum.queued;
        case r'running':
          return BulkContentJobStateEnum.running;
        case r'done':
          return BulkContentJobStateEnum.done;
        case r'failed':
          return BulkContentJobStateEnum.failed;
        case r'cancelled':
          return BulkContentJobStateEnum.cancelled;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [BulkContentJobStateEnumTypeTransformer] instance.
  static BulkContentJobStateEnumTypeTransformer? _instance;
}
