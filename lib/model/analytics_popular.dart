//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AnalyticsPopular {
  /// Returns a new [AnalyticsPopular] instance.
  AnalyticsPopular({
    required this.subtree,
    this.items = const [],
  });

  int subtree;

  List<AnalyticsViewCount> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AnalyticsPopular &&
          other.subtree == subtree &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (subtree.hashCode) + (items.hashCode);

  @override
  String toString() => 'AnalyticsPopular[subtree=$subtree, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'subtree'] = this.subtree;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [AnalyticsPopular] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AnalyticsPopular? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AnalyticsPopular[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AnalyticsPopular[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AnalyticsPopular(
        subtree: mapValueOfType<int>(json, r'subtree')!,
        items: AnalyticsViewCount.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<AnalyticsPopular> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AnalyticsPopular>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AnalyticsPopular.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AnalyticsPopular> mapFromJson(dynamic json) {
    final map = <String, AnalyticsPopular>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AnalyticsPopular.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AnalyticsPopular-objects as value to a dart map
  static Map<String, List<AnalyticsPopular>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AnalyticsPopular>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AnalyticsPopular.listFromJson(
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
    'items',
  };
}
