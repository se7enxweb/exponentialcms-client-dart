//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class CollaborationItems {
  /// Returns a new [CollaborationItems] instance.
  CollaborationItems({
    this.items = const [],
    required this.total,
    required this.offset,
    required this.limit,
    required this.unreadItems,
  });

  List<CollaborationItem> items;

  int total;

  int offset;

  int limit;

  /// Every unread item of the requester, whatever the filters.
  int unreadItems;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CollaborationItems &&
          _deepEquality.equals(other.items, items) &&
          other.total == total &&
          other.offset == offset &&
          other.limit == limit &&
          other.unreadItems == unreadItems;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (items.hashCode) +
      (total.hashCode) +
      (offset.hashCode) +
      (limit.hashCode) +
      (unreadItems.hashCode);

  @override
  String toString() =>
      'CollaborationItems[items=$items, total=$total, offset=$offset, limit=$limit, unreadItems=$unreadItems]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'items'] = this.items;
    json[r'total'] = this.total;
    json[r'offset'] = this.offset;
    json[r'limit'] = this.limit;
    json[r'unreadItems'] = this.unreadItems;
    return json;
  }

  /// Returns a new [CollaborationItems] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CollaborationItems? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "CollaborationItems[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "CollaborationItems[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return CollaborationItems(
        items: CollaborationItem.listFromJson(json[r'items']),
        total: mapValueOfType<int>(json, r'total')!,
        offset: mapValueOfType<int>(json, r'offset')!,
        limit: mapValueOfType<int>(json, r'limit')!,
        unreadItems: mapValueOfType<int>(json, r'unreadItems')!,
      );
    }
    return null;
  }

  static List<CollaborationItems> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CollaborationItems>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CollaborationItems.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CollaborationItems> mapFromJson(dynamic json) {
    final map = <String, CollaborationItems>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CollaborationItems.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CollaborationItems-objects as value to a dart map
  static Map<String, List<CollaborationItems>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<CollaborationItems>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CollaborationItems.listFromJson(
          entry.value,
          growable: growable,
        );
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'items',
    'total',
    'offset',
    'limit',
    'unreadItems',
  };
}
