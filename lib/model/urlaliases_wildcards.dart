//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class UrlaliasesWildcards {
  /// Returns a new [UrlaliasesWildcards] instance.
  UrlaliasesWildcards({
    required this.total,
    required this.offset,
    required this.limit,
    this.items = const [],
  });

  int total;

  int offset;

  int limit;

  List<UrlaliasesWildcard> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UrlaliasesWildcards &&
          other.total == total &&
          other.offset == offset &&
          other.limit == limit &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (total.hashCode) +
      (offset.hashCode) +
      (limit.hashCode) +
      (items.hashCode);

  @override
  String toString() =>
      'UrlaliasesWildcards[total=$total, offset=$offset, limit=$limit, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'total'] = this.total;
    json[r'offset'] = this.offset;
    json[r'limit'] = this.limit;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [UrlaliasesWildcards] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UrlaliasesWildcards? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "UrlaliasesWildcards[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "UrlaliasesWildcards[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return UrlaliasesWildcards(
        total: mapValueOfType<int>(json, r'total')!,
        offset: mapValueOfType<int>(json, r'offset')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        items: UrlaliasesWildcard.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<UrlaliasesWildcards> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <UrlaliasesWildcards>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UrlaliasesWildcards.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UrlaliasesWildcards> mapFromJson(dynamic json) {
    final map = <String, UrlaliasesWildcards>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UrlaliasesWildcards.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UrlaliasesWildcards-objects as value to a dart map
  static Map<String, List<UrlaliasesWildcards>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<UrlaliasesWildcards>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UrlaliasesWildcards.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'total',
    'offset',
    'limit',
    'items',
  };
}
