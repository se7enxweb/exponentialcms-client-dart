//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UsersSummary {
  /// Returns a new [UsersSummary] instance.
  UsersSummary({
    required this.id,
    required this.login,
    required this.email,
    required this.name,
    this.states = const [],
    required this.enabled,
    required this.unactivated,
    required this.locked,
    required this.failedLoginAttempts,
    required this.loginCount,
    required this.lastLogin,
    required this.idleDays,
    required this.object,
    required this.mainNodeId,
    this.groups = const [],
    this.roles = const [],
    required this.sharedLogin,
    required this.sharedEmail,
  });

  /// The content object id of the account.
  int id;

  String login;

  /// Only for a requester who may assign roles (role/assign); null otherwise.
  String? email;

  String name;

  /// The most pressing first; active when none applies.
  List<UsersSummaryStatesEnum> states;

  bool enabled;

  /// Disabled and still waiting for its activation.
  bool unactivated;

  /// More failed sign-ins than [UserSettings] MaxNumberOfFailedLogin allows.
  bool locked;

  int failedLoginAttempts;

  int loginCount;

  /// The last sign-in or the last request after a longer pause; null: never.
  DateTime? lastLogin;

  /// Whole days since lastLogin; null: never.
  int? idleDays;

  /// The state of the account's content object.
  UsersSummaryObjectEnum object;

  int? mainNodeId;

  /// The parents of its locations.
  List<UsersGroupRef> groups;

  /// The names of the roles assigned to it or to a group above it.
  List<String> roles;

  /// How many listed accounts have this login, in any case (1: only this one).
  int sharedLogin;

  /// How many listed accounts have this address (1: only this one); null without role/assign.
  int? sharedEmail;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UsersSummary &&
          other.id == id &&
          other.login == login &&
          other.email == email &&
          other.name == name &&
          _deepEquality.equals(other.states, states) &&
          other.enabled == enabled &&
          other.unactivated == unactivated &&
          other.locked == locked &&
          other.failedLoginAttempts == failedLoginAttempts &&
          other.loginCount == loginCount &&
          other.lastLogin == lastLogin &&
          other.idleDays == idleDays &&
          other.object == object &&
          other.mainNodeId == mainNodeId &&
          _deepEquality.equals(other.groups, groups) &&
          _deepEquality.equals(other.roles, roles) &&
          other.sharedLogin == sharedLogin &&
          other.sharedEmail == sharedEmail;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (login.hashCode) +
      (email == null ? 0 : email!.hashCode) +
      (name.hashCode) +
      (states.hashCode) +
      (enabled.hashCode) +
      (unactivated.hashCode) +
      (locked.hashCode) +
      (failedLoginAttempts.hashCode) +
      (loginCount.hashCode) +
      (lastLogin == null ? 0 : lastLogin!.hashCode) +
      (idleDays == null ? 0 : idleDays!.hashCode) +
      (object.hashCode) +
      (mainNodeId == null ? 0 : mainNodeId!.hashCode) +
      (groups.hashCode) +
      (roles.hashCode) +
      (sharedLogin.hashCode) +
      (sharedEmail == null ? 0 : sharedEmail!.hashCode);

  @override
  String toString() =>
      'UsersSummary[id=$id, login=$login, email=$email, name=$name, states=$states, enabled=$enabled, unactivated=$unactivated, locked=$locked, failedLoginAttempts=$failedLoginAttempts, loginCount=$loginCount, lastLogin=$lastLogin, idleDays=$idleDays, object=$object, mainNodeId=$mainNodeId, groups=$groups, roles=$roles, sharedLogin=$sharedLogin, sharedEmail=$sharedEmail]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'login'] = this.login;
    if (this.email != null) {
      json[r'email'] = this.email;
    } else {
      json[r'email'] = null;
    }
    json[r'name'] = this.name;
    json[r'states'] = this.states;
    json[r'enabled'] = this.enabled;
    json[r'unactivated'] = this.unactivated;
    json[r'locked'] = this.locked;
    json[r'failedLoginAttempts'] = this.failedLoginAttempts;
    json[r'loginCount'] = this.loginCount;
    if (this.lastLogin != null) {
      json[r'lastLogin'] = this.lastLogin!.toUtc().toIso8601String();
    } else {
      json[r'lastLogin'] = null;
    }
    if (this.idleDays != null) {
      json[r'idleDays'] = this.idleDays;
    } else {
      json[r'idleDays'] = null;
    }
    json[r'object'] = this.object;
    if (this.mainNodeId != null) {
      json[r'mainNodeId'] = this.mainNodeId;
    } else {
      json[r'mainNodeId'] = null;
    }
    json[r'groups'] = this.groups;
    json[r'roles'] = this.roles;
    json[r'sharedLogin'] = this.sharedLogin;
    if (this.sharedEmail != null) {
      json[r'sharedEmail'] = this.sharedEmail;
    } else {
      json[r'sharedEmail'] = null;
    }
    return json;
  }

  /// Returns a new [UsersSummary] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UsersSummary? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UsersSummary[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UsersSummary[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UsersSummary(
        id: mapValueOfType<int>(json, r'id')!,
        login: mapValueOfType<String>(json, r'login')!,
        email: mapValueOfType<String>(json, r'email'),
        name: mapValueOfType<String>(json, r'name')!,
        states: UsersSummaryStatesEnum.listFromJson(json[r'states']),
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        unactivated: mapValueOfType<bool>(json, r'unactivated')!,
        locked: mapValueOfType<bool>(json, r'locked')!,
        failedLoginAttempts: mapValueOfType<int>(json, r'failedLoginAttempts')!,
        loginCount: mapValueOfType<int>(json, r'loginCount')!,
        lastLogin: mapDateTime(json, r'lastLogin', r''),
        idleDays: mapValueOfType<int>(json, r'idleDays'),
        object: UsersSummaryObjectEnum.fromJson(json[r'object'])!,
        mainNodeId: mapValueOfType<int>(json, r'mainNodeId'),
        groups: UsersGroupRef.listFromJson(json[r'groups']),
        roles: json[r'roles'] is Iterable
            ? (json[r'roles'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        sharedLogin: mapValueOfType<int>(json, r'sharedLogin')!,
        sharedEmail: mapValueOfType<int>(json, r'sharedEmail'),
      );
    }
    return null;
  }

  static List<UsersSummary> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UsersSummary>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersSummary.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UsersSummary> mapFromJson(dynamic json) {
    final map = <String, UsersSummary>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UsersSummary.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UsersSummary-objects as value to a dart map
  static Map<String, List<UsersSummary>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UsersSummary>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UsersSummary.listFromJson(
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
    'states',
    'enabled',
    'unactivated',
    'locked',
    'failedLoginAttempts',
    'loginCount',
    'lastLogin',
    'idleDays',
    'object',
    'mainNodeId',
    'groups',
    'roles',
    'sharedLogin',
    'sharedEmail',
  };
}

