//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ExportPdfJob {
  /// Returns a new [ExportPdfJob] instance.
  ExportPdfJob({
    required this.id,
    required this.state,
    required this.nodeId,
    required this.tree,
    required this.mine,
    required this.created,
    required this.finished,
    required this.done,
    required this.total,
    required this.percent,
    required this.error,
    required this.bytes,
  });

  String id;

  ExportPdfJobStateEnum state;

  int nodeId;

  bool tree;

  bool mine;

  /// ISO 8601.
  String created;

  String? finished;

  int done;

  int total;

  int percent;

  String? error;

  /// The size of the PDF once it is done.
  int? bytes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExportPdfJob &&
          other.id == id &&
          other.state == state &&
          other.nodeId == nodeId &&
          other.tree == tree &&
          other.mine == mine &&
          other.created == created &&
          other.finished == finished &&
          other.done == done &&
          other.total == total &&
          other.percent == percent &&
          other.error == error &&
          other.bytes == bytes;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (state.hashCode) +
      (nodeId.hashCode) +
      (tree.hashCode) +
      (mine.hashCode) +
      (created.hashCode) +
      (finished == null ? 0 : finished!.hashCode) +
      (done.hashCode) +
      (total.hashCode) +
      (percent.hashCode) +
      (error == null ? 0 : error!.hashCode) +
      (bytes == null ? 0 : bytes!.hashCode);

  @override
  String toString() =>
      'ExportPdfJob[id=$id, state=$state, nodeId=$nodeId, tree=$tree, mine=$mine, created=$created, finished=$finished, done=$done, total=$total, percent=$percent, error=$error, bytes=$bytes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'state'] = this.state;
    json[r'nodeId'] = this.nodeId;
    json[r'tree'] = this.tree;
    json[r'mine'] = this.mine;
    json[r'created'] = this.created;
    if (this.finished != null) {
      json[r'finished'] = this.finished;
    } else {
      json[r'finished'] = null;
    }
    json[r'done'] = this.done;
    json[r'total'] = this.total;
    json[r'percent'] = this.percent;
    if (this.error != null) {
      json[r'error'] = this.error;
    } else {
      json[r'error'] = null;
    }
    if (this.bytes != null) {
      json[r'bytes'] = this.bytes;
    } else {
      json[r'bytes'] = null;
    }
    return json;
  }

  /// Returns a new [ExportPdfJob] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ExportPdfJob? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ExportPdfJob[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ExportPdfJob[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ExportPdfJob(
        id: mapValueOfType<String>(json, r'id')!,
        state: ExportPdfJobStateEnum.fromJson(json[r'state'])!,
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        tree: mapValueOfType<bool>(json, r'tree')!,
        mine: mapValueOfType<bool>(json, r'mine')!,
        created: mapValueOfType<String>(json, r'created')!,
        finished: mapValueOfType<String>(json, r'finished'),
        done: mapValueOfType<int>(json, r'done')!,
        total: mapValueOfType<int>(json, r'total')!,
        percent: mapValueOfType<int>(json, r'percent')!,
        error: mapValueOfType<String>(json, r'error'),
        bytes: mapValueOfType<int>(json, r'bytes'),
      );
    }
    return null;
  }

  static List<ExportPdfJob> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ExportPdfJob>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExportPdfJob.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ExportPdfJob> mapFromJson(dynamic json) {
    final map = <String, ExportPdfJob>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ExportPdfJob.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ExportPdfJob-objects as value to a dart map
  static Map<String, List<ExportPdfJob>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ExportPdfJob>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ExportPdfJob.listFromJson(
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
    'state',
    'nodeId',
    'tree',
    'mine',
    'created',
    'finished',
    'done',
    'total',
    'percent',
    'error',
    'bytes',
  };
}

class ExportPdfJobStateEnum {
  /// Instantiate a new enum with the provided [value].
  const ExportPdfJobStateEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const queued = ExportPdfJobStateEnum._(r'queued');
  static const running = ExportPdfJobStateEnum._(r'running');
  static const done = ExportPdfJobStateEnum._(r'done');
  static const failed = ExportPdfJobStateEnum._(r'failed');
  static const cancelled = ExportPdfJobStateEnum._(r'cancelled');

  /// List of all possible values in this [enum][ExportPdfJobStateEnum].
  static const values = <ExportPdfJobStateEnum>[
    queued,
    running,
    done,
    failed,
    cancelled,
  ];

  static ExportPdfJobStateEnum? fromJson(dynamic value) =>
      ExportPdfJobStateEnumTypeTransformer().decode(value);

  static List<ExportPdfJobStateEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ExportPdfJobStateEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ExportPdfJobStateEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ExportPdfJobStateEnum] to String,
/// and [decode] dynamic data back to [ExportPdfJobStateEnum].
class ExportPdfJobStateEnumTypeTransformer {
  factory ExportPdfJobStateEnumTypeTransformer() =>
      _instance ??= const ExportPdfJobStateEnumTypeTransformer._();

  const ExportPdfJobStateEnumTypeTransformer._();

  String encode(ExportPdfJobStateEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a ExportPdfJobStateEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ExportPdfJobStateEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'queued':
          return ExportPdfJobStateEnum.queued;
        case r'running':
          return ExportPdfJobStateEnum.running;
        case r'done':
          return ExportPdfJobStateEnum.done;
        case r'failed':
          return ExportPdfJobStateEnum.failed;
        case r'cancelled':
          return ExportPdfJobStateEnum.cancelled;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [ExportPdfJobStateEnumTypeTransformer] instance.
  static ExportPdfJobStateEnumTypeTransformer? _instance;
}
