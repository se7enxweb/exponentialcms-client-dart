//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommunityPollResults {
  /// Returns a new [CommunityPollResults] instance.
  CommunityPollResults({
    required this.nodeId,
    required this.question,
    required this.total,
    this.choices = const [],
  });

  int nodeId;

  String question;

  int total;

  List<CommunityChoice> choices;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommunityPollResults &&
          other.nodeId == nodeId &&
          other.question == question &&
          other.total == total &&
          _deepEquality.equals(other.choices, choices);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (question.hashCode) +
      (total.hashCode) +
      (choices.hashCode);

  @override
  String toString() =>
      'CommunityPollResults[nodeId=$nodeId, question=$question, total=$total, choices=$choices]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'question'] = this.question;
    json[r'total'] = this.total;
    json[r'choices'] = this.choices;
    return json;
  }

  /// Returns a new [CommunityPollResults] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommunityPollResults? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommunityPollResults[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommunityPollResults[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommunityPollResults(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        question: mapValueOfType<String>(json, r'question')!,
        total: mapValueOfType<int>(json, r'total')!,
        choices: CommunityChoice.listFromJson(json[r'choices']),
      );
    }
    return null;
  }

  static List<CommunityPollResults> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommunityPollResults>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommunityPollResults.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommunityPollResults> mapFromJson(dynamic json) {
    final map = <String, CommunityPollResults>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommunityPollResults.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommunityPollResults-objects as value to a dart map
  static Map<String, List<CommunityPollResults>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommunityPollResults>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommunityPollResults.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'nodeId',
    'question',
    'total',
    'choices',
  };
}
