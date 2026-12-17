//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ViewTemplate {
  /// Returns a new [ViewTemplate] instance.
  ViewTemplate({
    required this.source_,
    required this.file,
    required this.design,
    required this.overridden,
  });

  String source_;

  /// From the installation root; null when no design has the template.
  String? file;

  String? design;

  bool overridden;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ViewTemplate &&
          other.source_ == source_ &&
          other.file == file &&
          other.design == design &&
          other.overridden == overridden;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (source_.hashCode) +
      (file == null ? 0 : file!.hashCode) +
      (design == null ? 0 : design!.hashCode) +
      (overridden.hashCode);

  @override
  String toString() =>
      'ViewTemplate[source_=$source_, file=$file, design=$design, overridden=$overridden]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'source'] = this.source_;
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
    json[r'overridden'] = this.overridden;
    return json;
  }

  /// Returns a new [ViewTemplate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ViewTemplate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ViewTemplate[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ViewTemplate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ViewTemplate(
        source_: mapValueOfType<String>(json, r'source')!,
        file: mapValueOfType<String>(json, r'file'),
        design: mapValueOfType<String>(json, r'design'),
        overridden: mapValueOfType<bool>(json, r'overridden')!,
      );
    }
    return null;
  }

  static List<ViewTemplate> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ViewTemplate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ViewTemplate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ViewTemplate> mapFromJson(dynamic json) {
    final map = <String, ViewTemplate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ViewTemplate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ViewTemplate-objects as value to a dart map
  static Map<String, List<ViewTemplate>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ViewTemplate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ViewTemplate.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'source',
    'file',
    'design',
    'overridden',
  };
}
