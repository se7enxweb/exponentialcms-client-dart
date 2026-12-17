//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialInboxItem {
  /// Returns a new [EditorialInboxItem] instance.
  EditorialInboxItem({
    required this.id,
    required this.type,
    required this.typeName,
    required this.state,
    required this.title,
    required this.objectId,
    required this.version,
    required this.authorId,
    required this.isCreator,
    required this.isApprover,
    required this.unread,
    required this.unreadMessages,
    required this.messageCount,
    required this.groupId,
    required this.created,
    required this.modified,
  });

  int id;

  String type;

  String typeName;

  EditorialInboxItemStateEnum state;

  String title;

  int objectId;

  int version;

  int authorId;

  bool isCreator;

  bool isApprover;

  bool unread;

  int unreadMessages;

  int messageCount;

  int groupId;

  /// ISO 8601.
  String created;

  /// ISO 8601.
  String modified;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialInboxItem &&
          other.id == id &&
          other.type == type &&
          other.typeName == typeName &&
          other.state == state &&
          other.title == title &&
          other.objectId == objectId &&
          other.version == version &&
          other.authorId == authorId &&
          other.isCreator == isCreator &&
          other.isApprover == isApprover &&
          other.unread == unread &&
          other.unreadMessages == unreadMessages &&
          other.messageCount == messageCount &&
          other.groupId == groupId &&
          other.created == created &&
          other.modified == modified;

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
      (isCreator.hashCode) +
      (isApprover.hashCode) +
      (unread.hashCode) +
      (unreadMessages.hashCode) +
      (messageCount.hashCode) +
      (groupId.hashCode) +
      (created.hashCode) +
      (modified.hashCode);

  @override
  String toString() =>
      'EditorialInboxItem[id=$id, type=$type, typeName=$typeName, state=$state, title=$title, objectId=$objectId, version=$version, authorId=$authorId, isCreator=$isCreator, isApprover=$isApprover, unread=$unread, unreadMessages=$unreadMessages, messageCount=$messageCount, groupId=$groupId, created=$created, modified=$modified]';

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
    json[r'isCreator'] = this.isCreator;
    json[r'isApprover'] = this.isApprover;
    json[r'unread'] = this.unread;
    json[r'unreadMessages'] = this.unreadMessages;
    json[r'messageCount'] = this.messageCount;
    json[r'groupId'] = this.groupId;
    json[r'created'] = this.created;
    json[r'modified'] = this.modified;
    return json;
  }

  /// Returns a new [EditorialInboxItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialInboxItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialInboxItem[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialInboxItem[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialInboxItem(
        id: mapValueOfType<int>(json, r'id')!,
        type: mapValueOfType<String>(json, r'type')!,
        typeName: mapValueOfType<String>(json, r'typeName')!,
        state: EditorialInboxItemStateEnum.fromJson(json[r'state'])!,
        title: mapValueOfType<String>(json, r'title')!,
        objectId: mapValueOfType<int>(json, r'objectId')!,
        version: mapValueOfType<int>(json, r'version')!,
        authorId: mapValueOfType<int>(json, r'authorId')!,
        isCreator: mapValueOfType<bool>(json, r'isCreator')!,
        isApprover: mapValueOfType<bool>(json, r'isApprover')!,
        unread: mapValueOfType<bool>(json, r'unread')!,
        unreadMessages: mapValueOfType<int>(json, r'unreadMessages')!,
        messageCount: mapValueOfType<int>(json, r'messageCount')!,
        groupId: mapValueOfType<int>(json, r'groupId')!,
        created: mapValueOfType<String>(json, r'created')!,
        modified: mapValueOfType<String>(json, r'modified')!,
      );
    }
    return null;
  }

  static List<EditorialInboxItem> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialInboxItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialInboxItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialInboxItem> mapFromJson(dynamic json) {
    final map = <String, EditorialInboxItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialInboxItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialInboxItem-objects as value to a dart map
  static Map<String, List<EditorialInboxItem>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialInboxItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialInboxItem.listFromJson(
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
    'isCreator',
    'isApprover',
    'unread',
    'unreadMessages',
    'messageCount',
    'groupId',
    'created',
    'modified',
  };
}

class EditorialInboxItemStateEnum {
  /// Instantiate a new enum with the provided [value].
  const EditorialInboxItemStateEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const waiting = EditorialInboxItemStateEnum._(r'waiting');
  static const approved = EditorialInboxItemStateEnum._(r'approved');
  static const denied = EditorialInboxItemStateEnum._(r'denied');
  static const open = EditorialInboxItemStateEnum._(r'open');
  static const closed = EditorialInboxItemStateEnum._(r'closed');

  /// List of all possible values in this [enum][EditorialInboxItemStateEnum].
  static const values = <EditorialInboxItemStateEnum>[
    waiting,
    approved,
    denied,
    open,
    closed,
  ];

  static EditorialInboxItemStateEnum? fromJson(dynamic value) =>
      EditorialInboxItemStateEnumTypeTransformer().decode(value);

  static List<EditorialInboxItemStateEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialInboxItemStateEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialInboxItemStateEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EditorialInboxItemStateEnum] to String,
/// and [decode] dynamic data back to [EditorialInboxItemStateEnum].
class EditorialInboxItemStateEnumTypeTransformer {
  factory EditorialInboxItemStateEnumTypeTransformer() =>
      _instance ??= const EditorialInboxItemStateEnumTypeTransformer._();

  const EditorialInboxItemStateEnumTypeTransformer._();

  String encode(EditorialInboxItemStateEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a EditorialInboxItemStateEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EditorialInboxItemStateEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'waiting':
          return EditorialInboxItemStateEnum.waiting;
        case r'approved':
          return EditorialInboxItemStateEnum.approved;
        case r'denied':
          return EditorialInboxItemStateEnum.denied;
        case r'open':
          return EditorialInboxItemStateEnum.open;
        case r'closed':
          return EditorialInboxItemStateEnum.closed;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [EditorialInboxItemStateEnumTypeTransformer] instance.
  static EditorialInboxItemStateEnumTypeTransformer? _instance;
}
