//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class EditorialLock {
  /// Returns a new [EditorialLock] instance.
  EditorialLock({
    required this.objectId,
    required this.language,
    required this.held,
    required this.userId,
    required this.userName,
    required this.acquired,
    required this.expires,
    required this.mine,
  });

  int objectId;

  String language;

  /// Somebody holds the object in the language now.
  bool held;

  /// The holder.
  int? userId;

  String? userName;

  /// ISO 8601.
  String? acquired;

  /// ISO 8601: the lock ends then unless it is extended.
  String? expires;

  bool mine;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorialLock &&
          other.objectId == objectId &&
          other.language == language &&
          other.held == held &&
          other.userId == userId &&
          other.userName == userName &&
          other.acquired == acquired &&
          other.expires == expires &&
          other.mine == mine;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (objectId.hashCode) +
      (language.hashCode) +
      (held.hashCode) +
      (userId == null ? 0 : userId!.hashCode) +
      (userName == null ? 0 : userName!.hashCode) +
      (acquired == null ? 0 : acquired!.hashCode) +
      (expires == null ? 0 : expires!.hashCode) +
      (mine.hashCode);

  @override
  String toString() =>
      'EditorialLock[objectId=$objectId, language=$language, held=$held, userId=$userId, userName=$userName, acquired=$acquired, expires=$expires, mine=$mine]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'objectId'] = this.objectId;
    json[r'language'] = this.language;
    json[r'held'] = this.held;
    if (this.userId != null) {
      json[r'userId'] = this.userId;
    } else {
      json[r'userId'] = null;
    }
    if (this.userName != null) {
      json[r'userName'] = this.userName;
    } else {
      json[r'userName'] = null;
    }
    if (this.acquired != null) {
      json[r'acquired'] = this.acquired;
    } else {
      json[r'acquired'] = null;
    }
    if (this.expires != null) {
      json[r'expires'] = this.expires;
    } else {
      json[r'expires'] = null;
    }
    json[r'mine'] = this.mine;
    return json;
  }

  /// Returns a new [EditorialLock] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EditorialLock? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "EditorialLock[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "EditorialLock[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EditorialLock(
        objectId: mapValueOfType<int>(json, r'objectId')!,
        language: mapValueOfType<String>(json, r'language')!,
        held: mapValueOfType<bool>(json, r'held')!,
        userId: mapValueOfType<int>(json, r'userId'),
        userName: mapValueOfType<String>(json, r'userName'),
        acquired: mapValueOfType<String>(json, r'acquired'),
        expires: mapValueOfType<String>(json, r'expires'),
        mine: mapValueOfType<bool>(json, r'mine')!,
      );
    }
    return null;
  }

  static List<EditorialLock> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <EditorialLock>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EditorialLock.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EditorialLock> mapFromJson(dynamic json) {
    final map = <String, EditorialLock>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EditorialLock.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EditorialLock-objects as value to a dart map
  static Map<String, List<EditorialLock>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<EditorialLock>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EditorialLock.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'objectId',
    'language',
    'held',
    'userId',
    'userName',
    'acquired',
    'expires',
    'mine',
  };
}
