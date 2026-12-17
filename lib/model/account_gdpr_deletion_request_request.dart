//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountGdprDeletionRequestRequest {
  /// Returns a new [AccountGdprDeletionRequestRequest] instance.
  AccountGdprDeletionRequestRequest({
    required this.currentPassword,
    required this.confirmLogin,
  });

  String currentPassword;

  /// The login of the account, typed again.
  String confirmLogin;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountGdprDeletionRequestRequest &&
          other.currentPassword == currentPassword &&
          other.confirmLogin == confirmLogin;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (currentPassword.hashCode) + (confirmLogin.hashCode);

  @override
  String toString() =>
      'AccountGdprDeletionRequestRequest[currentPassword=$currentPassword, confirmLogin=$confirmLogin]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'currentPassword'] = this.currentPassword;
    json[r'confirmLogin'] = this.confirmLogin;
    return json;
  }

  /// Returns a new [AccountGdprDeletionRequestRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountGdprDeletionRequestRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountGdprDeletionRequestRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountGdprDeletionRequestRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountGdprDeletionRequestRequest(
        currentPassword: mapValueOfType<String>(json, r'currentPassword')!,
        confirmLogin: mapValueOfType<String>(json, r'confirmLogin')!,
      );
    }
    return null;
  }

  static List<AccountGdprDeletionRequestRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountGdprDeletionRequestRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountGdprDeletionRequestRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountGdprDeletionRequestRequest> mapFromJson(
      dynamic json) {
    final map = <String, AccountGdprDeletionRequestRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountGdprDeletionRequestRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountGdprDeletionRequestRequest-objects as value to a dart map
  static Map<String, List<AccountGdprDeletionRequestRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountGdprDeletionRequestRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountGdprDeletionRequestRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'currentPassword',
    'confirmLogin',
  };
}
