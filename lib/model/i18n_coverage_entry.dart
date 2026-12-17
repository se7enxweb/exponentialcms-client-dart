//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class I18nCoverageEntry {
  /// Returns a new [I18nCoverageEntry] instance.
  I18nCoverageEntry({
    required this.locale,
    required this.translated,
    required this.percent,
  });

  String locale;

  int translated;

  num percent;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is I18nCoverageEntry &&
          other.locale == locale &&
          other.translated == translated &&
          other.percent == percent;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (locale.hashCode) + (translated.hashCode) + (percent.hashCode);

  @override
  String toString() =>
      'I18nCoverageEntry[locale=$locale, translated=$translated, percent=$percent]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'locale'] = this.locale;
    json[r'translated'] = this.translated;
    json[r'percent'] = this.percent;
    return json;
  }

  /// Returns a new [I18nCoverageEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static I18nCoverageEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "I18nCoverageEntry[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "I18nCoverageEntry[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return I18nCoverageEntry(
        locale: mapValueOfType<String>(json, r'locale')!,
        translated: mapValueOfType<int>(json, r'translated')!,
        percent: num.parse('${json[r'percent']}'),
      );
    }
    return null;
  }

  static List<I18nCoverageEntry> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <I18nCoverageEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = I18nCoverageEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, I18nCoverageEntry> mapFromJson(dynamic json) {
    final map = <String, I18nCoverageEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = I18nCoverageEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of I18nCoverageEntry-objects as value to a dart map
  static Map<String, List<I18nCoverageEntry>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<I18nCoverageEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = I18nCoverageEntry.listFromJson(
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
    'translated',
    'percent',
  };
}
