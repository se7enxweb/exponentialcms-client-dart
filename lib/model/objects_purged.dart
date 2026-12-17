//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ObjectsPurged {
  /// Returns a new [ObjectsPurged] instance.
  ObjectsPurged({
    required this.purged,
    this.skipped = const [],
  });

  /// Objects purged for good.
  int purged;

  /// Ids that are not in the trash: untouched.
  List<int> skipped;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ObjectsPurged &&
          other.purged == purged &&
          _deepEquality.equals(other.skipped, skipped);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (purged.hashCode) + (skipped.hashCode);

  @override
  String toString() => 'ObjectsPurged[purged=$purged, skipped=$skipped]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'purged'] = this.purged;
    json[r'skipped'] = this.skipped;
    return json;
  }

  /// Returns a new [ObjectsPurged] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ObjectsPurged? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ObjectsPurged[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ObjectsPurged[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ObjectsPurged(
        purged: mapValueOfType<int>(json, r'purged')!,
        skipped: json[r'skipped'] is Iterable
            ? (json[r'skipped'] as Iterable).cast<int>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<ObjectsPurged> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ObjectsPurged>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ObjectsPurged.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ObjectsPurged> mapFromJson(dynamic json) {
    final map = <String, ObjectsPurged>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ObjectsPurged.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ObjectsPurged-objects as value to a dart map
  static Map<String, List<ObjectsPurged>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ObjectsPurged>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ObjectsPurged.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'purged',
    'skipped',
  };
}
