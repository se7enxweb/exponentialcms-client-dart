//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class HealthStatusApi {
  /// Returns a new [HealthStatusApi] instance.
  HealthStatusApi({
    required this.version,
    required this.contentApi,
    required this.graphql,
    this.sets = const [],
  });

  int version;

  bool contentApi;

  bool graphql;

  List<String> sets;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthStatusApi &&
          other.version == version &&
          other.contentApi == contentApi &&
          other.graphql == graphql &&
          _deepEquality.equals(other.sets, sets);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (version.hashCode) +
      (contentApi.hashCode) +
      (graphql.hashCode) +
      (sets.hashCode);

  @override
  String toString() =>
      'HealthStatusApi[version=$version, contentApi=$contentApi, graphql=$graphql, sets=$sets]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'version'] = this.version;
    json[r'contentApi'] = this.contentApi;
    json[r'graphql'] = this.graphql;
    json[r'sets'] = this.sets;
    return json;
  }

  /// Returns a new [HealthStatusApi] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static HealthStatusApi? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "HealthStatusApi[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "HealthStatusApi[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return HealthStatusApi(
        version: mapValueOfType<int>(json, r'version')!,
        contentApi: mapValueOfType<bool>(json, r'contentApi')!,
        graphql: mapValueOfType<bool>(json, r'graphql')!,
        sets: json[r'sets'] is Iterable
            ? (json[r'sets'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<HealthStatusApi> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <HealthStatusApi>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = HealthStatusApi.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, HealthStatusApi> mapFromJson(dynamic json) {
    final map = <String, HealthStatusApi>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = HealthStatusApi.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of HealthStatusApi-objects as value to a dart map
  static Map<String, List<HealthStatusApi>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<HealthStatusApi>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = HealthStatusApi.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'version',
    'contentApi',
    'graphql',
    'sets',
  };
}
