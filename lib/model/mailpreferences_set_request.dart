//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class MailpreferencesSetRequest {
  /// Returns a new [MailpreferencesSetRequest] instance.
  MailpreferencesSetRequest({
    this.token,
    this.master,
    this.categories,
    this.frequencies,
  });

  /// The token of a link from a mail, for a person who is not signed in.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? token;

  /// Optional mail at all (the categories keep their state).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? master;

  /// Category identifier => true (on) or false (off).
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Object? categories;

  /// Category identifier => immediate, daily or weekly.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  Object? frequencies;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MailpreferencesSetRequest &&
          other.token == token &&
          other.master == master &&
          other.categories == categories &&
          other.frequencies == frequencies;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (token == null ? 0 : token!.hashCode) +
      (master == null ? 0 : master!.hashCode) +
      (categories == null ? 0 : categories!.hashCode) +
      (frequencies == null ? 0 : frequencies!.hashCode);

  @override
  String toString() =>
      'MailpreferencesSetRequest[token=$token, master=$master, categories=$categories, frequencies=$frequencies]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.token != null) {
      json[r'token'] = this.token;
    } else {
      json[r'token'] = null;
    }
    if (this.master != null) {
      json[r'master'] = this.master;
    } else {
      json[r'master'] = null;
    }
    if (this.categories != null) {
      json[r'categories'] = this.categories;
    } else {
      json[r'categories'] = null;
    }
    if (this.frequencies != null) {
      json[r'frequencies'] = this.frequencies;
    } else {
      json[r'frequencies'] = null;
    }
    return json;
  }

  /// Returns a new [MailpreferencesSetRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MailpreferencesSetRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "MailpreferencesSetRequest[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "MailpreferencesSetRequest[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return MailpreferencesSetRequest(
        token: mapValueOfType<String>(json, r'token'),
        master: mapValueOfType<bool>(json, r'master'),
        categories: mapValueOfType<Object>(json, r'categories'),
        frequencies: mapValueOfType<Object>(json, r'frequencies'),
      );
    }
    return null;
  }

  static List<MailpreferencesSetRequest> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <MailpreferencesSetRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MailpreferencesSetRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MailpreferencesSetRequest> mapFromJson(dynamic json) {
    final map = <String, MailpreferencesSetRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MailpreferencesSetRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MailpreferencesSetRequest-objects as value to a dart map
  static Map<String, List<MailpreferencesSetRequest>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<MailpreferencesSetRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MailpreferencesSetRequest.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{};
}
