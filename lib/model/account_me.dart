//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountMe {
  /// Returns a new [AccountMe] instance.
  AccountMe({
    required this.id,
    required this.login,
    required this.email,
    required this.name,
    this.groups = const [],
    required this.signedInWith,
  });

  /// The content id of the user.
  int id;

  String login;

  String email;

  String name;

  List<AccountGroup> groups;

  AccountMeSignedInWithEnum signedInWith;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountMe &&
          other.id == id &&
          other.login == login &&
          other.email == email &&
          other.name == name &&
          _deepEquality.equals(other.groups, groups) &&
          other.signedInWith == signedInWith;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (login.hashCode) +
      (email.hashCode) +
      (name.hashCode) +
      (groups.hashCode) +
      (signedInWith.hashCode);

  @override
  String toString() =>
      'AccountMe[id=$id, login=$login, email=$email, name=$name, groups=$groups, signedInWith=$signedInWith]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'login'] = this.login;
    json[r'email'] = this.email;
    json[r'name'] = this.name;
    json[r'groups'] = this.groups;
    json[r'signedInWith'] = this.signedInWith;
    return json;
  }

  /// Returns a new [AccountMe] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountMe? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountMe[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountMe[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountMe(
        id: mapValueOfType<int>(json, r'id')!,
        login: mapValueOfType<String>(json, r'login')!,
        email: mapValueOfType<String>(json, r'email')!,
        name: mapValueOfType<String>(json, r'name')!,
        groups: AccountGroup.listFromJson(json[r'groups']),
        signedInWith:
            AccountMeSignedInWithEnum.fromJson(json[r'signedInWith'])!,
      );
    }
    return null;
  }

  static List<AccountMe> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountMe>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountMe.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountMe> mapFromJson(dynamic json) {
    final map = <String, AccountMe>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountMe.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountMe-objects as value to a dart map
  static Map<String, List<AccountMe>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountMe>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountMe.listFromJson(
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
    'login',
    'email',
    'name',
    'groups',
    'signedInWith',
  };
}

class AccountMeSignedInWithEnum {
  /// Instantiate a new enum with the provided [value].
  const AccountMeSignedInWithEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const apiKey = AccountMeSignedInWithEnum._(r'apiKey');
  static const token = AccountMeSignedInWithEnum._(r'token');
  static const session = AccountMeSignedInWithEnum._(r'session');

  /// List of all possible values in this [enum][AccountMeSignedInWithEnum].
  static const values = <AccountMeSignedInWithEnum>[
    apiKey,
    token,
    session,
  ];

  static AccountMeSignedInWithEnum? fromJson(dynamic value) =>
      AccountMeSignedInWithEnumTypeTransformer().decode(value);

  static List<AccountMeSignedInWithEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountMeSignedInWithEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountMeSignedInWithEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AccountMeSignedInWithEnum] to String,
/// and [decode] dynamic data back to [AccountMeSignedInWithEnum].
class AccountMeSignedInWithEnumTypeTransformer {
  factory AccountMeSignedInWithEnumTypeTransformer() =>
      _instance ??= const AccountMeSignedInWithEnumTypeTransformer._();

  const AccountMeSignedInWithEnumTypeTransformer._();

  String encode(AccountMeSignedInWithEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a AccountMeSignedInWithEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AccountMeSignedInWithEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'apiKey':
          return AccountMeSignedInWithEnum.apiKey;
        case r'token':
          return AccountMeSignedInWithEnum.token;
        case r'session':
          return AccountMeSignedInWithEnum.session;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AccountMeSignedInWithEnumTypeTransformer] instance.
  static AccountMeSignedInWithEnumTypeTransformer? _instance;
}
