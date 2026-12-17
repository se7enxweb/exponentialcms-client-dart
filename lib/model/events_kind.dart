//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EventsKind {
  /// Returns a new [EventsKind] instance.
  EventsKind({
    required this.kind,
    required this.origin,
    required this.description,
  });

  String kind;

  /// content: sent without asking; explicit and package: only when asked for by name.
  EventsKindOriginEnum origin;

  String description;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EventsKind &&
          other.kind == kind &&
          other.origin == origin &&
          other.description == description;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (kind.hashCode) + (origin.hashCode) + (description.hashCode);

  @override
  String toString() =>
      'EventsKind[kind=$kind, origin=$origin, description=$description]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'kind'] = this.kind;
    json[r'origin'] = this.origin;
    json[r'description'] = this.description;
    return json;
  }

  /// Returns a new [EventsKind] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EventsKind? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EventsKind[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EventsKind[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EventsKind(
        kind: mapValueOfType<String>(json, r'kind')!,
        origin: EventsKindOriginEnum.fromJson(json[r'origin'])!,
        description: mapValueOfType<String>(json, r'description')!,
      );
    }
    return null;
  }

  static List<EventsKind> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EventsKind>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EventsKind.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EventsKind> mapFromJson(dynamic json) {
    final map = <String, EventsKind>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EventsKind.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EventsKind-objects as value to a dart map
  static Map<String, List<EventsKind>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EventsKind>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EventsKind.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'kind',
    'origin',
    'description',
  };
}

/// content: sent without asking; explicit and package: only when asked for by name.
class EventsKindOriginEnum {
  /// Instantiate a new enum with the provided [value].
  const EventsKindOriginEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const content = EventsKindOriginEnum._(r'content');
  static const explicit = EventsKindOriginEnum._(r'explicit');
  static const package = EventsKindOriginEnum._(r'package');

  /// List of all possible values in this [enum][EventsKindOriginEnum].
  static const values = <EventsKindOriginEnum>[
    content,
    explicit,
    package,
  ];

  static EventsKindOriginEnum? fromJson(dynamic value) =>
      EventsKindOriginEnumTypeTransformer().decode(value);

  static List<EventsKindOriginEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EventsKindOriginEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EventsKindOriginEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EventsKindOriginEnum] to String,
/// and [decode] dynamic data back to [EventsKindOriginEnum].
class EventsKindOriginEnumTypeTransformer {
  factory EventsKindOriginEnumTypeTransformer() =>
      _instance ??= const EventsKindOriginEnumTypeTransformer._();

  const EventsKindOriginEnumTypeTransformer._();

  String encode(EventsKindOriginEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EventsKindOriginEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EventsKindOriginEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'content':
          return EventsKindOriginEnum.content;
        case r'explicit':
          return EventsKindOriginEnum.explicit;
        case r'package':
          return EventsKindOriginEnum.package;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EventsKindOriginEnumTypeTransformer] instance.
  static EventsKindOriginEnumTypeTransformer? _instance;
}
