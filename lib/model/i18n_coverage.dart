//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class I18nCoverage {
  /// Returns a new [I18nCoverage] instance.
  I18nCoverage({
    required this.subtree,
    required this.total,
    this.languages = const [],
  });

  int subtree;

  /// Published content items in the subtree.
  int total;

  List<I18nCoverageEntry> languages;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is I18nCoverage &&
          other.subtree == subtree &&
          other.total == total &&
          _deepEquality.equals(other.languages, languages);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (subtree.hashCode) + (total.hashCode) + (languages.hashCode);

  @override
  String toString() =>
      'I18nCoverage[subtree=$subtree, total=$total, languages=$languages]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'subtree'] = this.subtree;
    json[r'total'] = this.total;
    json[r'languages'] = this.languages;
    return json;
  }

  /// Returns a new [I18nCoverage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static I18nCoverage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "I18nCoverage[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "I18nCoverage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return I18nCoverage(
        subtree: mapValueOfType<int>(json, r'subtree')!,
        total: mapValueOfType<int>(json, r'total')!,
        languages: I18nCoverageEntry.listFromJson(json[r'languages']),
      );
    }
    return null;
  }

  static List<I18nCoverage> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <I18nCoverage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = I18nCoverage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, I18nCoverage> mapFromJson(dynamic json) {
    final map = <String, I18nCoverage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = I18nCoverage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of I18nCoverage-objects as value to a dart map
  static Map<String, List<I18nCoverage>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<I18nCoverage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = I18nCoverage.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'subtree',
    'total',
    'languages',
  };
}
