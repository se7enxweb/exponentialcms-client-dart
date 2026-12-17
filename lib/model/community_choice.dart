//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommunityChoice {
  /// Returns a new [CommunityChoice] instance.
  CommunityChoice({
    required this.id,
    required this.value,
    required this.votes,
    required this.percent,
  });

  int id;

  String value;

  int votes;

  num percent;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommunityChoice &&
          other.id == id &&
          other.value == value &&
          other.votes == votes &&
          other.percent == percent;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) + (value.hashCode) + (votes.hashCode) + (percent.hashCode);

  @override
  String toString() =>
      'CommunityChoice[id=$id, value=$value, votes=$votes, percent=$percent]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'value'] = this.value;
    json[r'votes'] = this.votes;
    json[r'percent'] = this.percent;
    return json;
  }

  /// Returns a new [CommunityChoice] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommunityChoice? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommunityChoice[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommunityChoice[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommunityChoice(
        id: mapValueOfType<int>(json, r'id')!,
        value: mapValueOfType<String>(json, r'value')!,
        votes: mapValueOfType<int>(json, r'votes')!,
        percent: num.parse('${json[r'percent']}'),
      );
    }
    return null;
  }

  static List<CommunityChoice> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommunityChoice>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommunityChoice.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommunityChoice> mapFromJson(dynamic json) {
    final map = <String, CommunityChoice>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommunityChoice.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommunityChoice-objects as value to a dart map
  static Map<String, List<CommunityChoice>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommunityChoice>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommunityChoice.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'value',
    'votes',
    'percent',
  };
}
