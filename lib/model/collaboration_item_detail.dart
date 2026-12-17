//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CollaborationItemDetail {
  /// Returns a new [CollaborationItemDetail] instance.
  CollaborationItemDetail({
    required this.id,
    required this.type,
    required this.typeName,
    required this.state,
    required this.title,
    required this.objectId,
    required this.version,
    required this.authorId,
    required this.authorName,
    required this.isCreator,
    required this.isApprover,
    required this.unread,
    required this.unreadMessages,
    required this.messageCount,
    required this.groupId,
    required this.groupTitle,
    required this.created,
    required this.modified,
    required this.isParticipant,
    this.participants = const [],
    this.messages = const [],
    required this.messageTotal,
    required this.messageOffset,
  });

  int id;

  String type;

  String typeName;

  CollaborationItemDetailStateEnum state;

  String title;

  int objectId;

  int version;

  int authorId;

  /// The name of the user who started the item.
  String authorName;

  bool isCreator;

  bool isApprover;

  /// Not opened since it changed, or messages of others not read.
  bool unread;

  int unreadMessages;

  int messageCount;

  /// The requester's group the item is filed in (0: none).
  int groupId;

  String groupTitle;

  /// ISO 8601.
  String created;

  /// ISO 8601.
  String modified;

  /// false: a filter of collaboration/item/access let the requester in.
  bool isParticipant;

  List<CollaborationParticipant> participants;

  /// Oldest first.
  List<CollaborationMessage> messages;

  int messageTotal;

  int messageOffset;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CollaborationItemDetail &&
          other.id == id &&
          other.type == type &&
          other.typeName == typeName &&
          other.state == state &&
          other.title == title &&
          other.objectId == objectId &&
          other.version == version &&
          other.authorId == authorId &&
          other.authorName == authorName &&
          other.isCreator == isCreator &&
          other.isApprover == isApprover &&
          other.unread == unread &&
          other.unreadMessages == unreadMessages &&
          other.messageCount == messageCount &&
          other.groupId == groupId &&
          other.groupTitle == groupTitle &&
          other.created == created &&
          other.modified == modified &&
          other.isParticipant == isParticipant &&
          _deepEquality.equals(other.participants, participants) &&
          _deepEquality.equals(other.messages, messages) &&
          other.messageTotal == messageTotal &&
          other.messageOffset == messageOffset;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (type.hashCode) +
      (typeName.hashCode) +
      (state.hashCode) +
      (title.hashCode) +
      (objectId.hashCode) +
      (version.hashCode) +
      (authorId.hashCode) +
      (authorName.hashCode) +
      (isCreator.hashCode) +
      (isApprover.hashCode) +
      (unread.hashCode) +
      (unreadMessages.hashCode) +
      (messageCount.hashCode) +
      (groupId.hashCode) +
      (groupTitle.hashCode) +
      (created.hashCode) +
      (modified.hashCode) +
      (isParticipant.hashCode) +
      (participants.hashCode) +
      (messages.hashCode) +
      (messageTotal.hashCode) +
      (messageOffset.hashCode);

  @override
  String toString() =>
      'CollaborationItemDetail[id=$id, type=$type, typeName=$typeName, state=$state, title=$title, objectId=$objectId, version=$version, authorId=$authorId, authorName=$authorName, isCreator=$isCreator, isApprover=$isApprover, unread=$unread, unreadMessages=$unreadMessages, messageCount=$messageCount, groupId=$groupId, groupTitle=$groupTitle, created=$created, modified=$modified, isParticipant=$isParticipant, participants=$participants, messages=$messages, messageTotal=$messageTotal, messageOffset=$messageOffset]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'type'] = this.type;
    json[r'typeName'] = this.typeName;
    json[r'state'] = this.state;
    json[r'title'] = this.title;
    json[r'objectId'] = this.objectId;
    json[r'version'] = this.version;
    json[r'authorId'] = this.authorId;
    json[r'authorName'] = this.authorName;
    json[r'isCreator'] = this.isCreator;
    json[r'isApprover'] = this.isApprover;
    json[r'unread'] = this.unread;
    json[r'unreadMessages'] = this.unreadMessages;
    json[r'messageCount'] = this.messageCount;
    json[r'groupId'] = this.groupId;
    json[r'groupTitle'] = this.groupTitle;
    json[r'created'] = this.created;
    json[r'modified'] = this.modified;
    json[r'isParticipant'] = this.isParticipant;
    json[r'participants'] = this.participants;
    json[r'messages'] = this.messages;
    json[r'messageTotal'] = this.messageTotal;
    json[r'messageOffset'] = this.messageOffset;
    return json;
  }

  /// Returns a new [CollaborationItemDetail] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CollaborationItemDetail? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CollaborationItemDetail[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CollaborationItemDetail[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CollaborationItemDetail(
        id: mapValueOfType<int>(json, r'id')!,
        type: mapValueOfType<String>(json, r'type')!,
        typeName: mapValueOfType<String>(json, r'typeName')!,
        state: CollaborationItemDetailStateEnum.fromJson(json[r'state'])!,
        title: mapValueOfType<String>(json, r'title')!,
        objectId: mapValueOfType<int>(json, r'objectId')!,
        version: mapValueOfType<int>(json, r'version')!,
        authorId: mapValueOfType<int>(json, r'authorId')!,
        authorName: mapValueOfType<String>(json, r'authorName')!,
        isCreator: mapValueOfType<bool>(json, r'isCreator')!,
        isApprover: mapValueOfType<bool>(json, r'isApprover')!,
        unread: mapValueOfType<bool>(json, r'unread')!,
        unreadMessages: mapValueOfType<int>(json, r'unreadMessages')!,
        messageCount: mapValueOfType<int>(json, r'messageCount')!,
        groupId: mapValueOfType<int>(json, r'groupId')!,
        groupTitle: mapValueOfType<String>(json, r'groupTitle')!,
        created: mapValueOfType<String>(json, r'created')!,
        modified: mapValueOfType<String>(json, r'modified')!,
        isParticipant: mapValueOfType<bool>(json, r'isParticipant')!,
        participants:
            CollaborationParticipant.listFromJson(json[r'participants']),
        messages: CollaborationMessage.listFromJson(json[r'messages']),
        messageTotal: mapValueOfType<int>(json, r'messageTotal')!,
        messageOffset: mapValueOfType<int>(json, r'messageOffset')!,
      );
    }
    return null;
  }

  static List<CollaborationItemDetail> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationItemDetail>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationItemDetail.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CollaborationItemDetail> mapFromJson(dynamic json) {
    final map = <String, CollaborationItemDetail>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CollaborationItemDetail.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CollaborationItemDetail-objects as value to a dart map
  static Map<String, List<CollaborationItemDetail>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CollaborationItemDetail>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CollaborationItemDetail.listFromJson(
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
    'type',
    'typeName',
    'state',
    'title',
    'objectId',
    'version',
    'authorId',
    'authorName',
    'isCreator',
    'isApprover',
    'unread',
    'unreadMessages',
    'messageCount',
    'groupId',
    'groupTitle',
    'created',
    'modified',
    'isParticipant',
    'participants',
    'messages',
    'messageTotal',
    'messageOffset',
  };
}

