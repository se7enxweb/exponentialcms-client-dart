//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class FormsSubmitted {
  /// Returns a new [FormsSubmitted] instance.
  FormsSubmitted({
    required this.collectionId,
    required this.handling,
    required this.mailSent,
  });

  int collectionId;

  String handling;

  /// The collector's mail was handed to the mail transport (collect.ini SendEmailList); the submission is stored either way.
  bool mailSent;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FormsSubmitted &&
          other.collectionId == collectionId &&
          other.handling == handling &&
          other.mailSent == mailSent;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (collectionId.hashCode) + (handling.hashCode) + (mailSent.hashCode);

  @override
  String toString() =>
      'FormsSubmitted[collectionId=$collectionId, handling=$handling, mailSent=$mailSent]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'collectionId'] = this.collectionId;
    json[r'handling'] = this.handling;
    json[r'mailSent'] = this.mailSent;
    return json;
  }

  /// Returns a new [FormsSubmitted] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static FormsSubmitted? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "FormsSubmitted[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "FormsSubmitted[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return FormsSubmitted(
        collectionId: mapValueOfType<int>(json, r'collectionId')!,
        handling: mapValueOfType<String>(json, r'handling')!,
        mailSent: mapValueOfType<bool>(json, r'mailSent')!,
      );
    }
    return null;
  }

  static List<FormsSubmitted> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <FormsSubmitted>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FormsSubmitted.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, FormsSubmitted> mapFromJson(dynamic json) {
    final map = <String, FormsSubmitted>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = FormsSubmitted.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of FormsSubmitted-objects as value to a dart map
  static Map<String, List<FormsSubmitted>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<FormsSubmitted>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = FormsSubmitted.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'collectionId',
    'handling',
    'mailSent',
  };
}
