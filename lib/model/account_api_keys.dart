//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountApiKeys {
  /// Returns a new [AccountApiKeys] instance.
  AccountApiKeys({
    required this.canCreate,
    required this.maxKeys,
    this.allowedScopes = const [],
    this.expiryDays = const [],
    this.items = const [],
  });

  bool canCreate;

  /// Active keys a user may have; 0: no limit.
  int maxKeys;

  List<String> allowedScopes;

  /// The lifetimes offered (0: never expires).
  List<int> expiryDays;

  List<AccountApiKey> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountApiKeys &&
          other.canCreate == canCreate &&
          other.maxKeys == maxKeys &&
          _deepEquality.equals(other.allowedScopes, allowedScopes) &&
          _deepEquality.equals(other.expiryDays, expiryDays) &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (canCreate.hashCode) +
      (maxKeys.hashCode) +
      (allowedScopes.hashCode) +
      (expiryDays.hashCode) +
      (items.hashCode);

  @override
  String toString() =>
      'AccountApiKeys[canCreate=$canCreate, maxKeys=$maxKeys, allowedScopes=$allowedScopes, expiryDays=$expiryDays, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'canCreate'] = this.canCreate;
    json[r'maxKeys'] = this.maxKeys;
    json[r'allowedScopes'] = this.allowedScopes;
    json[r'expiryDays'] = this.expiryDays;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [AccountApiKeys] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountApiKeys? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountApiKeys[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountApiKeys[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountApiKeys(
        canCreate: mapValueOfType<bool>(json, r'canCreate')!,
        maxKeys: mapValueOfType<int>(json, r'maxKeys')!,
        allowedScopes: json[r'allowedScopes'] is Iterable
            ? (json[r'allowedScopes'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        expiryDays: json[r'expiryDays'] is Iterable
            ? (json[r'expiryDays'] as Iterable)
                .cast<int>()
                .toList(growable: false)
            : const [],
        items: AccountApiKey.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<AccountApiKeys> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountApiKeys>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountApiKeys.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountApiKeys> mapFromJson(dynamic json) {
    final map = <String, AccountApiKeys>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountApiKeys.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountApiKeys-objects as value to a dart map
  static Map<String, List<AccountApiKeys>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountApiKeys>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountApiKeys.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'canCreate',
    'maxKeys',
    'allowedScopes',
    'expiryDays',
    'items',
  };
}
