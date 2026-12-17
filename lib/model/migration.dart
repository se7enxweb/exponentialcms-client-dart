//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class Migration {
  /// Returns a new [Migration] instance.
  Migration({
    required this.id,
    required this.source_,
    required this.description,
    required this.stage,
    required this.file,
    required this.state,
    required this.detail,
    required this.changed,
    required this.runId,
    required this.finishedAt,
  });

  String id;

  /// kernel, site, or the extension it comes from.
  String source_;

  String? description;

  String? stage;

  /// The file, relative to the root of the installation.
  String? file;

  /// done, pending, not-needed, failed or unknown.
  String state;

  String? detail;

  /// The file changed after it was applied.
  bool changed;

  /// The run that recorded it last.
  String? runId;

  /// When that run finished it (ISO 8601).
  String? finishedAt;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Migration &&
          other.id == id &&
          other.source_ == source_ &&
          other.description == description &&
          other.stage == stage &&
          other.file == file &&
          other.state == state &&
          other.detail == detail &&
          other.changed == changed &&
          other.runId == runId &&
          other.finishedAt == finishedAt;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (source_.hashCode) +
      (description == null ? 0 : description!.hashCode) +
      (stage == null ? 0 : stage!.hashCode) +
      (file == null ? 0 : file!.hashCode) +
      (state.hashCode) +
      (detail == null ? 0 : detail!.hashCode) +
      (changed.hashCode) +
      (runId == null ? 0 : runId!.hashCode) +
      (finishedAt == null ? 0 : finishedAt!.hashCode);

  @override
  String toString() =>
      'Migration[id=$id, source_=$source_, description=$description, stage=$stage, file=$file, state=$state, detail=$detail, changed=$changed, runId=$runId, finishedAt=$finishedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'source'] = this.source_;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.stage != null) {
      json[r'stage'] = this.stage;
    } else {
      json[r'stage'] = null;
    }
    if (this.file != null) {
      json[r'file'] = this.file;
    } else {
      json[r'file'] = null;
    }
    json[r'state'] = this.state;
    if (this.detail != null) {
      json[r'detail'] = this.detail;
    } else {
      json[r'detail'] = null;
    }
    json[r'changed'] = this.changed;
    if (this.runId != null) {
      json[r'runId'] = this.runId;
    } else {
      json[r'runId'] = null;
    }
    if (this.finishedAt != null) {
      json[r'finishedAt'] = this.finishedAt;
    } else {
      json[r'finishedAt'] = null;
    }
    return json;
  }

  /// Returns a new [Migration] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Migration? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "Migration[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "Migration[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Migration(
        id: mapValueOfType<String>(json, r'id')!,
        source_: mapValueOfType<String>(json, r'source')!,
        description: mapValueOfType<String>(json, r'description'),
        stage: mapValueOfType<String>(json, r'stage'),
        file: mapValueOfType<String>(json, r'file'),
        state: mapValueOfType<String>(json, r'state')!,
        detail: mapValueOfType<String>(json, r'detail'),
        changed: mapValueOfType<bool>(json, r'changed')!,
        runId: mapValueOfType<String>(json, r'runId'),
        finishedAt: mapValueOfType<String>(json, r'finishedAt'),
      );
    }
    return null;
  }

  static List<Migration> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <Migration>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Migration.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Migration> mapFromJson(dynamic json) {
    final map = <String, Migration>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Migration.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Migration-objects as value to a dart map
  static Map<String, List<Migration>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<Migration>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Migration.listFromJson(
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
    'description',
    'stage',
    'file',
    'state',
    'detail',
    'changed',
    'runId',
    'finishedAt',
  };
}
