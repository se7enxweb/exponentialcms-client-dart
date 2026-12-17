//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountExportRow {
  /// Returns a new [AccountExportRow] instance.
  AccountExportRow({
    required this.id,
    required this.login,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.name,
    required this.enabled,
    required this.states,
    required this.groups,
    required this.mainGroup,
    required this.lastVisit,
    required this.loginCount,
  });

  int id;

  String login;

  String email;

  String firstName;

  String lastName;

  String name;

  bool enabled;

  /// Separated by |.
  String states;

  /// Node ids separated by |.
  String groups;

  int mainGroup;

  String lastVisit;

  int loginCount;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountExportRow &&
          other.id == id &&
          other.login == login &&
          other.email == email &&
          other.firstName == firstName &&
          other.lastName == lastName &&
          other.name == name &&
          other.enabled == enabled &&
          other.states == states &&
          other.groups == groups &&
          other.mainGroup == mainGroup &&
          other.lastVisit == lastVisit &&
          other.loginCount == loginCount;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (login.hashCode) +
      (email.hashCode) +
      (firstName.hashCode) +
      (lastName.hashCode) +
      (name.hashCode) +
      (enabled.hashCode) +
      (states.hashCode) +
      (groups.hashCode) +
      (mainGroup.hashCode) +
      (lastVisit.hashCode) +
      (loginCount.hashCode);

  @override
  String toString() =>
      'AccountExportRow[id=$id, login=$login, email=$email, firstName=$firstName, lastName=$lastName, name=$name, enabled=$enabled, states=$states, groups=$groups, mainGroup=$mainGroup, lastVisit=$lastVisit, loginCount=$loginCount]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'login'] = this.login;
    json[r'email'] = this.email;
    json[r'first_name'] = this.firstName;
    json[r'last_name'] = this.lastName;
    json[r'name'] = this.name;
    json[r'enabled'] = this.enabled;
    json[r'states'] = this.states;
    json[r'groups'] = this.groups;
    json[r'main_group'] = this.mainGroup;
    json[r'last_visit'] = this.lastVisit;
    json[r'login_count'] = this.loginCount;
    return json;
  }

  /// Returns a new [AccountExportRow] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountExportRow? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountExportRow[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountExportRow[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountExportRow(
        id: mapValueOfType<int>(json, r'id')!,
        login: mapValueOfType<String>(json, r'login')!,
        email: mapValueOfType<String>(json, r'email')!,
        firstName: mapValueOfType<String>(json, r'first_name')!,
        lastName: mapValueOfType<String>(json, r'last_name')!,
        name: mapValueOfType<String>(json, r'name')!,
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        states: mapValueOfType<String>(json, r'states')!,
        groups: mapValueOfType<String>(json, r'groups')!,
        mainGroup: mapValueOfType<int>(json, r'main_group')!,
        lastVisit: mapValueOfType<String>(json, r'last_visit')!,
        loginCount: mapValueOfType<int>(json, r'login_count')!,
      );
    }
    return null;
  }

  static List<AccountExportRow> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountExportRow>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountExportRow.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountExportRow> mapFromJson(dynamic json) {
    final map = <String, AccountExportRow>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountExportRow.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountExportRow-objects as value to a dart map
  static Map<String, List<AccountExportRow>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountExportRow>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountExportRow.listFromJson(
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
    'first_name',
    'last_name',
    'name',
    'enabled',
    'states',
    'groups',
    'main_group',
    'last_visit',
    'login_count',
  };
}