class UsersSummaryStatesEnum {
  /// Instantiate a new enum with the provided [value].
  const UsersSummaryStatesEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const active = UsersSummaryStatesEnum._(r'active');
  static const disabled = UsersSummaryStatesEnum._(r'disabled');
  static const unactivated = UsersSummaryStatesEnum._(r'unactivated');
  static const locked = UsersSummaryStatesEnum._(r'locked');
  static const noObject = UsersSummaryStatesEnum._(r'no_object');
  static const draftOnly = UsersSummaryStatesEnum._(r'draft_only');
  static const noLocation = UsersSummaryStatesEnum._(r'no_location');
  static const never = UsersSummaryStatesEnum._(r'never');

  /// List of all possible values in this [enum][UsersSummaryStatesEnum].
  static const values = <UsersSummaryStatesEnum>[
    active,
    disabled,
    unactivated,
    locked,
    noObject,
    draftOnly,
    noLocation,
    never,
  ];

  static UsersSummaryStatesEnum? fromJson(dynamic value) =>
      UsersSummaryStatesEnumTypeTransformer().decode(value);

  static List<UsersSummaryStatesEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UsersSummaryStatesEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersSummaryStatesEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [UsersSummaryStatesEnum] to String,
/// and [decode] dynamic data back to [UsersSummaryStatesEnum].
class UsersSummaryStatesEnumTypeTransformer {
  factory UsersSummaryStatesEnumTypeTransformer() =>
      _instance ??= const UsersSummaryStatesEnumTypeTransformer._();

  const UsersSummaryStatesEnumTypeTransformer._();

  String encode(UsersSummaryStatesEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a UsersSummaryStatesEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  UsersSummaryStatesEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'active':
          return UsersSummaryStatesEnum.active;
        case r'disabled':
          return UsersSummaryStatesEnum.disabled;
        case r'unactivated':
          return UsersSummaryStatesEnum.unactivated;
        case r'locked':
          return UsersSummaryStatesEnum.locked;
        case r'no_object':
          return UsersSummaryStatesEnum.noObject;
        case r'draft_only':
          return UsersSummaryStatesEnum.draftOnly;
        case r'no_location':
          return UsersSummaryStatesEnum.noLocation;
        case r'never':
          return UsersSummaryStatesEnum.never;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [UsersSummaryStatesEnumTypeTransformer] instance.
  static UsersSummaryStatesEnumTypeTransformer? _instance;
}

/// The state of the account's content object.
class UsersSummaryObjectEnum {
  /// Instantiate a new enum with the provided [value].
  const UsersSummaryObjectEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const published = UsersSummaryObjectEnum._(r'published');
  static const draft = UsersSummaryObjectEnum._(r'draft');
  static const none = UsersSummaryObjectEnum._(r'none');

  /// List of all possible values in this [enum][UsersSummaryObjectEnum].
  static const values = <UsersSummaryObjectEnum>[
    published,
    draft,
    none,
  ];

  static UsersSummaryObjectEnum? fromJson(dynamic value) =>
      UsersSummaryObjectEnumTypeTransformer().decode(value);

  static List<UsersSummaryObjectEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UsersSummaryObjectEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UsersSummaryObjectEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [UsersSummaryObjectEnum] to String,
/// and [decode] dynamic data back to [UsersSummaryObjectEnum].
class UsersSummaryObjectEnumTypeTransformer {
  factory UsersSummaryObjectEnumTypeTransformer() =>
      _instance ??= const UsersSummaryObjectEnumTypeTransformer._();

  const UsersSummaryObjectEnumTypeTransformer._();

  String encode(UsersSummaryObjectEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a UsersSummaryObjectEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  UsersSummaryObjectEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'published':
          return UsersSummaryObjectEnum.published;
        case r'draft':
          return UsersSummaryObjectEnum.draft;
        case r'none':
          return UsersSummaryObjectEnum.none;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [UsersSummaryObjectEnumTypeTransformer] instance.
  static UsersSummaryObjectEnumTypeTransformer? _instance;
}