class CollaborationItemDetailStateEnum {
  /// Instantiate a new enum with the provided [value].
  const CollaborationItemDetailStateEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const waiting = CollaborationItemDetailStateEnum._(r'waiting');
  static const approved = CollaborationItemDetailStateEnum._(r'approved');
  static const denied = CollaborationItemDetailStateEnum._(r'denied');
  static const open = CollaborationItemDetailStateEnum._(r'open');
  static const closed = CollaborationItemDetailStateEnum._(r'closed');

  /// List of all possible values in this [enum][CollaborationItemDetailStateEnum].
  static const values = <CollaborationItemDetailStateEnum>[
    waiting,
    approved,
    denied,
    open,
    closed,
  ];

  static CollaborationItemDetailStateEnum? fromJson(dynamic value) =>
      CollaborationItemDetailStateEnumTypeTransformer().decode(value);

  static List<CollaborationItemDetailStateEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationItemDetailStateEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationItemDetailStateEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [CollaborationItemDetailStateEnum] to String,
/// and [decode] dynamic data back to [CollaborationItemDetailStateEnum].
class CollaborationItemDetailStateEnumTypeTransformer {
  factory CollaborationItemDetailStateEnumTypeTransformer() =>
      _instance ??= const CollaborationItemDetailStateEnumTypeTransformer._();

  const CollaborationItemDetailStateEnumTypeTransformer._();

  String encode(CollaborationItemDetailStateEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a CollaborationItemDetailStateEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  CollaborationItemDetailStateEnum? decode(dynamic data,
      {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'waiting':
          return CollaborationItemDetailStateEnum.waiting;
        case r'approved':
          return CollaborationItemDetailStateEnum.approved;
        case r'denied':
          return CollaborationItemDetailStateEnum.denied;
        case r'open':
          return CollaborationItemDetailStateEnum.open;
        case r'closed':
          return CollaborationItemDetailStateEnum.closed;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [CollaborationItemDetailStateEnumTypeTransformer] instance.
  static CollaborationItemDetailStateEnumTypeTransformer? _instance;
}
