//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CacheHttp {
  /// Returns a new [CacheHttp] instance.
  CacheHttp({
    required this.enabled,
    required this.hits,
    required this.misses,
    required this.stores,
    required this.servers,
    required this.since,
  });

  /// httpcache.ini [HttpCacheSettings] Enabled.
  bool enabled;

  int hits;

  int misses;

  int stores;

  int servers;

  String? since;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CacheHttp &&
          other.enabled == enabled &&
          other.hits == hits &&
          other.misses == misses &&
          other.stores == stores &&
          other.servers == servers &&
          other.since == since;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (enabled.hashCode) +
      (hits.hashCode) +
      (misses.hashCode) +
      (stores.hashCode) +
      (servers.hashCode) +
      (since == null ? 0 : since!.hashCode);

  @override
  String toString() =>
      'CacheHttp[enabled=$enabled, hits=$hits, misses=$misses, stores=$stores, servers=$servers, since=$since]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'enabled'] = this.enabled;
    json[r'hits'] = this.hits;
    json[r'misses'] = this.misses;
    json[r'stores'] = this.stores;
    json[r'servers'] = this.servers;
    if (this.since != null) {
      json[r'since'] = this.since;
    } else {
      json[r'since'] = null;
    }
    return json;
  }

  /// Returns a new [CacheHttp] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CacheHttp? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CacheHttp[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CacheHttp[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CacheHttp(
        enabled: mapValueOfType<bool>(json, r'enabled')!,
        hits: mapValueOfType<int>(json, r'hits')!,
        misses: mapValueOfType<int>(json, r'misses')!,
        stores: mapValueOfType<int>(json, r'stores')!,
        servers: mapValueOfType<int>(json, r'servers')!,
        since: mapValueOfType<String>(json, r'since'),
      );
    }
    return null;
  }

  static List<CacheHttp> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CacheHttp>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CacheHttp.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CacheHttp> mapFromJson(dynamic json) {
    final map = <String, CacheHttp>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CacheHttp.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CacheHttp-objects as value to a dart map
  static Map<String, List<CacheHttp>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CacheHttp>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CacheHttp.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'enabled',
    'hits',
    'misses',
    'stores',
    'servers',
    'since',
  };
}
