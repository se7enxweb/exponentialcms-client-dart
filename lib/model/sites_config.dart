//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SitesConfig {
  /// Returns a new [SitesConfig] instance.
  SitesConfig({
    required this.name,
    this.settings = const [],
  });

  String name;

  List<SitesSetting> settings;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SitesConfig &&
          other.name == name &&
          _deepEquality.equals(other.settings, settings);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) + (settings.hashCode);

  @override
  String toString() => 'SitesConfig[name=$name, settings=$settings]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    json[r'settings'] = this.settings;
    return json;
  }

  /// Returns a new [SitesConfig] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SitesConfig? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SitesConfig[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SitesConfig[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SitesConfig(
        name: mapValueOfType<String>(json, r'name')!,
        settings: SitesSetting.listFromJson(json[r'settings']),
      );
    }
    return null;
  }

  static List<SitesConfig> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SitesConfig>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SitesConfig.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SitesConfig> mapFromJson(dynamic json) {
    final map = <String, SitesConfig>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SitesConfig.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SitesConfig-objects as value to a dart map
  static Map<String, List<SitesConfig>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SitesConfig>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SitesConfig.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'settings',
  };
}
