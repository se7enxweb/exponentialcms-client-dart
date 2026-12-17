//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CacheResponses {
  /// Returns a new [CacheResponses] instance.
  CacheResponses({
    required this.entries,
    required this.bytes,
    required this.expiredAt,
  });

  int entries;

  int bytes;

  String? expiredAt;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CacheResponses &&
          other.entries == entries &&
          other.bytes == bytes &&
          other.expiredAt == expiredAt;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (entries.hashCode) +
      (bytes.hashCode) +
      (expiredAt == null ? 0 : expiredAt!.hashCode);

  @override
  String toString() =>
      'CacheResponses[entries=$entries, bytes=$bytes, expiredAt=$expiredAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'entries'] = this.entries;
    json[r'bytes'] = this.bytes;
    if (this.expiredAt != null) {
      json[r'expiredAt'] = this.expiredAt;
    } else {
      json[r'expiredAt'] = null;
    }
    return json;
  }

  /// Returns a new [CacheResponses] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CacheResponses? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CacheResponses[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CacheResponses[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CacheResponses(
        entries: mapValueOfType<int>(json, r'entries')!,
        bytes: mapValueOfType<int>(json, r'bytes')!,
        expiredAt: mapValueOfType<String>(json, r'expiredAt'),
      );
    }
    return null;
  }

  static List<CacheResponses> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CacheResponses>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CacheResponses.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CacheResponses> mapFromJson(dynamic json) {
    final map = <String, CacheResponses>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CacheResponses.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CacheResponses-objects as value to a dart map
  static Map<String, List<CacheResponses>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CacheResponses>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CacheResponses.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'entries',
    'bytes',
    'expiredAt',
  };
}
