//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class FeedsAuthor {
  /// Returns a new [FeedsAuthor] instance.
  FeedsAuthor({
    required this.name,
  });

  String name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is FeedsAuthor && other.name == name;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode);

  @override
  String toString() => 'FeedsAuthor[name=$name]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    return json;
  }

  /// Returns a new [FeedsAuthor] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static FeedsAuthor? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "FeedsAuthor[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "FeedsAuthor[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return FeedsAuthor(
        name: mapValueOfType<String>(json, r'name')!,
      );
    }
    return null;
  }

  static List<FeedsAuthor> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <FeedsAuthor>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = FeedsAuthor.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, FeedsAuthor> mapFromJson(dynamic json) {
    final map = <String, FeedsAuthor>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = FeedsAuthor.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of FeedsAuthor-objects as value to a dart map
  static Map<String, List<FeedsAuthor>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<FeedsAuthor>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = FeedsAuthor.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
  };
}
