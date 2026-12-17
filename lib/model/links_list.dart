//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class LinksList {
  /// Returns a new [LinksList] instance.
  LinksList({
    required this.total,
    required this.offset,
    required this.limit,
    this.items = const [],
  });

  int total;

  int offset;

  int limit;

  List<LinksLink> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LinksList &&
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
      'LinksList[total=$total, offset=$offset, limit=$limit, items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'total'] = this.total;
    json[r'offset'] = this.offset;
    json[r'limit'] = this.limit;
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [LinksList] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static LinksList? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "LinksList[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "LinksList[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return LinksList(
        total: mapValueOfType<int>(json, r'total')!,
        offset: mapValueOfType<int>(json, r'offset')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        items: LinksLink.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<LinksList> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <LinksList>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = LinksList.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, LinksList> mapFromJson(dynamic json) {
    final map = <String, LinksList>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = LinksList.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of LinksList-objects as value to a dart map
  static Map<String, List<LinksList>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<LinksList>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = LinksList.listFromJson(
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
