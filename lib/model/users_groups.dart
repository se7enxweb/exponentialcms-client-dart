//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UsersGroups {
  /// Returns a new [UsersGroups] instance.
  UsersGroups({
    required this.rootNodeId,
    this.items = const [],
  });

  int rootNodeId;

  List<UsersGroup> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UsersGroups &&
          other.rootNodeId == rootNodeId &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (rootNodeId.hashCode) + (items.hashCode);

  @override
  String toString() => 'UsersGroups[rootNodeId=$rootNodeId, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'rootNodeId'] = this.rootNodeId;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [UsersGroups] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UsersGroups? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UsersGroups[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UsersGroups[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UsersGroups(
        rootNodeId: mapValueOfType<int>(json, r'rootNodeId')!,
        items: UsersGroup.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<UsersGroups> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UsersGroups>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersGroups.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UsersGroups> mapFromJson(dynamic json) {
    final map = <String, UsersGroups>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UsersGroups.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UsersGroups-objects as value to a dart map
  static Map<String, List<UsersGroups>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UsersGroups>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UsersGroups.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'rootNodeId',
    'items',
  };
}
