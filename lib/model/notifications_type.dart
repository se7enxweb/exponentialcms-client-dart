//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class NotificationsType {
  /// Returns a new [NotificationsType] instance.
  NotificationsType({
    required this.type,
    required this.label,
    this.channels = const [],
  });

  String type;

  String label;

  /// Where a notification of the type goes here (usernotification.ini [Subscriptions]).
  List<String> channels;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationsType &&
          other.type == type &&
          other.label == label &&
          _deepEquality.equals(other.channels, channels);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (type.hashCode) + (label.hashCode) + (channels.hashCode);

  @override
  String toString() =>
      'NotificationsType[type=$type, label=$label, channels=$channels]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'type'] = this.type;
    json[r'label'] = this.label;
    json[r'channels'] = this.channels;
    return json;
  }

  /// Returns a new [NotificationsType] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static NotificationsType? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "NotificationsType[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "NotificationsType[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return NotificationsType(
        type: mapValueOfType<String>(json, r'type')!,
        label: mapValueOfType<String>(json, r'label')!,
        channels: json[r'channels'] is Iterable
            ? (json[r'channels'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<NotificationsType> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <NotificationsType>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = NotificationsType.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, NotificationsType> mapFromJson(dynamic json) {
    final map = <String, NotificationsType>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = NotificationsType.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of NotificationsType-objects as value to a dart map
  static Map<String, List<NotificationsType>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<NotificationsType>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = NotificationsType.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'type',
    'label',
    'channels',
  };
}
