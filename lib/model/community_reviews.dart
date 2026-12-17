//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommunityReviews {
  /// Returns a new [CommunityReviews] instance.
  CommunityReviews({
    required this.summary,
    this.items = const [],
  });

  CommunityStars summary;

  List<CommunityEntry> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommunityReviews &&
          other.summary == summary &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (summary.hashCode) + (items.hashCode);

  @override
  String toString() => 'CommunityReviews[summary=$summary, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'summary'] = this.summary;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [CommunityReviews] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommunityReviews? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommunityReviews[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommunityReviews[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommunityReviews(
        summary: CommunityStars.fromJson(json[r'summary'])!,
        items: CommunityEntry.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<CommunityReviews> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommunityReviews>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommunityReviews.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommunityReviews> mapFromJson(dynamic json) {
    final map = <String, CommunityReviews>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommunityReviews.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommunityReviews-objects as value to a dart map
  static Map<String, List<CommunityReviews>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommunityReviews>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommunityReviews.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'summary',
    'items',
  };
}
