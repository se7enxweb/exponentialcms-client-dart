//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommunityStars {
  /// Returns a new [CommunityStars] instance.
  CommunityStars({
    required this.average,
    required this.count,
    this.stars = const [],
  });

  num? average;

  int count;

  /// The number of reviews with 1, 2, 3, 4 and 5 stars.
  List<int> stars;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommunityStars &&
          other.average == average &&
          other.count == count &&
          _deepEquality.equals(other.stars, stars);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (average == null ? 0 : average!.hashCode) +
      (count.hashCode) +
      (stars.hashCode);

  @override
  String toString() =>
      'CommunityStars[average=$average, count=$count, stars=$stars]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.average != null) {
      json[r'average'] = this.average;
    } else {
      json[r'average'] = null;
    }
    json[r'count'] = this.count;
    json[r'stars'] = this.stars;
    return json;
  }

  /// Returns a new [CommunityStars] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommunityStars? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommunityStars[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommunityStars[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommunityStars(
        average:
            json[r'average'] == null ? null : num.parse('${json[r'average']}'),
        count: mapValueOfType<int>(json, r'count')!,
        stars: json[r'stars'] is Iterable
            ? (json[r'stars'] as Iterable).cast<int>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<CommunityStars> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommunityStars>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommunityStars.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommunityStars> mapFromJson(dynamic json) {
    final map = <String, CommunityStars>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommunityStars.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommunityStars-objects as value to a dart map
  static Map<String, List<CommunityStars>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommunityStars>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommunityStars.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'average',
    'count',
    'stars',
  };
}
