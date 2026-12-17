//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class I18nLanguages {
  /// Returns a new [I18nLanguages] instance.
  I18nLanguages({
    required this.siteaccess,
    this.fallback = const [],
    required this.showUntranslated,
    this.all = const [],
  });

  String siteaccess;

  /// SiteLanguageList[]: the first is the main language of the siteaccess, then the order missing translations fall back through.
  List<I18nLanguage> fallback;

  /// Content in none of these languages is shown in its own main language.
  bool showUntranslated;

  /// Every content language of the installation.
  List<I18nLanguage> all;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is I18nLanguages &&
          other.siteaccess == siteaccess &&
          _deepEquality.equals(other.fallback, fallback) &&
          other.showUntranslated == showUntranslated &&
          _deepEquality.equals(other.all, all);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (siteaccess.hashCode) +
      (fallback.hashCode) +
      (showUntranslated.hashCode) +
      (all.hashCode);

  @override
  String toString() =>
      'I18nLanguages[siteaccess=$siteaccess, fallback=$fallback, showUntranslated=$showUntranslated, all=$all]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'siteaccess'] = this.siteaccess;
    json[r'fallback'] = this.fallback;
    json[r'showUntranslated'] = this.showUntranslated;
    json[r'all'] = this.all;
    return json;
  }

  /// Returns a new [I18nLanguages] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static I18nLanguages? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "I18nLanguages[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "I18nLanguages[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return I18nLanguages(
        siteaccess: mapValueOfType<String>(json, r'siteaccess')!,
        fallback: I18nLanguage.listFromJson(json[r'fallback']),
        showUntranslated: mapValueOfType<bool>(json, r'showUntranslated')!,
        all: I18nLanguage.listFromJson(json[r'all']),
      );
    }
    return null;
  }

  static List<I18nLanguages> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <I18nLanguages>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = I18nLanguages.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, I18nLanguages> mapFromJson(dynamic json) {
    final map = <String, I18nLanguages>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = I18nLanguages.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of I18nLanguages-objects as value to a dart map
  static Map<String, List<I18nLanguages>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<I18nLanguages>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = I18nLanguages.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'siteaccess',
    'fallback',
    'showUntranslated',
    'all',
  };
}
