//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentClassList {
  /// Returns a new [ContentClassList] instance.
  ContentClassList({
    this.items = const [],
    required this.schemaHash,
  });

  List<ContentClass> items;

  String schemaHash;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentClassList &&
          _deepEquality.equals(other.items, items) &&
          other.schemaHash == schemaHash;

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (items.hashCode) + (schemaHash.hashCode);

  @override
  String toString() => 'ContentClassList[items=$items, schemaHash=$schemaHash]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'items'] = this.items;
    json[r'schemaHash'] = this.schemaHash;
    return json;
  }

  /// Returns a new [ContentClassList] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentClassList? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentClassList[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentClassList[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentClassList(
        items: ContentClass.listFromJson(json[r'items']),
        schemaHash: mapValueOfType<String>(json, r'schemaHash')!,
      );
    }
    return null;
  }

  static List<ContentClassList> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentClassList>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentClassList.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentClassList> mapFromJson(dynamic json) {
    final map = <String, ContentClassList>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentClassList.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentClassList-objects as value to a dart map
  static Map<String, List<ContentClassList>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentClassList>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentClassList.listFromJson(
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
    'schemaHash',
  };
}
