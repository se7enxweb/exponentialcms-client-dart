//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class NotificationsTypePreference {
  /// Returns a new [NotificationsTypePreference] instance.
  NotificationsTypePreference({
    required this.type,
    required this.label,
    this.channels = const [],
  });

  String type;

  String label;

  /// The channels the site sends the type to; only these can be switched.
  List<NotificationsChannelPreference> channels;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationsTypePreference &&
          other.type == type &&
          other.label == label &&
          _deepEquality.equals(other.channels, channels);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (type.hashCode) + (label.hashCode) + (channels.hashCode);

  @override
  String toString() =>
      'NotificationsTypePreference[type=$type, label=$label, channels=$channels]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'type'] = this.type;
    json[r'label'] = this.label;
    json[r'channels'] = this.channels;
    return json;
  }

  /// Returns a new [NotificationsTypePreference] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static NotificationsTypePreference? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "NotificationsTypePreference[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "NotificationsTypePreference[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return NotificationsTypePreference(
        type: mapValueOfType<String>(json, r'type')!,
        label: mapValueOfType<String>(json, r'label')!,
        channels:
            NotificationsChannelPreference.listFromJson(json[r'channels']),
      );
    }
    return null;
  }

  static List<NotificationsTypePreference> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <NotificationsTypePreference>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = NotificationsTypePreference.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, NotificationsTypePreference> mapFromJson(dynamic json) {
    final map = <String, NotificationsTypePreference>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = NotificationsTypePreference.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of NotificationsTypePreference-objects as value to a dart map
  static Map<String, List<NotificationsTypePreference>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<NotificationsTypePreference>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = NotificationsTypePreference.listFromJson(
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
