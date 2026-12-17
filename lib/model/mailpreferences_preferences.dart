//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MailpreferencesPreferences {
  /// Returns a new [MailpreferencesPreferences] instance.
  MailpreferencesPreferences({
    required this.email,
    required this.account,
    required this.master,
    required this.suppressed,
    this.categories = const [],
    required this.changes,
  });

  /// The address, masked.
  String email;

  /// The address belongs to a user account.
  bool account;

  /// Optional mail at all.
  bool master;

  /// The address is on the suppression list: no optional mail.
  bool suppressed;

  List<MailpreferencesCategory> categories;

  /// After a change: category => on, off or pending_confirmation.
  Object changes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MailpreferencesPreferences &&
          other.email == email &&
          other.account == account &&
          other.master == master &&
          other.suppressed == suppressed &&
          _deepEquality.equals(other.categories, categories) &&
          other.changes == changes;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (email.hashCode) +
      (account.hashCode) +
      (master.hashCode) +
      (suppressed.hashCode) +
      (categories.hashCode) +
      (changes.hashCode);

  @override
  String toString() =>
      'MailpreferencesPreferences[email=$email, account=$account, master=$master, suppressed=$suppressed, categories=$categories, changes=$changes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'email'] = this.email;
    json[r'account'] = this.account;
    json[r'master'] = this.master;
    json[r'suppressed'] = this.suppressed;
    json[r'categories'] = this.categories;
    json[r'changes'] = this.changes;
    return json;
  }

  /// Returns a new [MailpreferencesPreferences] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MailpreferencesPreferences? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MailpreferencesPreferences[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MailpreferencesPreferences[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MailpreferencesPreferences(
        email: mapValueOfType<String>(json, r'email')!,
        account: mapValueOfType<bool>(json, r'account')!,
        master: mapValueOfType<bool>(json, r'master')!,
        suppressed: mapValueOfType<bool>(json, r'suppressed')!,
        categories: MailpreferencesCategory.listFromJson(json[r'categories']),
        changes: mapValueOfType<Object>(json, r'changes')!,
      );
    }
    return null;
  }

  static List<MailpreferencesPreferences> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MailpreferencesPreferences>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MailpreferencesPreferences.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MailpreferencesPreferences> mapFromJson(dynamic json) {
    final map = <String, MailpreferencesPreferences>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MailpreferencesPreferences.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MailpreferencesPreferences-objects as value to a dart map
  static Map<String, List<MailpreferencesPreferences>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MailpreferencesPreferences>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MailpreferencesPreferences.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'email',
    'account',
    'master',
    'suppressed',
    'categories',
    'changes',
  };
}
