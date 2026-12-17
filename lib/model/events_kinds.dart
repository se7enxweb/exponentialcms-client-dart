//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EventsKinds {
  /// Returns a new [EventsKinds] instance.
  EventsKinds({
    this.items = const [],
    required this.journal,
  });

  List<EventsKind> items;

  /// The journal is written here (the GraphQL API is on and somebody listens).
  bool journal;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EventsKinds &&
          _deepEquality.equals(other.items, items) &&
          other.journal == journal;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (items.hashCode) + (journal.hashCode);

  @override
  String toString() => 'EventsKinds[items=$items, journal=$journal]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'items'] = this.items;
    json[r'journal'] = this.journal;
    return json;
  }

  /// Returns a new [EventsKinds] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EventsKinds? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EventsKinds[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EventsKinds[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EventsKinds(
        items: EventsKind.listFromJson(json[r'items']),
        journal: mapValueOfType<bool>(json, r'journal')!,
      );
    }
    return null;
  }

  static List<EventsKinds> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EventsKinds>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EventsKinds.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EventsKinds> mapFromJson(dynamic json) {
    final map = <String, EventsKinds>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EventsKinds.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EventsKinds-objects as value to a dart map
  static Map<String, List<EventsKinds>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EventsKinds>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EventsKinds.listFromJson(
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
    'journal',
  };
}
