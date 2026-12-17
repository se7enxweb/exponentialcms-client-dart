//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountApiKeysCreateRequest {
  /// Returns a new [AccountApiKeysCreateRequest] instance.
  AccountApiKeysCreateRequest({
    required this.name,
    this.scopes = const [],
    required this.days,
    this.siteAccesses = const [],
  });

  String name;

  List<String> scopes;

  /// One of expiryDays; 0: never expires, where offered.
  ///
  /// Minimum value: 0
  int days;

  List<String> siteAccesses;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountApiKeysCreateRequest &&
          other.name == name &&
          _deepEquality.equals(other.scopes, scopes) &&
          other.days == days &&
          _deepEquality.equals(other.siteAccesses, siteAccesses);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) +
      (scopes.hashCode) +
      (days.hashCode) +
      (siteAccesses.hashCode);

  @override
  String toString() =>
      'AccountApiKeysCreateRequest[name=$name, scopes=$scopes, days=$days, siteAccesses=$siteAccesses]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    json[r'scopes'] = this.scopes;
    json[r'days'] = this.days;
    json[r'siteAccesses'] = this.siteAccesses;
    return json;
  }

  /// Returns a new [AccountApiKeysCreateRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountApiKeysCreateRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountApiKeysCreateRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountApiKeysCreateRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountApiKeysCreateRequest(
        name: mapValueOfType<String>(json, r'name')!,
        scopes: json[r'scopes'] is Iterable
            ? (json[r'scopes'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        days: mapValueOfType<int>(json, r'days')!,
        siteAccesses: json[r'siteAccesses'] is Iterable
            ? (json[r'siteAccesses'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<AccountApiKeysCreateRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountApiKeysCreateRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountApiKeysCreateRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountApiKeysCreateRequest> mapFromJson(dynamic json) {
    final map = <String, AccountApiKeysCreateRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountApiKeysCreateRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountApiKeysCreateRequest-objects as value to a dart map
  static Map<String, List<AccountApiKeysCreateRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountApiKeysCreateRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountApiKeysCreateRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'scopes',
    'days',
  };
}
