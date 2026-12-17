//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountDeletion {
  /// Returns a new [AccountDeletion] instance.
  AccountDeletion({
    required this.pending,
    required this.mode,
    required this.requested,
    required this.due,
    required this.coolingOffDays,
  });

  bool pending;

  /// What happens when it is due: deactivate (an administrator can undo it) or remove (for good).
  AccountDeletionModeEnum mode;

  String? requested;

  String? due;

  /// Days between a request and its execution.
  int coolingOffDays;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountDeletion &&
          other.pending == pending &&
          other.mode == mode &&
          other.requested == requested &&
          other.due == due &&
          other.coolingOffDays == coolingOffDays;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (pending.hashCode) +
      (mode.hashCode) +
      (requested == null ? 0 : requested!.hashCode) +
      (due == null ? 0 : due!.hashCode) +
      (coolingOffDays.hashCode);

  @override
  String toString() =>
      'AccountDeletion[pending=$pending, mode=$mode, requested=$requested, due=$due, coolingOffDays=$coolingOffDays]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'pending'] = this.pending;
    json[r'mode'] = this.mode;
    if (this.requested != null) {
      json[r'requested'] = this.requested;
    } else {
      json[r'requested'] = null;
    }
    if (this.due != null) {
      json[r'due'] = this.due;
    } else {
      json[r'due'] = null;
    }
    json[r'coolingOffDays'] = this.coolingOffDays;
    return json;
  }

  /// Returns a new [AccountDeletion] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountDeletion? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountDeletion[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountDeletion[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountDeletion(
        pending: mapValueOfType<bool>(json, r'pending')!,
        mode: AccountDeletionModeEnum.fromJson(json[r'mode'])!,
        requested: mapValueOfType<String>(json, r'requested'),
        due: mapValueOfType<String>(json, r'due'),
        coolingOffDays: mapValueOfType<int>(json, r'coolingOffDays')!,
      );
    }
    return null;
  }

  static List<AccountDeletion> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountDeletion>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountDeletion.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountDeletion> mapFromJson(dynamic json) {
    final map = <String, AccountDeletion>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountDeletion.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountDeletion-objects as value to a dart map
  static Map<String, List<AccountDeletion>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountDeletion>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountDeletion.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'pending',
    'mode',
    'requested',
    'due',
    'coolingOffDays',
  };
}

/// What happens when it is due: deactivate (an administrator can undo it) or remove (for good).
class AccountDeletionModeEnum {
  /// Instantiate a new enum with the provided [value].
  const AccountDeletionModeEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const deactivate = AccountDeletionModeEnum._(r'deactivate');
  static const remove = AccountDeletionModeEnum._(r'remove');

  /// List of all possible values in this [enum][AccountDeletionModeEnum].
  static const values = <AccountDeletionModeEnum>[
    deactivate,
    remove,
  ];

  static AccountDeletionModeEnum? fromJson(dynamic value) =>
      AccountDeletionModeEnumTypeTransformer().decode(value);

  static List<AccountDeletionModeEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountDeletionModeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountDeletionModeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AccountDeletionModeEnum] to String,
/// and [decode] dynamic data back to [AccountDeletionModeEnum].
class AccountDeletionModeEnumTypeTransformer {
  factory AccountDeletionModeEnumTypeTransformer() =>
      _instance ??= const AccountDeletionModeEnumTypeTransformer._();

  const AccountDeletionModeEnumTypeTransformer._();

  String encode(AccountDeletionModeEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a AccountDeletionModeEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AccountDeletionModeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'deactivate':
          return AccountDeletionModeEnum.deactivate;
        case r'remove':
          return AccountDeletionModeEnum.remove;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AccountDeletionModeEnumTypeTransformer] instance.
  static AccountDeletionModeEnumTypeTransformer? _instance;
}
