//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountAvatarSetRequest {
  /// Returns a new [AccountAvatarSetRequest] instance.
  AccountAvatarSetRequest({
    required this.name,
    required this.data,
    this.alternativeText,
  });

  /// The file name.
  String name;

  /// The file, base64; at most [AccountApiSettings] AvatarMaxBytes.
  String data;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? alternativeText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountAvatarSetRequest &&
          other.name == name &&
          other.data == data &&
          other.alternativeText == alternativeText;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) +
      (data.hashCode) +
      (alternativeText == null ? 0 : alternativeText!.hashCode);

  @override
  String toString() =>
      'AccountAvatarSetRequest[name=$name, data=$data, alternativeText=$alternativeText]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    json[r'data'] = this.data;
    if (this.alternativeText != null) {
      json[r'alternativeText'] = this.alternativeText;
    } else {
      json[r'alternativeText'] = null;
    }
    return json;
  }

  /// Returns a new [AccountAvatarSetRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountAvatarSetRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountAvatarSetRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountAvatarSetRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountAvatarSetRequest(
        name: mapValueOfType<String>(json, r'name')!,
        data: mapValueOfType<String>(json, r'data')!,
        alternativeText: mapValueOfType<String>(json, r'alternativeText'),
      );
    }
    return null;
  }

  static List<AccountAvatarSetRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountAvatarSetRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountAvatarSetRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountAvatarSetRequest> mapFromJson(dynamic json) {
    final map = <String, AccountAvatarSetRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountAvatarSetRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountAvatarSetRequest-objects as value to a dart map
  static Map<String, List<AccountAvatarSetRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountAvatarSetRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountAvatarSetRequest.listFromJson(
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
    'data',
  };
}
