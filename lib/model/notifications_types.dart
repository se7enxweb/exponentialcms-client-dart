//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class NotificationsTypes {
  /// Returns a new [NotificationsTypes] instance.
  NotificationsTypes({
    this.items = const [],
  });

  List<NotificationsType> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationsTypes && _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (items.hashCode);

  @override
  String toString() => 'NotificationsTypes[items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [NotificationsTypes] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static NotificationsTypes? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "NotificationsTypes[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "NotificationsTypes[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return NotificationsTypes(
        items: NotificationsType.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<NotificationsTypes> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <NotificationsTypes>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = NotificationsTypes.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, NotificationsTypes> mapFromJson(dynamic json) {
    final map = <String, NotificationsTypes>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = NotificationsTypes.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of NotificationsTypes-objects as value to a dart map
  static Map<String, List<NotificationsTypes>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<NotificationsTypes>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = NotificationsTypes.listFromJson(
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
