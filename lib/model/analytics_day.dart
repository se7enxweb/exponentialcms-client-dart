//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AnalyticsDay {
  /// Returns a new [AnalyticsDay] instance.
  AnalyticsDay({
    required this.date,
    required this.total,
    this.classes = const [],
  });

  /// YYYY-MM-DD (UTC).
  String date;

  int total;

  List<AnalyticsClassCount> classes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnalyticsDay &&
          other.date == date &&
          other.total == total &&
          _deepEquality.equals(other.classes, classes);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (date.hashCode) + (total.hashCode) + (classes.hashCode);

  @override
  String toString() =>
      'AnalyticsDay[date=$date, total=$total, classes=$classes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'date'] = this.date;
    json[r'total'] = this.total;
    json[r'classes'] = this.classes;
    return json;
  }

  /// Returns a new [AnalyticsDay] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AnalyticsDay? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AnalyticsDay[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AnalyticsDay[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AnalyticsDay(
        date: mapValueOfType<String>(json, r'date')!,
        total: mapValueOfType<int>(json, r'total')!,
        classes: AnalyticsClassCount.listFromJson(json[r'classes']),
      );
    }
    return null;
  }

  static List<AnalyticsDay> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AnalyticsDay>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AnalyticsDay.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AnalyticsDay> mapFromJson(dynamic json) {
    final map = <String, AnalyticsDay>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AnalyticsDay.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AnalyticsDay-objects as value to a dart map
  static Map<String, List<AnalyticsDay>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AnalyticsDay>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AnalyticsDay.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'date',
    'total',
    'classes',
  };
}
