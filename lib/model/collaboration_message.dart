//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CollaborationMessage {
  /// Returns a new [CollaborationMessage] instance.
  CollaborationMessage({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.text,
    required this.created,
    required this.isMine,
    required this.unread,
  });

  int id;

  int authorId;

  /// null when the author is gone.
  String? authorName;

  String text;

  /// ISO 8601.
  String created;

  bool isMine;

  /// Written by someone else after the requester last read the item.
  bool unread;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CollaborationMessage &&
          other.id == id &&
          other.authorId == authorId &&
          other.authorName == authorName &&
          other.text == text &&
          other.created == created &&
          other.isMine == isMine &&
          other.unread == unread;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (authorId.hashCode) +
      (authorName == null ? 0 : authorName!.hashCode) +
      (text.hashCode) +
      (created.hashCode) +
      (isMine.hashCode) +
      (unread.hashCode);

  @override
  String toString() =>
      'CollaborationMessage[id=$id, authorId=$authorId, authorName=$authorName, text=$text, created=$created, isMine=$isMine, unread=$unread]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'authorId'] = this.authorId;
    if (this.authorName != null) {
      json[r'authorName'] = this.authorName;
    } else {
      json[r'authorName'] = null;
    }
    json[r'text'] = this.text;
    json[r'created'] = this.created;
    json[r'isMine'] = this.isMine;
    json[r'unread'] = this.unread;
    return json;
  }

  /// Returns a new [CollaborationMessage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CollaborationMessage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CollaborationMessage[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CollaborationMessage[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CollaborationMessage(
        id: mapValueOfType<int>(json, r'id')!,
        authorId: mapValueOfType<int>(json, r'authorId')!,
        authorName: mapValueOfType<String>(json, r'authorName'),
        text: mapValueOfType<String>(json, r'text')!,
        created: mapValueOfType<String>(json, r'created')!,
        isMine: mapValueOfType<bool>(json, r'isMine')!,
        unread: mapValueOfType<bool>(json, r'unread')!,
      );
    }
    return null;
  }

  static List<CollaborationMessage> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationMessage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationMessage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CollaborationMessage> mapFromJson(dynamic json) {
    final map = <String, CollaborationMessage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CollaborationMessage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CollaborationMessage-objects as value to a dart map
  static Map<String, List<CollaborationMessage>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CollaborationMessage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CollaborationMessage.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'authorId',
    'authorName',
    'text',
    'created',
    'isMine',
    'unread',
  };
}
