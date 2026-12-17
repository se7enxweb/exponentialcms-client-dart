//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class SeoRedirect {
  /// Returns a new [SeoRedirect] instance.
  SeoRedirect({
    required this.id,
    required this.source_,
    required this.target,
    required this.status,
    required this.siteaccess,
    required this.language,
    required this.modified,
  });

  int id;

  String source_;

  String target;

  int status;

  /// Empty: every siteaccess.
  String siteaccess;

  String language;

  String modified;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SeoRedirect &&
          other.id == id &&
          other.source_ == source_ &&
          other.target == target &&
          other.status == status &&
          other.siteaccess == siteaccess &&
          other.language == language &&
          other.modified == modified;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (id.hashCode) +
      (source_.hashCode) +
      (target.hashCode) +
      (status.hashCode) +
      (siteaccess.hashCode) +
      (language.hashCode) +
      (modified.hashCode);

  @override
  String toString() =>
      'SeoRedirect[id=$id, source_=$source_, target=$target, status=$status, siteaccess=$siteaccess, language=$language, modified=$modified]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'id'] = this.id;
    json[r'source'] = this.source_;
    json[r'target'] = this.target;
    json[r'status'] = this.status;
    json[r'siteaccess'] = this.siteaccess;
    json[r'language'] = this.language;
    json[r'modified'] = this.modified;
    return json;
  }

  /// Returns a new [SeoRedirect] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SeoRedirect? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "SeoRedirect[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "SeoRedirect[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return SeoRedirect(
        id: mapValueOfType<int>(json, r'id')!,
        source_: mapValueOfType<String>(json, r'source')!,
        target: mapValueOfType<String>(json, r'target')!,
        status: mapValueOfType<int>(json, r'status')!,
        siteaccess: mapValueOfType<String>(json, r'siteaccess')!,
        language: mapValueOfType<String>(json, r'language')!,
        modified: mapValueOfType<String>(json, r'modified')!,
      );
    }
    return null;
  }

  static List<SeoRedirect> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <SeoRedirect>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SeoRedirect.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SeoRedirect> mapFromJson(dynamic json) {
    final map = <String, SeoRedirect>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SeoRedirect.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SeoRedirect-objects as value to a dart map
  static Map<String, List<SeoRedirect>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<SeoRedirect>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SeoRedirect.listFromJson(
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
    'source',
    'target',
    'status',
    'siteaccess',
    'language',
    'modified',
  };
}
