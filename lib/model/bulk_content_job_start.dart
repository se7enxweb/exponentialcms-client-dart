//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class BulkContentJobStart {
  /// Returns a new [BulkContentJobStart] instance.
  BulkContentJobStart({
    required this.dryRun,
    required this.plan,
    required this.job,
    required this.spawned,
  });

  bool dryRun;

  BulkContentJobPlan plan;

  BulkContentJob? job;

  /// The worker was started; otherwise the cronjob starts it.
  bool spawned;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BulkContentJobStart &&
          other.dryRun == dryRun &&
          other.plan == plan &&
          other.job == job &&
          other.spawned == spawned;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (dryRun.hashCode) +
      (plan.hashCode) +
      (job == null ? 0 : job!.hashCode) +
      (spawned.hashCode);

  @override
  String toString() =>
      'BulkContentJobStart[dryRun=$dryRun, plan=$plan, job=$job, spawned=$spawned]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'dryRun'] = this.dryRun;
    json[r'plan'] = this.plan;
    if (this.job != null) {
      json[r'job'] = this.job;
    } else {
      json[r'job'] = null;
    }
    json[r'spawned'] = this.spawned;
    return json;
  }

  /// Returns a new [BulkContentJobStart] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BulkContentJobStart? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "BulkContentJobStart[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "BulkContentJobStart[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return BulkContentJobStart(
        dryRun: mapValueOfType<bool>(json, r'dryRun')!,
        plan: BulkContentJobPlan.fromJson(json[r'plan'])!,
        job: BulkContentJob.fromJson(json[r'job']),
        spawned: mapValueOfType<bool>(json, r'spawned')!,
      );
    }
    return null;
  }

  static List<BulkContentJobStart> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <BulkContentJobStart>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BulkContentJobStart.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BulkContentJobStart> mapFromJson(dynamic json) {
    final map = <String, BulkContentJobStart>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BulkContentJobStart.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BulkContentJobStart-objects as value to a dart map
  static Map<String, List<BulkContentJobStart>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<BulkContentJobStart>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BulkContentJobStart.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'dryRun',
    'plan',
    'job',
    'spawned',
  };
}
