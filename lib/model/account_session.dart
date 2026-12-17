//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class AccountSession {
  /// Returns a new [AccountSession] instance.
  AccountSession({
    required this.id,
    required this.current,
    required this.label,
    required this.browser,
    required this.os,
    required this.device,
    required this.method,
    required this.siteaccess,
    required this.ip,
    required this.country,
    required this.created,
    required this.lastActive,
    required this.remember,
  });

  int id;

  /// The session this request belongs to.
  bool current;

  String label;

  String browser;

  String os;

  String device;

  /// How it signed in.
  String method;

  String siteaccess;

  /// The address as far as the site keeps it (shortened by default).
  String ip;

  String country;

  /// ISO 8601.
  String created;

  /// ISO 8601.
  String lastActive;

  /// Kept by Remember me.
  bool remember;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AccountSession &&
          other.id == id &&
          other.current == current &&
          other.label == label &&
          other.browser == browser &&
          other.os == os &&
          other.device == device &&
          other.method == method &&
          other.siteaccess == siteaccess &&
          other.ip == ip &&
          other.country == country &&
          other.created == created &&
          other.lastActive == lastActive &&
          other.remember == remember;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (current.hashCode) +
      (label.hashCode) +
      (browser.hashCode) +
      (os.hashCode) +
      (device.hashCode) +
      (method.hashCode) +
      (siteaccess.hashCode) +
      (ip.hashCode) +
      (country.hashCode) +
      (created.hashCode) +
      (lastActive.hashCode) +
      (remember.hashCode);

  @override
  String toString() =>
      'AccountSession[id=$id, current=$current, label=$label, browser=$browser, os=$os, device=$device, method=$method, siteaccess=$siteaccess, ip=$ip, country=$country, created=$created, lastActive=$lastActive, remember=$remember]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'current'] = this.current;
    json[r'label'] = this.label;
    json[r'browser'] = this.browser;
    json[r'os'] = this.os;
    json[r'device'] = this.device;
    json[r'method'] = this.method;
    json[r'siteaccess'] = this.siteaccess;
    json[r'ip'] = this.ip;
    json[r'country'] = this.country;
    json[r'created'] = this.created;
    json[r'lastActive'] = this.lastActive;
    json[r'remember'] = this.remember;
    return json;
  }

  /// Returns a new [AccountSession] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AccountSession? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "AccountSession[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "AccountSession[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return AccountSession(
        id: mapValueOfType<int>(json, r'id')!,
        current: mapValueOfType<bool>(json, r'current')!,
        label: mapValueOfType<String>(json, r'label')!,
        browser: mapValueOfType<String>(json, r'browser')!,
        os: mapValueOfType<String>(json, r'os')!,
        device: mapValueOfType<String>(json, r'device')!,
        method: mapValueOfType<String>(json, r'method')!,
        siteaccess: mapValueOfType<String>(json, r'siteaccess')!,
        ip: mapValueOfType<String>(json, r'ip')!,
        country: mapValueOfType<String>(json, r'country')!,
        created: mapValueOfType<String>(json, r'created')!,
        lastActive: mapValueOfType<String>(json, r'lastActive')!,
        remember: mapValueOfType<bool>(json, r'remember')!,
      );
    }
    return null;
  }

  static List<AccountSession> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <AccountSession>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AccountSession.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AccountSession> mapFromJson(dynamic json) {
    final map = <String, AccountSession>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AccountSession.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AccountSession-objects as value to a dart map
  static Map<String, List<AccountSession>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<AccountSession>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AccountSession.listFromJson(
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
    'current',
    'label',
    'browser',
    'os',
    'device',
    'method',
    'siteaccess',
    'ip',
    'country',
    'created',
    'lastActive',
    'remember',
  };
}
