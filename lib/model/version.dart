//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class Version {
  /// Returns a new [Version] instance.
  Version({
    required this.api,
    this.apiVersions = const [],
    required this.openapi,
    required this.schemaHash,
    required this.graphql,
    required this.kernel,
    required this.siteaccess,
    required this.classes,
  });

  /// The major version of this API.
  int api;

  List<int> apiVersions;

  VersionOpenapi openapi;

  /// The hash of the OpenAPI document (X-Exponential-Schema).
  String schemaHash;

  VersionGraphql graphql;

  String kernel;

  String siteaccess;

  int classes;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Version &&
          other.api == api &&
          _deepEquality.equals(other.apiVersions, apiVersions) &&
          other.openapi == openapi &&
          other.schemaHash == schemaHash &&
          other.graphql == graphql &&
          other.kernel == kernel &&
          other.siteaccess == siteaccess &&
          other.classes == classes;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (api.hashCode) +
      (apiVersions.hashCode) +
      (openapi.hashCode) +
      (schemaHash.hashCode) +
      (graphql.hashCode) +
      (kernel.hashCode) +
      (siteaccess.hashCode) +
      (classes.hashCode);

  @override
  String toString() =>
      'Version[api=$api, apiVersions=$apiVersions, openapi=$openapi, schemaHash=$schemaHash, graphql=$graphql, kernel=$kernel, siteaccess=$siteaccess, classes=$classes]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'api'] = this.api;
    json[r'apiVersions'] = this.apiVersions;
    json[r'openapi'] = this.openapi;
    json[r'schemaHash'] = this.schemaHash;
    json[r'graphql'] = this.graphql;
    json[r'kernel'] = this.kernel;
    json[r'siteaccess'] = this.siteaccess;
    json[r'classes'] = this.classes;
    return json;
  }

  /// Returns a new [Version] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Version? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "Version[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "Version[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return Version(
        api: mapValueOfType<int>(json, r'api')!,
        apiVersions: json[r'apiVersions'] is Iterable
            ? (json[r'apiVersions'] as Iterable)
                .cast<int>()
                .toList(growable: false)
            : const [],
        openapi: VersionOpenapi.fromJson(json[r'openapi'])!,
        schemaHash: mapValueOfType<String>(json, r'schemaHash')!,
        graphql: VersionGraphql.fromJson(json[r'graphql'])!,
        kernel: mapValueOfType<String>(json, r'kernel')!,
        siteaccess: mapValueOfType<String>(json, r'siteaccess')!,
        classes: mapValueOfType<int>(json, r'classes')!,
      );
    }
    return null;
  }

  static List<Version> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <Version>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Version.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Version> mapFromJson(dynamic json) {
    final map = <String, Version>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Version.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Version-objects as value to a dart map
  static Map<String, List<Version>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<Version>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Version.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'api',
    'apiVersions',
    'openapi',
    'schemaHash',
    'graphql',
    'kernel',
    'siteaccess',
    'classes',
  };
}
