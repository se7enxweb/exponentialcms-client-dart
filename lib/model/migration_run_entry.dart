//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MigrationRunEntry {
  /// Returns a new [MigrationRunEntry] instance.
  MigrationRunEntry({
    required this.id,
    required this.source_,
    required this.state,
    required this.file,
    required this.startedAt,
    required this.finishedAt,
    required this.durationMs,
    required this.runBy,
    required this.engine,
    required this.message,
  });

  String id;

  String source_;

  String state;

  String? file;

  String? startedAt;

  String? finishedAt;

  int? durationMs;

  String? runBy;

  String? engine;

  String? message;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MigrationRunEntry &&
          other.id == id &&
          other.source_ == source_ &&
          other.state == state &&
          other.file == file &&
          other.startedAt == startedAt &&
          other.finishedAt == finishedAt &&
          other.durationMs == durationMs &&
          other.runBy == runBy &&
          other.engine == engine &&
          other.message == message;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (source_.hashCode) +
      (state.hashCode) +
      (file == null ? 0 : file!.hashCode) +
      (startedAt == null ? 0 : startedAt!.hashCode) +
      (finishedAt == null ? 0 : finishedAt!.hashCode) +
      (durationMs == null ? 0 : durationMs!.hashCode) +
      (runBy == null ? 0 : runBy!.hashCode) +
      (engine == null ? 0 : engine!.hashCode) +
      (message == null ? 0 : message!.hashCode);

  @override
  String toString() =>
      'MigrationRunEntry[id=$id, source_=$source_, state=$state, file=$file, startedAt=$startedAt, finishedAt=$finishedAt, durationMs=$durationMs, runBy=$runBy, engine=$engine, message=$message]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'source'] = this.source_;
    json[r'state'] = this.state;
    if (this.file != null) {
      json[r'file'] = this.file;
    } else {
      json[r'file'] = null;
    }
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
    if (this.durationMs != null) {
      json[r'durationMs'] = this.durationMs;
    } else {
      json[r'durationMs'] = null;
    }
    if (this.runBy != null) {
      json[r'runBy'] = this.runBy;
    } else {
      json[r'runBy'] = null;
    }
    if (this.engine != null) {
      json[r'engine'] = this.engine;
    } else {
      json[r'engine'] = null;
    }
    if (this.message != null) {
      json[r'message'] = this.message;
    } else {
      json[r'message'] = null;
    }
    return json;
  }

  /// Returns a new [MigrationRunEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MigrationRunEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MigrationRunEntry[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MigrationRunEntry[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MigrationRunEntry(
        id: mapValueOfType<String>(json, r'id')!,
        source_: mapValueOfType<String>(json, r'source')!,
        state: mapValueOfType<String>(json, r'state')!,
        file: mapValueOfType<String>(json, r'file'),
        startedAt: mapValueOfType<String>(json, r'startedAt'),
        finishedAt: mapValueOfType<String>(json, r'finishedAt'),
        durationMs: mapValueOfType<int>(json, r'durationMs'),
        runBy: mapValueOfType<String>(json, r'runBy'),
        engine: mapValueOfType<String>(json, r'engine'),
        message: mapValueOfType<String>(json, r'message'),
      );
    }
    return null;
  }

  static List<MigrationRunEntry> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MigrationRunEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MigrationRunEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MigrationRunEntry> mapFromJson(dynamic json) {
    final map = <String, MigrationRunEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MigrationRunEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MigrationRunEntry-objects as value to a dart map
  static Map<String, List<MigrationRunEntry>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MigrationRunEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MigrationRunEntry.listFromJson(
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
    'source',
    'state',
    'file',
    'startedAt',
    'finishedAt',
    'durationMs',
    'runBy',
    'engine',
    'message',
  };
}
