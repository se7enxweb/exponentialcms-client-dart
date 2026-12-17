//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CommunityEntry {
  /// Returns a new [CommunityEntry] instance.
  CommunityEntry({
    required this.nodeId,
    required this.objectId,
    required this.name,
    required this.author,
    required this.mine,
    required this.hidden,
    required this.published,
    required this.fields,
  });

  int nodeId;

  int objectId;

  String name;

  /// The name of the user who wrote it (the anonymous user's for a guest).
  String author;

  /// The requester wrote it (signed in).
  bool mine;

  /// Hidden by a moderator (shown to those who see hidden nodes).
  bool hidden;

  String? published;

  /// The text fields by attribute identifier (subject, author, message, rating ...).
  Object fields;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CommunityEntry &&
          other.nodeId == nodeId &&
          other.objectId == objectId &&
          other.name == name &&
          other.author == author &&
          other.mine == mine &&
          other.hidden == hidden &&
          other.published == published &&
          other.fields == fields;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (nodeId.hashCode) +
      (objectId.hashCode) +
      (name.hashCode) +
      (author.hashCode) +
      (mine.hashCode) +
      (hidden.hashCode) +
      (published == null ? 0 : published!.hashCode) +
      (fields.hashCode);

  @override
  String toString() =>
      'CommunityEntry[nodeId=$nodeId, objectId=$objectId, name=$name, author=$author, mine=$mine, hidden=$hidden, published=$published, fields=$fields]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'nodeId'] = this.nodeId;
    json[r'objectId'] = this.objectId;
    json[r'name'] = this.name;
    json[r'author'] = this.author;
    json[r'mine'] = this.mine;
    json[r'hidden'] = this.hidden;
    if (this.published != null) {
      json[r'published'] = this.published;
    } else {
      json[r'published'] = null;
    }
    json[r'fields'] = this.fields;
    return json;
  }

  /// Returns a new [CommunityEntry] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CommunityEntry? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CommunityEntry[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CommunityEntry[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CommunityEntry(
        nodeId: mapValueOfType<int>(json, r'nodeId')!,
        objectId: mapValueOfType<int>(json, r'objectId')!,
        name: mapValueOfType<String>(json, r'name')!,
        author: mapValueOfType<String>(json, r'author')!,
        mine: mapValueOfType<bool>(json, r'mine')!,
        hidden: mapValueOfType<bool>(json, r'hidden')!,
        published: mapValueOfType<String>(json, r'published'),
        fields: mapValueOfType<Object>(json, r'fields')!,
      );
    }
    return null;
  }

  static List<CommunityEntry> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CommunityEntry>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CommunityEntry.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CommunityEntry> mapFromJson(dynamic json) {
    final map = <String, CommunityEntry>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CommunityEntry.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CommunityEntry-objects as value to a dart map
  static Map<String, List<CommunityEntry>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CommunityEntry>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CommunityEntry.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'nodeId',
    'objectId',
    'name',
    'author',
    'mine',
    'hidden',
    'published',
    'fields',
  };
}
