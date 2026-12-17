//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MigrationRun {
  /// Returns a new [MigrationRun] instance.
  MigrationRun({
    required this.id,
    required this.state,
    required this.startedAt,
    required this.finishedAt,
    required this.runBy,
    required this.environment,
    required this.captionBefore,
    required this.captionAfter,
    required this.commitId,
    required this.tagName,
    required this.pushState,
    required this.message,
    this.migrations = const [],
  });

  String id;

  String state;

  String? startedAt;

  String? finishedAt;

  /// Who ran it: cli or web, and the system user.
  String? runBy;

  String? environment;

  /// The caption taken before the run.
  String? captionBefore;

  String? captionAfter;

  String? commitId;

  String? tagName;

  String? pushState;

  String? message;

  /// The migrations the run wrote (only when one run is asked for: migrationRun).
  List<MigrationRunEntry> migrations;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MigrationRun &&
          other.id == id &&
          other.state == state &&
          other.startedAt == startedAt &&
          other.finishedAt == finishedAt &&
          other.runBy == runBy &&
          other.environment == environment &&
          other.captionBefore == captionBefore &&
          other.captionAfter == captionAfter &&
          other.commitId == commitId &&
          other.tagName == tagName &&
          other.pushState == pushState &&
          other.message == message &&
          _deepEquality.equals(other.migrations, migrations);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (state.hashCode) +
      (startedAt == null ? 0 : startedAt!.hashCode) +
      (finishedAt == null ? 0 : finishedAt!.hashCode) +
      (runBy == null ? 0 : runBy!.hashCode) +
      (environment == null ? 0 : environment!.hashCode) +
      (captionBefore == null ? 0 : captionBefore!.hashCode) +
      (captionAfter == null ? 0 : captionAfter!.hashCode) +
      (commitId == null ? 0 : commitId!.hashCode) +
      (tagName == null ? 0 : tagName!.hashCode) +
      (pushState == null ? 0 : pushState!.hashCode) +
      (message == null ? 0 : message!.hashCode) +
      (migrations.hashCode);

  @override
  String toString() =>
      'MigrationRun[id=$id, state=$state, startedAt=$startedAt, finishedAt=$finishedAt, runBy=$runBy, environment=$environment, captionBefore=$captionBefore, captionAfter=$captionAfter, commitId=$commitId, tagName=$tagName, pushState=$pushState, message=$message, migrations=$migrations]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'state'] = this.state;
    if (this.startedAt != null) {
      json[r'startedAt'] = this.startedAt;
    } else {
      json[r'startedAt'] = null;
    }
    if (this.finishedAt != null) {
      json[r'finishedAt'] = this.finishedAt;
    } else {
      json[r'finishedAt'] = null;
    }
    if (this.runBy != null) {
      json[r'runBy'] = this.runBy;
    } else {
      json[r'runBy'] = null;
    }
    if (this.environment != null) {
      json[r'environment'] = this.environment;
    } else {
      json[r'environment'] = null;
    }
    if (this.captionBefore != null) {
      json[r'captionBefore'] = this.captionBefore;
    } else {
      json[r'captionBefore'] = null;
    }
    if (this.captionAfter != null) {
      json[r'captionAfter'] = this.captionAfter;
    } else {
      json[r'captionAfter'] = null;
    }
    if (this.commitId != null) {
      json[r'commitId'] = this.commitId;
    } else {
      json[r'commitId'] = null;
    }
    if (this.tagName != null) {
      json[r'tagName'] = this.tagName;
    } else {
      json[r'tagName'] = null;
    }
    if (this.pushState != null) {
      json[r'pushState'] = this.pushState;
    } else {
      json[r'pushState'] = null;
    }
    if (this.message != null) {
      json[r'message'] = this.message;
    } else {
      json[r'message'] = null;
    }
    json[r'migrations'] = this.migrations;
    return json;
  }

  /// Returns a new [MigrationRun] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MigrationRun? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MigrationRun[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MigrationRun[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MigrationRun(
        id: mapValueOfType<String>(json, r'id')!,
        state: mapValueOfType<String>(json, r'state')!,
        startedAt: mapValueOfType<String>(json, r'startedAt'),
        finishedAt: mapValueOfType<String>(json, r'finishedAt'),
        runBy: mapValueOfType<String>(json, r'runBy'),
        environment: mapValueOfType<String>(json, r'environment'),
        captionBefore: mapValueOfType<String>(json, r'captionBefore'),
        captionAfter: mapValueOfType<String>(json, r'captionAfter'),
        commitId: mapValueOfType<String>(json, r'commitId'),
        tagName: mapValueOfType<String>(json, r'tagName'),
        pushState: mapValueOfType<String>(json, r'pushState'),
        message: mapValueOfType<String>(json, r'message'),
        migrations: MigrationRunEntry.listFromJson(json[r'migrations']),
      );
    }
    return null;
  }

  static List<MigrationRun> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MigrationRun>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MigrationRun.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MigrationRun> mapFromJson(dynamic json) {
    final map = <String, MigrationRun>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MigrationRun.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MigrationRun-objects as value to a dart map
  static Map<String, List<MigrationRun>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MigrationRun>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MigrationRun.listFromJson(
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
    'startedAt',
    'finishedAt',
    'runBy',
    'environment',
    'captionBefore',
    'captionAfter',
    'commitId',
    'tagName',
    'pushState',
    'message',
    'migrations',
  };
}
