//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EventsFeed {
  /// Returns a new [EventsFeed] instance.
  EventsFeed({
    this.events = const [],
    required this.position,
    required this.lost,
    required this.more,
  });

  List<EventsEvent> events;

  /// Where the next request starts (after=).
  String position;

  /// The cursor was older than the journal files kept: events between were lost.
  bool lost;

  /// More events wait after position: ask again at once.
  bool more;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EventsFeed &&
          _deepEquality.equals(other.events, events) &&
          other.position == position &&
          other.lost == lost &&
          other.more == more;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (events.hashCode) +
      (position.hashCode) +
      (lost.hashCode) +
      (more.hashCode);

  @override
  String toString() =>
      'EventsFeed[events=$events, position=$position, lost=$lost, more=$more]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'events'] = this.events;
    json[r'position'] = this.position;
    json[r'lost'] = this.lost;
    json[r'more'] = this.more;
    return json;
  }

  /// Returns a new [EventsFeed] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EventsFeed? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EventsFeed[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EventsFeed[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EventsFeed(
        events: EventsEvent.listFromJson(json[r'events']),
        position: mapValueOfType<String>(json, r'position')!,
        lost: mapValueOfType<bool>(json, r'lost')!,
        more: mapValueOfType<bool>(json, r'more')!,
      );
    }
    return null;
  }

  static List<EventsFeed> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EventsFeed>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EventsFeed.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EventsFeed> mapFromJson(dynamic json) {
    final map = <String, EventsFeed>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EventsFeed.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EventsFeed-objects as value to a dart map
  static Map<String, List<EventsFeed>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EventsFeed>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EventsFeed.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'events',
    'position',
    'lost',
    'more',
  };
}
