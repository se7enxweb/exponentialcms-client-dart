//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MigrationStatus {
  /// Returns a new [MigrationStatus] instance.
  MigrationStatus({
    required this.pending,
    required this.failed,
    required this.orphans,
    required this.total,
    required this.ready,
    required this.environment,
    required this.engine,
    required this.lock,
    this.warnings = const [],
    this.errors = const [],
  });

  /// Migrations that wait to be applied.
  int pending;

  int failed;

  /// Records whose migration file is gone.
  int orphans;

  int total;

  /// The tables of the migrations exist.
  bool ready;

  String? environment;

  /// The database engine: mysql, postgresql, sqlite, oracle, mongodb.
  String? engine;

  /// Who holds the lock of the installation (empty: nobody).
  String? lock;

  List<String> warnings;

  List<String> errors;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MigrationStatus &&
          other.pending == pending &&
          other.failed == failed &&
          other.orphans == orphans &&
          other.total == total &&
          other.ready == ready &&
          other.environment == environment &&
          other.engine == engine &&
          other.lock == lock &&
          _deepEquality.equals(other.warnings, warnings) &&
          _deepEquality.equals(other.errors, errors);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (pending.hashCode) +
      (failed.hashCode) +
      (orphans.hashCode) +
      (total.hashCode) +
      (ready.hashCode) +
      (environment == null ? 0 : environment!.hashCode) +
      (engine == null ? 0 : engine!.hashCode) +
      (lock == null ? 0 : lock!.hashCode) +
      (warnings.hashCode) +
      (errors.hashCode);

  @override
  String toString() =>
      'MigrationStatus[pending=$pending, failed=$failed, orphans=$orphans, total=$total, ready=$ready, environment=$environment, engine=$engine, lock=$lock, warnings=$warnings, errors=$errors]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'pending'] = this.pending;
    json[r'failed'] = this.failed;
    json[r'orphans'] = this.orphans;
    json[r'total'] = this.total;
    json[r'ready'] = this.ready;
    if (this.environment != null) {
      json[r'environment'] = this.environment;
    } else {
      json[r'environment'] = null;
    }
    if (this.engine != null) {
      json[r'engine'] = this.engine;
    } else {
      json[r'engine'] = null;
    }
    if (this.lock != null) {
      json[r'lock'] = this.lock;
    } else {
      json[r'lock'] = null;
    }
    json[r'warnings'] = this.warnings;
    json[r'errors'] = this.errors;
    return json;
  }

  /// Returns a new [MigrationStatus] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MigrationStatus? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MigrationStatus[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MigrationStatus[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MigrationStatus(
        pending: mapValueOfType<int>(json, r'pending')!,
        failed: mapValueOfType<int>(json, r'failed')!,
        orphans: mapValueOfType<int>(json, r'orphans')!,
        total: mapValueOfType<int>(json, r'total')!,
        ready: mapValueOfType<bool>(json, r'ready')!,
        environment: mapValueOfType<String>(json, r'environment'),
        engine: mapValueOfType<String>(json, r'engine'),
        lock: mapValueOfType<String>(json, r'lock'),
        warnings: json[r'warnings'] is Iterable
            ? (json[r'warnings'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        errors: json[r'errors'] is Iterable
            ? (json[r'errors'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<MigrationStatus> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MigrationStatus>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MigrationStatus.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MigrationStatus> mapFromJson(dynamic json) {
    final map = <String, MigrationStatus>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MigrationStatus.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MigrationStatus-objects as value to a dart map
  static Map<String, List<MigrationStatus>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MigrationStatus>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MigrationStatus.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'pending',
    'failed',
    'orphans',
    'total',
    'ready',
    'environment',
    'engine',
    'lock',
    'warnings',
    'errors',
  };
}
