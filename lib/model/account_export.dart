//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountExport {
  /// Returns a new [AccountExport] instance.
  AccountExport({
    required this.format,
    required this.exported,
    required this.account,
  });

  AccountExportFormatEnum format;

  /// ISO 8601.
  String exported;

  AccountExportRow account;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountExport &&
          other.format == format &&
          other.exported == exported &&
          other.account == account;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (format.hashCode) + (exported.hashCode) + (account.hashCode);

  @override
  String toString() =>
      'AccountExport[format=$format, exported=$exported, account=$account]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'format'] = this.format;
    json[r'exported'] = this.exported;
    json[r'account'] = this.account;
    return json;
  }

  /// Returns a new [AccountExport] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountExport? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountExport[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountExport[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountExport(
        format: AccountExportFormatEnum.fromJson(json[r'format'])!,
        exported: mapValueOfType<String>(json, r'exported')!,
        account: AccountExportRow.fromJson(json[r'account'])!,
      );
    }
    return null;
  }

  static List<AccountExport> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountExport>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountExport.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountExport> mapFromJson(dynamic json) {
    final map = <String, AccountExport>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountExport.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountExport-objects as value to a dart map
  static Map<String, List<AccountExport>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountExport>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountExport.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'format',
    'exported',
    'account',
  };
}

class AccountExportFormatEnum {
  /// Instantiate a new enum with the provided [value].
  const AccountExportFormatEnum._(this.value);

  /// The underlying value of this enum member.
  final String value;

  @override
  String toString() => value;

  String toJson() => value;

  static const expUserExport = AccountExportFormatEnum._(r'exp-user-export');

  /// List of all possible values in this [enum][AccountExportFormatEnum].
  static const values = <AccountExportFormatEnum>[
    expUserExport,
  ];

  static AccountExportFormatEnum? fromJson(dynamic value) =>
      AccountExportFormatEnumTypeTransformer().decode(value);

  static List<AccountExportFormatEnum> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountExportFormatEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountExportFormatEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [AccountExportFormatEnum] to String,
/// and [decode] dynamic data back to [AccountExportFormatEnum].
class AccountExportFormatEnumTypeTransformer {
  factory AccountExportFormatEnumTypeTransformer() =>
      _instance ??= const AccountExportFormatEnumTypeTransformer._();

  const AccountExportFormatEnumTypeTransformer._();

  String encode(AccountExportFormatEnum data) => data.value;

  /// Decodes a [dynamic value][data] to a AccountExportFormatEnum.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  AccountExportFormatEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data != null) {
      switch (data) {
        case r'exp-user-export':
          return AccountExportFormatEnum.expUserExport;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// Singleton [AccountExportFormatEnumTypeTransformer] instance.
  static AccountExportFormatEnumTypeTransformer? _instance;
}
