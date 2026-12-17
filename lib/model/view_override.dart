//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ViewOverride {
  /// Returns a new [ViewOverride] instance.
  ViewOverride({
    required this.block,
    required this.source_,
    required this.matchFile,
    required this.file,
    required this.design,
    this.conditions = const {},
  });

  /// The block of override.ini (full_frontpage).
  String block;

  /// The template it overrides (node/view/full.tpl).
  String source_;

  /// MatchFile of the block, below override/templates (full/frontpage.tpl).
  String matchFile;

  /// The file found, from the installation root; null when no design has it.
  String? file;

  /// The design the file was found in (media, standard).
  String? design;

  /// The Match[] conditions of the block ({\"class_identifier\":\"frontpage\"}).
  Map<String, String> conditions;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ViewOverride &&
          other.block == block &&
          other.source_ == source_ &&
          other.matchFile == matchFile &&
          other.file == file &&
          other.design == design &&
          _deepEquality.equals(other.conditions, conditions);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (block.hashCode) +
      (source_.hashCode) +
      (matchFile.hashCode) +
      (file == null ? 0 : file!.hashCode) +
      (design == null ? 0 : design!.hashCode) +
      (conditions.hashCode);

  @override
  String toString() =>
      'ViewOverride[block=$block, source_=$source_, matchFile=$matchFile, file=$file, design=$design, conditions=$conditions]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'block'] = this.block;
    json[r'source'] = this.source_;
    json[r'matchFile'] = this.matchFile;
    if (this.file != null) {
      json[r'file'] = this.file;
    } else {
      json[r'file'] = null;
    }
    if (this.design != null) {
      json[r'design'] = this.design;
    } else {
      json[r'design'] = null;
    }
    json[r'conditions'] = this.conditions;
    return json;
  }

  /// Returns a new [ViewOverride] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ViewOverride? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ViewOverride[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ViewOverride[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ViewOverride(
        block: mapValueOfType<String>(json, r'block')!,
        source_: mapValueOfType<String>(json, r'source')!,
        matchFile: mapValueOfType<String>(json, r'matchFile')!,
        file: mapValueOfType<String>(json, r'file'),
        design: mapValueOfType<String>(json, r'design'),
        conditions: mapCastOfType<String, String>(json, r'conditions')!,
      );
    }
    return null;
  }

  static List<ViewOverride> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ViewOverride>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ViewOverride.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ViewOverride> mapFromJson(dynamic json) {
    final map = <String, ViewOverride>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ViewOverride.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ViewOverride-objects as value to a dart map
  static Map<String, List<ViewOverride>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ViewOverride>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ViewOverride.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'block',
    'source',
    'matchFile',
    'file',
    'design',
    'conditions',
  };
}
