//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccessChecks {
  /// Returns a new [AccessChecks] instance.
  AccessChecks({
    this.items = const [],
  });

  /// One per distinct pair of functions, in its order.
  List<AccessResult> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccessChecks && _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (items.hashCode);

  @override
  String toString() => 'AccessChecks[items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [AccessChecks] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccessChecks? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccessChecks[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccessChecks[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccessChecks(
        items: AccessResult.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<AccessChecks> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccessChecks>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccessChecks.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccessChecks> mapFromJson(dynamic json) {
    final map = <String, AccessChecks>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccessChecks.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccessChecks-objects as value to a dart map
  static Map<String, List<AccessChecks>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccessChecks>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccessChecks.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'items',
  };
}
