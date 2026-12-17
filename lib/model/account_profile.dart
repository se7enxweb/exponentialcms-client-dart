//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountProfile {
  /// Returns a new [AccountProfile] instance.
  AccountProfile({
    required this.id,
    required this.class_,
    this.fields = const [],
    required this.avatarField,
    required this.avatar,
  });

  int id;

  String class_;

  List<AccountProfileField> fields;

  /// The image field of the picture; null when the site has none.
  String? avatarField;

  AccountAvatar? avatar;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountProfile &&
          other.id == id &&
          other.class_ == class_ &&
          _deepEquality.equals(other.fields, fields) &&
          other.avatarField == avatarField &&
          other.avatar == avatar;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (class_.hashCode) +
      (fields.hashCode) +
      (avatarField == null ? 0 : avatarField!.hashCode) +
      (avatar == null ? 0 : avatar!.hashCode);

  @override
  String toString() =>
      'AccountProfile[id=$id, class_=$class_, fields=$fields, avatarField=$avatarField, avatar=$avatar]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'class'] = this.class_;
    json[r'fields'] = this.fields;
    if (this.avatarField != null) {
      json[r'avatarField'] = this.avatarField;
    } else {
      json[r'avatarField'] = null;
    }
    if (this.avatar != null) {
      json[r'avatar'] = this.avatar;
    } else {
      json[r'avatar'] = null;
    }
    return json;
  }

  /// Returns a new [AccountProfile] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountProfile? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountProfile[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountProfile[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountProfile(
        id: mapValueOfType<int>(json, r'id')!,
        class_: mapValueOfType<String>(json, r'class')!,
        fields: AccountProfileField.listFromJson(json[r'fields']),
        avatarField: mapValueOfType<String>(json, r'avatarField'),
        avatar: AccountAvatar.fromJson(json[r'avatar']),
      );
    }
    return null;
  }

  static List<AccountProfile> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountProfile>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountProfile.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountProfile> mapFromJson(dynamic json) {
    final map = <String, AccountProfile>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountProfile.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountProfile-objects as value to a dart map
  static Map<String, List<AccountProfile>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountProfile>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountProfile.listFromJson(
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
    'class',
    'fields',
    'avatarField',
    'avatar',
  };
}
