//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class NotificationsChannelPreference {
  /// Returns a new [NotificationsChannelPreference] instance.
  NotificationsChannelPreference({
    required this.channel,
    required this.enabled,
    required this.required_,
    required this.available,
  });

  String channel;

  /// The requester gets notifications of the type on this channel.
  bool enabled;

  /// Cannot be switched off (the system channel: the list and the bell).
  bool required_;

  /// The channel works on this installation now (an e-mail transport is set up ...).
  bool available;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationsChannelPreference &&
          other.channel == channel &&
          other.enabled == enabled &&
          other.required_ == required_ &&
          other.available == available;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (channel.hashCode) +
      (enabled.hashCode) +
      (required_.hashCode) +
      (available.hashCode);

  @override
  String toString() =>
      'NotificationsChannelPreference[channel=$channel, enabled=$enabled, required_=$required_, available=$available]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'channel'] = this.channel;
    json[r'enabled'] = this.enabled;
    json[r'required'] = this.required_;
    json[r'available'] = this.available;
    return json;
  }

  /// Returns a new [NotificationsChannelPreference] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static NotificationsChannelPreference? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "NotificationsChannelPreference[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "NotificationsChannelPreference[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return NotificationsChannelPreference(
        channel: mapValueOfType<String>(json, r'channel')!,
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        required_: mapValueOfType<bool>(json, r'required')!,
        available: mapValueOfType<bool>(json, r'available')!,
      );
    }
    return null;
  }

  static List<NotificationsChannelPreference> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <NotificationsChannelPreference>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = NotificationsChannelPreference.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, NotificationsChannelPreference> mapFromJson(dynamic json) {
    final map = <String, NotificationsChannelPreference>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = NotificationsChannelPreference.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of NotificationsChannelPreference-objects as value to a dart map
  static Map<String, List<NotificationsChannelPreference>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<NotificationsChannelPreference>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = NotificationsChannelPreference.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'channel',
    'enabled',
    'required',
    'available',
  };
}
