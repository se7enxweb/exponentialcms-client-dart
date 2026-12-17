//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SitesSite {
  /// Returns a new [SitesSite] instance.
  SitesSite({
    required this.name,
    required this.current,
    required this.public,
    required this.locale,
    this.languages = const [],
    required this.rootNodeId,
    required this.design,
    required this.url,
    required this.requireLogin,
  });

  String name;

  /// The siteaccess this request reached.
  bool current;

  /// Named in PublicSiteAccessList[].
  bool public;

  String locale;

  /// SiteLanguageList[] in fallback order.
  List<String> languages;

  int rootNodeId;

  String design;

  /// The address of its start page, as siteaccess_url() gives it.
  String url;

  /// Only signed-in users see it (an administration, an intranet).
  bool requireLogin;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SitesSite &&
          other.name == name &&
          other.current == current &&
          other.public == public &&
          other.locale == locale &&
          _deepEquality.equals(other.languages, languages) &&
          other.rootNodeId == rootNodeId &&
          other.design == design &&
          other.url == url &&
          other.requireLogin == requireLogin;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (name.hashCode) +
      (current.hashCode) +
      (public.hashCode) +
      (locale.hashCode) +
      (languages.hashCode) +
      (rootNodeId.hashCode) +
      (design.hashCode) +
      (url.hashCode) +
      (requireLogin.hashCode);

  @override
  String toString() =>
      'SitesSite[name=$name, current=$current, public=$public, locale=$locale, languages=$languages, rootNodeId=$rootNodeId, design=$design, url=$url, requireLogin=$requireLogin]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'name'] = this.name;
    json[r'current'] = this.current;
    json[r'public'] = this.public;
    json[r'locale'] = this.locale;
    json[r'languages'] = this.languages;
    json[r'rootNodeId'] = this.rootNodeId;
    json[r'design'] = this.design;
    json[r'url'] = this.url;
    json[r'requireLogin'] = this.requireLogin;
    return json;
  }

  /// Returns a new [SitesSite] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SitesSite? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SitesSite[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SitesSite[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SitesSite(
        name: mapValueOfType<String>(json, r'name')!,
        current: mapValueOfType<bool>(json, r'current')!,
        public: mapValueOfType<bool>(json, r'public')!,
        locale: mapValueOfType<String>(json, r'locale')!,
        languages: json[r'languages'] is Iterable
            ? (json[r'languages'] as Iterable)
                .cast<String>()
                .toList(growable: false)
            : const [],
        rootNodeId: mapValueOfType<int>(json, r'rootNodeId')!,
        design: mapValueOfType<String>(json, r'design')!,
        url: mapValueOfType<String>(json, r'url')!,
        requireLogin: mapValueOfType<bool>(json, r'requireLogin')!,
      );
    }
    return null;
  }

  static List<SitesSite> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SitesSite>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SitesSite.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SitesSite> mapFromJson(dynamic json) {
    final map = <String, SitesSite>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SitesSite.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SitesSite-objects as value to a dart map
  static Map<String, List<SitesSite>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SitesSite>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SitesSite.listFromJson(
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
    'current',
    'public',
    'locale',
    'languages',
    'rootNodeId',
    'design',
    'url',
    'requireLogin',
  };
}
