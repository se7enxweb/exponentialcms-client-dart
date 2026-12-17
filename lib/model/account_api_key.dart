//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountApiKey {
  /// Returns a new [AccountApiKey] instance.
  AccountApiKey({
    required this.id,
    required this.name,
    required this.prefix,
    this.scopes = const [],
    this.siteAccesses = const [],
    required this.status,
    required this.created,
    required this.expires,
    required this.lastUsed,
  });

  int id;

  String name;

  /// The visible start of the token (expk_ and the key id), not secret.
  String prefix;

  List<String> scopes;

  List<String> siteAccesses;

  AccountApiKeyStatusEnum status;

  String created;

  String? expires;

  String? lastUsed;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountApiKey &&
          other.id == id &&
          other.name == name &&
          other.prefix == prefix &&
          _deepEquality.equals(other.scopes, scopes) &&
          _deepEquality.equals(other.siteAccesses, siteAccesses) &&
          other.status == status &&
          other.created == created &&
          other.expires == expires &&
          other.lastUsed == lastUsed;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (name.hashCode) +
      (prefix.hashCode) +
      (scopes.hashCode) +
      (siteAccesses.hashCode) +
      (status.hashCode) +
      (created.hashCode) +
      (expires == null ? 0 : expires!.hashCode) +
      (lastUsed == null ? 0 : lastUsed!.hashCode);

  @override
  String toString() =>
      'AccountApiKey[id=$id, name=$name, prefix=$prefix, scopes=$scopes, siteAccesses=$siteAccesses, status=$status, created=$created, expires=$expires, lastUsed=$lastUsed]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'name'] = this.name;
    json[r'prefix'] = this.prefix;
    json[r'scopes'] = this.scopes;
    json[r'siteAccesses'] = this.siteAccesses;
    json[r'status'] = this.status;
    json[r'created'] = this.created;
    if (this.expires != null) {
      json[r'expires'] = this.expires;
    } else {
      json[r'expires'] = null;
    }
    if (this.lastUsed != null) {
      json[r'lastUsed'] = this.lastUsed;
    } else {
      json[r'lastUsed'] = null;
    }
    return json;
  }

  /// Returns a new [AccountApiKey] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountApiKey? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountApiKey[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountApiKey[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountApiKey(
        id: mapValueOfType<int>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        prefix: mapValueOfType<String>(json, r'prefix')!,
        scopes: json[r'scopes'] is Iterable
            ? (json[r'scopes'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        siteAccesses: json[r'siteAccesses'] is Iterable
            ? (json[r'siteAccesses'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        status: AccountApiKeyStatusEnum.fromJson(json[r'status'])!,
        created: mapValueOfType<String>(json, r'created')!,
        expires: mapValueOfType<String>(json, r'expires'),
        lastUsed: mapValueOfType<String>(json, r'lastUsed'),
      );
    }
    return null;
  }

  static List<AccountApiKey> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountApiKey>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountApiKey.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountApiKey> mapFromJson(dynamic json) {
    final map = <String, AccountApiKey>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountApiKey.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountApiKey-objects as value to a dart map
  static Map<String, List<AccountApiKey>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountApiKey>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountApiKey.listFromJson(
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
    'name',
    'prefix',
    'scopes',
    'siteAccesses',
    'status',
    'created',
    'expires',
    'lastUsed',
  };
}

class AccountApiKeyStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const AccountApiKeyStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const active = AccountApiKeyStatusEnum._(r'active');
  static const expired = AccountApiKeyStatusEnum._(r'expired');
  static const revoked = AccountApiKeyStatusEnum._(r'revoked');

  /// List of all possible values in this [enum][AccountApiKeyStatusEnum].
  static const values = <AccountApiKeyStatusEnum>[
    active,
    expired,
    revoked,
  ];

  static AccountApiKeyStatusEnum? fromJson(dynamic value) =>
      AccountApiKeyStatusEnumTypeTransformer().decode(value);

  static List<AccountApiKeyStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountApiKeyStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountApiKeyStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AccountApiKeyStatusEnum] to String,
/// and [decode] dynamic data back to [AccountApiKeyStatusEnum].
class AccountApiKeyStatusEnumTypeTransformer {
  factory AccountApiKeyStatusEnumTypeTransformer() =>
      _instance ??= const AccountApiKeyStatusEnumTypeTransformer._();

  const AccountApiKeyStatusEnumTypeTransformer._();

  String encode(AccountApiKeyStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a AccountApiKeyStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AccountApiKeyStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'active':
          return AccountApiKeyStatusEnum.active;
        case r'expired':
          return AccountApiKeyStatusEnum.expired;
        case r'revoked':
          return AccountApiKeyStatusEnum.revoked;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AccountApiKeyStatusEnumTypeTransformer] instance.
  static AccountApiKeyStatusEnumTypeTransformer? _instance;
}
