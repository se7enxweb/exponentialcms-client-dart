//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class NotificationsChanged {
  /// Returns a new [NotificationsChanged] instance.
  NotificationsChanged({
    required this.changed,
    required this.unread,
  });

  /// How many notifications changed.
  int changed;

  int unread;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationsChanged &&
          other.changed == changed &&
          other.unread == unread;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (changed.hashCode) + (unread.hashCode);

  @override
  String toString() => 'NotificationsChanged[changed=$changed, unread=$unread]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'changed'] = this.changed;
    json[r'unread'] = this.unread;
    return json;
  }

  /// Returns a new [NotificationsChanged] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static NotificationsChanged? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "NotificationsChanged[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "NotificationsChanged[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return NotificationsChanged(
        changed: mapValueOfType<int>(json, r'changed')!,
        unread: mapValueOfType<int>(json, r'unread')!,
      );
    }
    return null;
  }

  static List<NotificationsChanged> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <NotificationsChanged>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = NotificationsChanged.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, NotificationsChanged> mapFromJson(dynamic json) {
    final map = <String, NotificationsChanged>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = NotificationsChanged.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of NotificationsChanged-objects as value to a dart map
  static Map<String, List<NotificationsChanged>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<NotificationsChanged>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = NotificationsChanged.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'changed',
    'unread',
  };
}
