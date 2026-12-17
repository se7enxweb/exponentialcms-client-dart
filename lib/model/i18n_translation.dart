//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class I18nTranslation {
  /// Returns a new [I18nTranslation] instance.
  I18nTranslation({
    required this.locale,
    required this.name,
    required this.main,
    required this.modified,
    required this.outdated,
  });

  String locale;

  /// The content name in this language.
  String name;

  bool main;

  /// ISO 8601: the last edit of this translation.
  String? modified;

  /// The main language was edited after this translation.
  bool outdated;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is I18nTranslation &&
          other.locale == locale &&
          other.name == name &&
          other.main == main &&
          other.modified == modified &&
          other.outdated == outdated;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (locale.hashCode) +
      (name.hashCode) +
      (main.hashCode) +
      (modified == null ? 0 : modified!.hashCode) +
      (outdated.hashCode);

  @override
  String toString() =>
      'I18nTranslation[locale=$locale, name=$name, main=$main, modified=$modified, outdated=$outdated]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'locale'] = this.locale;
    json[r'name'] = this.name;
    json[r'main'] = this.main;
    if (this.modified != null) {
      json[r'modified'] = this.modified;
    } else {
      json[r'modified'] = null;
    }
    json[r'outdated'] = this.outdated;
    return json;
  }

  /// Returns a new [I18nTranslation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static I18nTranslation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "I18nTranslation[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "I18nTranslation[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return I18nTranslation(
        locale: mapValueOfType<String>(json, r'locale')!,
        name: mapValueOfType<String>(json, r'name')!,
        main: mapValueOfType<bool>(json, r'main')!,
        modified: mapValueOfType<String>(json, r'modified'),
        outdated: mapValueOfType<bool>(json, r'outdated')!,
      );
    }
    return null;
  }

  static List<I18nTranslation> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <I18nTranslation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = I18nTranslation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, I18nTranslation> mapFromJson(dynamic json) {
    final map = <String, I18nTranslation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = I18nTranslation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of I18nTranslation-objects as value to a dart map
  static Map<String, List<I18nTranslation>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<I18nTranslation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = I18nTranslation.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'locale',
    'name',
    'main',
    'modified',
    'outdated',
  };
}
