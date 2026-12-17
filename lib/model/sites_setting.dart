//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SitesSetting {
  /// Returns a new [SitesSetting] instance.
  SitesSetting({
    required this.file,
    required this.group,
    required this.name,
    required this.value,
  });

  String file;

  String group;

  String name;

  Object? value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SitesSetting &&
          other.file == file &&
          other.group == group &&
          other.name == name &&
          other.value == value;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (file.hashCode) +
      (group.hashCode) +
      (name.hashCode) +
      (value == null ? 0 : value!.hashCode);

  @override
  String toString() =>
      'SitesSetting[file=$file, group=$group, name=$name, value=$value]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'file'] = this.file;
    json[r'group'] = this.group;
    json[r'name'] = this.name;
    if (this.value != null) {
      json[r'value'] = this.value;
    } else {
      json[r'value'] = null;
    }
    return json;
  }

  /// Returns a new [SitesSetting] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SitesSetting? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SitesSetting[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SitesSetting[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SitesSetting(
        file: mapValueOfType<String>(json, r'file')!,
        group: mapValueOfType<String>(json, r'group')!,
        name: mapValueOfType<String>(json, r'name')!,
        value: mapValueOfType<Object>(json, r'value'),
      );
    }
    return null;
  }

  static List<SitesSetting> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SitesSetting>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SitesSetting.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SitesSetting> mapFromJson(dynamic json) {
    final map = <String, SitesSetting>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SitesSetting.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SitesSetting-objects as value to a dart map
  static Map<String, List<SitesSetting>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SitesSetting>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SitesSetting.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'file',
    'group',
    'name',
    'value',
  };
}
