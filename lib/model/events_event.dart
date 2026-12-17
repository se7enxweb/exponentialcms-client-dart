//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EventsEvent {
  /// Returns a new [EventsEvent] instance.
  EventsEvent({
    required this.position,
    required this.id,
    required this.event,
    required this.time,
    required this.objectId,
    required this.remoteId,
    required this.version,
    required this.classIdentifier,
    required this.name,
    required this.language,
    this.languages = const [],
    this.nodeIds = const [],
    required this.mainNodeId,
    this.parentNodeIds = const [],
    required this.oldParentNodeId,
    required this.newParentNodeId,
    required this.mutation,
    required this.migration,
    this.objectIds = const [],
    this.purgeTags = const [],
    this.data,
  });

  /// The cursor after this event.
  String position;

  String id;

  String event;

  String time;

  int? objectId;

  String? remoteId;

  int? version;

  String? classIdentifier;

  String? name;

  String? language;

  List<String> languages;

  List<int> nodeIds;

  int? mainNodeId;

  List<int> parentNodeIds;

  int? oldParentNodeId;

  int? newParentNodeId;

  String? mutation;

  /// The migration that made the change.
  String? migration;

  /// The objects of a migration's summary event.
  List<int> objectIds;

  /// The cache tags the event may have made stale.
  List<String> purgeTags;

  /// The declared fields of an event of a package kind, or of a cache clear.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Object? data;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EventsEvent &&
          other.position == position &&
          other.id == id &&
          other.event == event &&
          other.time == time &&
          other.objectId == objectId &&
          other.remoteId == remoteId &&
          other.version == version &&
          other.classIdentifier == classIdentifier &&
          other.name == name &&
          other.language == language &&
          _deepEquality.equals(other.languages, languages) &&
          _deepEquality.equals(other.nodeIds, nodeIds) &&
          other.mainNodeId == mainNodeId &&
          _deepEquality.equals(other.parentNodeIds, parentNodeIds) &&
          other.oldParentNodeId == oldParentNodeId &&
          other.newParentNodeId == newParentNodeId &&
          other.mutation == mutation &&
          other.migration == migration &&
          _deepEquality.equals(other.objectIds, objectIds) &&
          _deepEquality.equals(other.purgeTags, purgeTags) &&
          other.data == data;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (position.hashCode) +
      (id.hashCode) +
      (event.hashCode) +
      (time.hashCode) +
      (objectId == null ? 0 : objectId!.hashCode) +
      (remoteId == null ? 0 : remoteId!.hashCode) +
      (version == null ? 0 : version!.hashCode) +
      (classIdentifier == null ? 0 : classIdentifier!.hashCode) +
      (name == null ? 0 : name!.hashCode) +
      (language == null ? 0 : language!.hashCode) +
      (languages.hashCode) +
      (nodeIds.hashCode) +
      (mainNodeId == null ? 0 : mainNodeId!.hashCode) +
      (parentNodeIds.hashCode) +
      (oldParentNodeId == null ? 0 : oldParentNodeId!.hashCode) +
      (newParentNodeId == null ? 0 : newParentNodeId!.hashCode) +
      (mutation == null ? 0 : mutation!.hashCode) +
      (migration == null ? 0 : migration!.hashCode) +
      (objectIds.hashCode) +
      (purgeTags.hashCode) +
      (data == null ? 0 : data!.hashCode);

  @override
  String toString() =>
      'EventsEvent[position=$position, id=$id, event=$event, time=$time, objectId=$objectId, remoteId=$remoteId, version=$version, classIdentifier=$classIdentifier, name=$name, language=$language, languages=$languages, nodeIds=$nodeIds, mainNodeId=$mainNodeId, parentNodeIds=$parentNodeIds, oldParentNodeId=$oldParentNodeId, newParentNodeId=$newParentNodeId, mutation=$mutation, migration=$migration, objectIds=$objectIds, purgeTags=$purgeTags, data=$data]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'position'] = this.position;
    json[r'id'] = this.id;
    json[r'event'] = this.event;
    json[r'time'] = this.time;
    if (this.objectId != null) {
      json[r'objectId'] = this.objectId;
    } else {
      json[r'objectId'] = null;
    }
    if (this.remoteId != null) {
      json[r'remoteId'] = this.remoteId;
    } else {
      json[r'remoteId'] = null;
    }
    if (this.version != null) {
      json[r'version'] = this.version;
    } else {
      json[r'version'] = null;
    }
    if (this.classIdentifier != null) {
      json[r'classIdentifier'] = this.classIdentifier;
    } else {
      json[r'classIdentifier'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.language != null) {
      json[r'language'] = this.language;
    } else {
      json[r'language'] = null;
    }
    json[r'languages'] = this.languages;
    json[r'nodeIds'] = this.nodeIds;
    if (this.mainNodeId != null) {
      json[r'mainNodeId'] = this.mainNodeId;
    } else {
      json[r'mainNodeId'] = null;
    }
    json[r'parentNodeIds'] = this.parentNodeIds;
    if (this.oldParentNodeId != null) {
      json[r'oldParentNodeId'] = this.oldParentNodeId;
    } else {
      json[r'oldParentNodeId'] = null;
    }
    if (this.newParentNodeId != null) {
      json[r'newParentNodeId'] = this.newParentNodeId;
    } else {
      json[r'newParentNodeId'] = null;
    }
    if (this.mutation != null) {
      json[r'mutation'] = this.mutation;
    } else {
      json[r'mutation'] = null;
    }
    if (this.migration != null) {
      json[r'migration'] = this.migration;
    } else {
      json[r'migration'] = null;
    }
    json[r'objectIds'] = this.objectIds;
    json[r'purgeTags'] = this.purgeTags;
    if (this.data != null) {
      json[r'data'] = this.data;
    } else {
      json[r'data'] = null;
    }
    return json;
  }

  /// Returns a new [EventsEvent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EventsEvent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EventsEvent[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EventsEvent[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EventsEvent(
        position: mapValueOfType<String>(json, r'position')!,
        id: mapValueOfType<String>(json, r'id')!,
        event: mapValueOfType<String>(json, r'event')!,
        time: mapValueOfType<String>(json, r'time')!,
        objectId: mapValueOfType<int>(json, r'objectId'),
        remoteId: mapValueOfType<String>(json, r'remoteId'),
        version: mapValueOfType<int>(json, r'version'),
        classIdentifier: mapValueOfType<String>(json, r'classIdentifier'),
        name: mapValueOfType<String>(json, r'name'),
        language: mapValueOfType<String>(json, r'language'),
        languages: json[r'languages'] is Iterable
            ? (json[r'languages'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        nodeIds: json[r'nodeIds'] is Iterable
            ? (json[r'nodeIds'] as Iterable).cast<int>().toList(growable: false)
            : const [],
        mainNodeId: mapValueOfType<int>(json, r'mainNodeId'),
        parentNodeIds: json[r'parentNodeIds'] is Iterable
            ? (json[r'parentNodeIds'] as Iterable)
                .cast<int>()
                .toList(growable: false)
            : const [],
        oldParentNodeId: mapValueOfType<int>(json, r'oldParentNodeId'),
        newParentNodeId: mapValueOfType<int>(json, r'newParentNodeId'),
        mutation: mapValueOfType<String>(json, r'mutation'),
        migration: mapValueOfType<String>(json, r'migration'),
        objectIds: json[r'objectIds'] is Iterable
            ? (json[r'objectIds'] as Iterable)
                .cast<int>()
                .toList(growable: false)
            : const [],
        purgeTags: json[r'purgeTags'] is Iterable
            ? (json[r'purgeTags'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        data: mapValueOfType<Object>(json, r'data'),
      );
    }
    return null;
  }

  static List<EventsEvent> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EventsEvent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EventsEvent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EventsEvent> mapFromJson(dynamic json) {
    final map = <String, EventsEvent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EventsEvent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EventsEvent-objects as value to a dart map
  static Map<String, List<EventsEvent>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EventsEvent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EventsEvent.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'position',
    'id',
    'event',
    'time',
    'objectId',
    'remoteId',
    'version',
    'classIdentifier',
    'name',
    'language',
    'languages',
    'nodeIds',
    'mainNodeId',
    'parentNodeIds',
    'oldParentNodeId',
    'newParentNodeId',
    'mutation',
    'migration',
    'objectIds',
    'purgeTags',
  };
}
