//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of '../api.dart';

class ContentclassesDatatypes {
  /// Returns a new [ContentclassesDatatypes] instance.
  ContentclassesDatatypes({
    this.items = const [],
  });

  List<ContentclassesDatatype> items;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ContentclassesDatatypes &&
          _deepEquality.equals(other.items, items);

  @override
  int get hashCode =>
      // ignore: unnecessary_parenthesis
      (items.hashCode);

  @override
  String toString() => 'ContentclassesDatatypes[items=$items]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    json[r'items'] = this.items;
    return json;
  }

  /// Returns a new [ContentclassesDatatypes] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ContentclassesDatatypes? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key),
              'Required key "ContentclassesDatatypes[$key]" is missing from JSON.');
          assert(json[key] != null,
              'Required key "ContentclassesDatatypes[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ContentclassesDatatypes(
        items: ContentclassesDatatype.listFromJson(json[r'items']),
      );
    }
    return null;
  }

  static List<ContentclassesDatatypes> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <ContentclassesDatatypes>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ContentclassesDatatypes.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ContentclassesDatatypes> mapFromJson(dynamic json) {
    final map = <String, ContentclassesDatatypes>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ContentclassesDatatypes.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ContentclassesDatatypes-objects as value to a dart map
  static Map<String, List<ContentclassesDatatypes>> mapListFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final map = <String, List<ContentclassesDatatypes>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ContentclassesDatatypes.listFromJson(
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
  };
}
