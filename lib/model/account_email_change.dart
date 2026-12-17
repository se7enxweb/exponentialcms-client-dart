//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountEmailChange {
  /// Returns a new [AccountEmailChange] instance.
  AccountEmailChange({
    required this.status,
    required this.email,
  });

  /// pending_confirmation: the link went to the new address; the account keeps its address until it is followed.
  AccountEmailChangeStatusEnum status;

  /// The new address, masked.
  String email;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountEmailChange &&
          other.status == status &&
          other.email == email;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (status.hashCode) + (email.hashCode);

  @override
  String toString() => 'AccountEmailChange[status=$status, email=$email]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'status'] = this.status;
    json[r'email'] = this.email;
    return json;
  }

  /// Returns a new [AccountEmailChange] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountEmailChange? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountEmailChange[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountEmailChange[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountEmailChange(
        status: AccountEmailChangeStatusEnum.fromJson(json[r'status'])!,
        email: mapValueOfType<String>(json, r'email')!,
      );
    }
    return null;
  }

  static List<AccountEmailChange> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountEmailChange>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountEmailChange.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountEmailChange> mapFromJson(dynamic json) {
    final map = <String, AccountEmailChange>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountEmailChange.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountEmailChange-objects as value to a dart map
  static Map<String, List<AccountEmailChange>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountEmailChange>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountEmailChange.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'status',
    'email',
  };
}

/// pending_confirmation: the link went to the new address; the account keeps its address until it is followed.
class AccountEmailChangeStatusEnum {
  /// Instantiate a new enum with the provided [value].
  const AccountEmailChangeStatusEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const changed = AccountEmailChangeStatusEnum._(r'changed');
  static const pendingConfirmation =
      AccountEmailChangeStatusEnum._(r'pending_confirmation');
  static const unchanged = AccountEmailChangeStatusEnum._(r'unchanged');

  /// List of all possible values in this [enum][AccountEmailChangeStatusEnum].
  static const values = <AccountEmailChangeStatusEnum>[
    changed,
    pendingConfirmation,
    unchanged,
  ];

  static AccountEmailChangeStatusEnum? fromJson(dynamic value) =>
      AccountEmailChangeStatusEnumTypeTransformer().decode(value);

  static List<AccountEmailChangeStatusEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountEmailChangeStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountEmailChangeStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AccountEmailChangeStatusEnum] to String,
/// and [decode] dynamic data back to [AccountEmailChangeStatusEnum].
class AccountEmailChangeStatusEnumTypeTransformer {
  factory AccountEmailChangeStatusEnumTypeTransformer() =>
      _instance ??= const AccountEmailChangeStatusEnumTypeTransformer._();

  const AccountEmailChangeStatusEnumTypeTransformer._();

  String encode(AccountEmailChangeStatusEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a AccountEmailChangeStatusEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AccountEmailChangeStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'changed':
          return AccountEmailChangeStatusEnum.changed;
        case r'pending_confirmation':
          return AccountEmailChangeStatusEnum.pendingConfirmation;
        case r'unchanged':
          return AccountEmailChangeStatusEnum.unchanged;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AccountEmailChangeStatusEnumTypeTransformer] instance.
  static AccountEmailChangeStatusEnumTypeTransformer? _instance;
}
